// Modified from: logica/type_inference/types_graph_builder.py
// Original authors: Evgeny Skvortsov et al. (Logica Team, Google LLC)
// Original work: Copyright 2020 Google LLC, licensed under the Apache License, Version 2.0.
// Modifications: Copyright 2025-2026 Yoan Sallami (Synalinks Team), licensed under the Apache License, Version 2.0.

//! Types graph builder from parsed Synalog programs.
//!
//! Ported from Python: type_inference/types_graph_builder.py

use super::edge::{Bounds, Edge};
use super::expression::Expression;
use super::graph::TypesGraph;
use super::types::Type;
use crate::parser::{DeclaredType, Json};
use std::collections::{HashMap, HashSet};

/// Builder for constructing type graphs from parsed Synalog programs.
#[derive(Debug, Default)]
pub struct TypesGraphBuilder {
    /// Count of predicate usages for unique predicate IDs.
    predicate_usages: HashMap<String, usize>,
    /// Counter for if statement variables.
    if_statements_counter: usize,
    /// Cache of expressions for deduplication.
    expressions_cache: HashMap<String, Expression>,
    /// The rule being traversed: its variables are its own (`x` of one rule
    /// is not `x` of another).
    rule_index: usize,
    /// Count of expressions that could not be read, each its own vertex.
    unknowns: usize,
    /// The variables of the rule outside the subquery being traversed.
    outer: HashSet<String>,
    /// A subquery's own variables (not its rule's): their vertex, one per
    /// subquery, as compiling renames them.
    locals: HashMap<String, String>,
    /// Count of subqueries, numbering their variables.
    subqueries: usize,
}

/// What inference keeps of a declared type: any number is one (an `Int` is
/// compared with a `Decimal`), and a time is compared with a text.
fn inferred(declared: &DeclaredType) -> Type {
    match declared {
        DeclaredType::Num | DeclaredType::Int | DeclaredType::Float | DeclaredType::Decimal(..) => Type::Number,
        DeclaredType::Str => Type::String,
        DeclaredType::Bool => Type::Bool,
        DeclaredType::Time => Type::Any,
        DeclaredType::Required(of) => inferred(of),
        DeclaredType::List(of) => Type::list(inferred(of)),
        DeclaredType::Record(fields, has_others) => {
            Type::record(fields.iter().map(|(name, of)| (name.clone(), inferred(of))).collect(), *has_others)
        }
    }
}

impl TypesGraphBuilder {
    /// Create a new builder.
    pub fn new() -> Self {
        Self::default()
    }

    /// Reset internal state for a new program.
    fn reset(&mut self) {
        self.predicate_usages.clear();
        self.if_statements_counter = 0;
        self.expressions_cache.clear();
        self.rule_index = 0;
        self.unknowns = 0;
        self.subqueries = 0;
    }

    /// A variable of the rule being traversed.
    fn rule_variable(&mut self, name: &str) -> Expression {
        let key = self.locals.get(name).cloned().unwrap_or_else(|| format!("{}@{}", name, self.rule_index));
        self.get_or_cache(Expression::variable(&key))
    }

    /// An expression that could not be read: a vertex of its own.
    fn unknown(&mut self) -> Expression {
        self.unknowns += 1;
        Expression::variable(&format!("_unknown{}", self.unknowns))
    }

    /// Get from cache or add expression.
    fn get_or_cache(&mut self, expr: Expression) -> Expression {
        // A call is one vertex per use: its usage number is part of its key,
        // and of the key of its fields.
        fn key_of(expr: &Expression) -> String {
            match expr {
                Expression::PredicateAddressing { predicate_id, .. } => format!("{}#{}", expr, predicate_id),
                Expression::SubscriptAddressing { base, subscript_field, .. } => format!("{}.{}", key_of(base), subscript_field),
                _ => expr.to_string(),
            }
        }
        let key = key_of(&expr);
        if let Some(cached) = self.expressions_cache.get(&key) {
            cached.clone()
        } else {
            self.expressions_cache.insert(key, expr.clone());
            expr
        }
    }

    /// Build type graphs from a parsed program.
    /// Returns a map from predicate name to its type graph.
    pub fn run(&mut self, parsed_program: &Json) -> HashMap<String, TypesGraph> {
        match parsed_program.as_object().get("rule") {
            Some(rules) => self.run_rules(rules.as_array().iter()),
            None => {
                self.reset();
                HashMap::new()
            }
        }
    }

    /// The type graphs of the predicates the rules define.
    pub fn run_rules<'r>(&mut self, rules: impl IntoIterator<Item = &'r Json>) -> HashMap<String, TypesGraph> {
        self.reset();
        let mut graphs: HashMap<String, TypesGraph> = HashMap::new();

        for rule in rules {
            let head = match rule.as_object().get("head") {
                Some(h) => h,
                None => continue,
            };

            let predicate_name = match head.as_object().get("predicate_name") {
                Some(pn) => pn.as_str().to_string(),
                None => continue,
            };
            // An annotation (`@Make`, `@OrderBy`) holds no value of the program.
            if predicate_name.starts_with('@') {
                continue;
            }

            let mut rule_graph = self.traverse_tree(&predicate_name, rule);
            if let Some(Json::Str(text)) = rule.as_object().get("full_text") {
                rule_graph.set_rule(text);
            }
            graphs
                .entry(predicate_name)
                .or_insert_with(TypesGraph::new)
                .merge(rule_graph);
        }

        graphs
    }

    /// Traverse a single rule and build its type graph.
    fn traverse_tree(&mut self, predicate_name: &str, rule: &Json) -> TypesGraph {
        self.rule_index += 1;
        let mut graph = TypesGraph::new();

        if !rule.is_object() {
            return graph;
        }
        self.outer.clear();
        self.locals.clear();
        crate::compiler::rule_translate::all_mentioned_variables(rule, &mut self.outer);

        self.fill_typings(&mut graph, rule);

        // Process head fields
        let head = match rule.as_object().get("head") {
            Some(h) if h.is_object() => h,
            _ => return graph,
        };
        if let Some(record) = head.as_object().get("record") {
            if record.is_object() {
                if let Some(field_values) = record.as_object().get("field_value") {
                    if field_values.is_array() {
                        for field in field_values.as_array() {
                            self.fill_field(&mut graph, predicate_name, field);
                        }
                    }
                }
            }
        }

        self.fill_body(&mut graph, rule);
        graph
    }

    /// The types a rule or a subquery declares (`x ~ Num`).
    fn fill_typings(&mut self, graph: &mut TypesGraph, rule: &Json) {
        for typing in rule.as_object().get("typing").map(|t| t.as_array().as_slice()).unwrap_or_default() {
            let (value, bounds) = self.convert_expression(graph, &typing.as_object()["expression"]);
            let of = DeclaredType::of(typing);
            let declared = Expression::Declared { text: of.to_string(), expr_type: inferred(&of) };
            graph.connect(Edge::equality(value, declared, bounds));
        }
    }

    /// The type a database has of a table's column.
    pub fn know_column(&mut self, graph: &mut TypesGraph, table: &str, column: &str, of: &DeclaredType) {
        let value = self.get_or_cache(Expression::predicate_addressing(table, column, 0));
        let stored = Expression::Declared { text: of.to_string(), expr_type: inferred(of) };
        graph.connect(Edge::equality(value, stored, (0, 0)));
    }

    /// Process the conjuncts of a rule's or a subquery's body.
    fn fill_body(&mut self, graph: &mut TypesGraph, rule: &Json) {
        if let Some(body) = rule.as_object().get("body") {
            if body.is_object() {
                if let Some(conjunction) = body.as_object().get("conjunction") {
                    if conjunction.is_object() {
                        if let Some(conjuncts) = conjunction.as_object().get("conjunct") {
                            if conjuncts.is_array() {
                                for conjunct in conjuncts.as_array() {
                                    self.fill_conjunct(graph, conjunct);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    /// A subquery (`~P(x)`, `Count{y :- P(x, y)}`): its body meets the rule's
    /// variables it names; the others are its own, as when it is compiled
    /// (`disambiguate_combine_variables`). Its value is its head's aggregate
    /// (`Count(y)`, a number).
    fn fill_combine(&mut self, graph: &mut TypesGraph, combine: &Json) -> (Expression, Bounds) {
        if !combine.is_object() {
            return (self.unknown(), (0, 0));
        }
        let mut mentioned = HashSet::new();
        crate::compiler::rule_translate::all_mentioned_variables(combine, &mut mentioned);
        let (outer, locals) = (self.outer.clone(), self.locals.clone());
        self.subqueries += 1;
        for name in mentioned.difference(&outer) {
            self.locals.insert(name.clone(), format!("{}@{}.{}", name, self.rule_index, self.subqueries));
        }
        self.outer.extend(mentioned);
        self.fill_typings(graph, combine);
        self.fill_body(graph, combine);
        let value = combine
            .as_object()
            .get("head")
            .and_then(|head| head.as_object().get("record"))
            .and_then(|record| record.as_object().get("field_value"))
            .and_then(|fields| fields.as_array().first())
            .and_then(|field| field.as_object().get("value"))
            .and_then(|value| value.as_object().get("aggregation"))
            .and_then(|aggregation| aggregation.as_object().get("expression"));
        let converted = match value {
            Some(expression) => self.convert_expression(graph, expression),
            None => (self.unknown(), (0, 0)),
        };
        (self.outer, self.locals) = (outer, locals);
        converted
    }

    /// Process a field in the head.
    fn fill_field(&mut self, graph: &mut TypesGraph, predicate_name: &str, field: &Json) {
        if !field.is_object() {
            return;
        }
        let field_obj = field.as_object();
        let field_name = match field_obj.get("field") {
            Some(f) => {
                if f.is_int() {
                    format!("col{}", f.as_int())
                } else if f.is_string() {
                    f.as_str().to_string()
                } else {
                    return;
                }
            }
            None => return,
        };

        let predicate_id = *self.predicate_usages.get(predicate_name).unwrap_or(&0);
        let variable = self.get_or_cache(Expression::predicate_addressing(
            predicate_name,
            &field_name,
            predicate_id,
        ));

        let value = match field_obj.get("value") {
            Some(v) if v.is_object() => v,
            _ => return,
        };
        let value_obj = value.as_object();

        // Handle aggregation
        if let Some(agg) = value_obj.get("aggregation") {
            if agg.is_object() {
                if let Some(expr) = agg.as_object().get("expression") {
                    let (converted, bounds) = self.convert_expression(graph, expr);
                    graph.connect(Edge::equality(variable, converted, bounds));
                }
            }
            return;
        }

        // Handle expression
        if let Some(expr) = value_obj.get("expression") {
            let (converted, bounds) = self.convert_expression(graph, expr);
            graph.connect(Edge::equality(variable, converted, bounds));
        }
    }

    /// Process a conjunct in the body.
    fn fill_conjunct(&mut self, graph: &mut TypesGraph, conjunct: &Json) {
        if !conjunct.is_object() {
            return;
        }
        let conj_obj = conjunct.as_object();

        // Unification: left = right
        if let Some(unification) = conj_obj.get("unification") {
            if !unification.is_object() {
                return;
            }
            let unif_obj = unification.as_object();
            if let (Some(lhs), Some(rhs)) = (
                unif_obj.get("left_hand_side"),
                unif_obj.get("right_hand_side"),
            ) {
                let (left_expr, (left_start, _)) = self.convert_expression(graph, lhs);
                let (right_expr, (_, right_end)) = self.convert_expression(graph, rhs);
                graph.connect(Edge::equality(left_expr, right_expr, (left_start, right_end)));
            }
            return;
        }

        // Inclusion: element in list
        if let Some(inclusion) = conj_obj.get("inclusion") {
            if !inclusion.is_object() {
                return;
            }
            let incl_obj = inclusion.as_object();
            if let (Some(list), Some(element)) = (incl_obj.get("list"), incl_obj.get("element")) {
                let (list_expr, (_, right_end)) = self.convert_expression(graph, list);
                let (elem_expr, (left_start, _)) = self.convert_expression(graph, element);
                graph.connect(Edge::equality_of_element(
                    list_expr,
                    elem_expr,
                    (left_start, right_end),
                ));
            }
            return;
        }

        // Predicate call
        if let Some(predicate) = conj_obj.get("predicate") {
            if !predicate.is_object() {
                return;
            }
            let pred_obj = predicate.as_object();
            let predicate_name = match pred_obj.get("predicate_name") {
                Some(pn) if pn.is_string() => pn.as_str().to_string(),
                _ => return,
            };

            // The use's number is taken before its arguments are read: a call
            // inside them is another use (`ToInt64(ToString(ToInt64(x)))`).
            let predicate_id = *self.predicate_usages.get(&predicate_name).unwrap_or(&0);
            *self.predicate_usages.entry(predicate_name.clone()).or_insert(0) += 1;
            let synalog_value = Expression::predicate_addressing(&predicate_name, "synalog_value", predicate_id);

            self.fill_fields(graph, &predicate_name, predicate_id, predicate, &synalog_value);
        }
    }

    /// Fill fields for a predicate call.
    fn fill_fields(
        &mut self,
        graph: &mut TypesGraph,
        predicate_name: &str,
        predicate_id: usize,
        fields: &Json,
        result: &Expression,
    ) -> Bounds {
        let mut total_min: Option<i64> = None;
        let mut total_max: Option<i64> = None;

        if !fields.is_object() {
            return (0, 0);
        }
        let record = match fields.as_object().get("record") {
            Some(r) if r.is_object() => r,
            _ => return (0, 0),
        };
        let field_values = match record.as_object().get("field_value") {
            Some(fv) if fv.is_array() => fv.as_array(),
            _ => return (0, 0),
        };

        for field in field_values {
            if !field.is_object() {
                continue;
            }
            let field_obj = field.as_object();
            let field_name = match field_obj.get("field") {
                Some(f) => {
                    if f.is_int() {
                        format!("col{}", f.as_int())
                    } else if f.is_string() {
                        f.as_str().to_string()
                    } else {
                        continue;
                    }
                }
                None => continue,
            };

            let value = match field_obj.get("value") {
                Some(v) if v.is_object() => v,
                _ => continue,
            };
            let expr = match value.as_object().get("expression") {
                Some(e) => e,
                None => continue,
            };

            let (converted, bounds) = self.convert_expression(graph, expr);
            total_min = Some(min_ignoring_none(total_min, bounds.0));
            total_max = Some(max_ignoring_none(total_max, bounds.1));

            let predicate_field =
                Expression::predicate_addressing(predicate_name, &field_name, predicate_id);

            graph.connect(Edge::equality(predicate_field.clone(), converted, bounds));
            graph.connect(Edge::predicate_argument(
                result.clone(),
                predicate_field,
                bounds,
            ));
        }
        let bounds = (total_min.unwrap_or(0), total_max.unwrap_or(0));

        // Both sides of a comparison, as a condition or a value, are one type:
        // `1 < name` is a number against text, which every engine but SQLite
        // refuses at run time. So are those of `=` where the parser keeps it a
        // predicate (`n = Count{...}`).
        if matches!(predicate_name, "<" | ">" | "<=" | ">=" | "==" | "!=" | "=") {
            let side = |field| Expression::predicate_addressing(predicate_name, field, predicate_id);
            graph.connect(Edge::equality(side("left"), side("right"), bounds));
        }

        bounds
    }

    /// Convert a parsed expression to a typed expression.
    fn convert_expression(&mut self, graph: &mut TypesGraph, expr: &Json) -> (Expression, Bounds) {
        if !expr.is_object() {
            return (self.unknown(), (0, 0));
        }
        let expr_obj = expr.as_object();

        // Literal
        if let Some(literal) = expr_obj.get("literal") {
            return self.convert_literal(graph, literal);
        }

        // Variable
        if let Some(variable) = expr_obj.get("variable") {
            let var_name = variable.as_object().get("var_name").map(|v| {
                if v.is_string() {
                    v.as_str().to_string()
                } else if v.is_int() {
                    v.as_int().to_string()
                } else {
                    String::new()
                }
            }).unwrap_or_default();
            let bounds = get_bounds_from_value(variable.as_object().get("var_name"));
            let result = self.rule_variable(&var_name);
            return (result, bounds);
        }

        // Call
        if let Some(call) = expr_obj.get("call") {
            return self.convert_call(graph, call);
        }

        // Subscript
        if let Some(subscript) = expr_obj.get("subscript") {
            return self.convert_subscript(graph, subscript);
        }

        // Record
        if let Some(record) = expr_obj.get("record") {
            if let Some(field_values) = record.as_object().get("field_value") {
                return self.convert_record(graph, field_values);
            }
        }

        // Implication (if-then-else)
        if let Some(implication) = expr_obj.get("implication") {
            return self.convert_implication(graph, implication);
        }

        if let Some(combine) = expr_obj.get("combine") {
            return self.fill_combine(graph, combine);
        }

        // Default fallback
        (self.unknown(), (0, 0))
    }

    /// Convert a literal expression.
    fn convert_literal(&mut self, graph: &mut TypesGraph, literal: &Json) -> (Expression, Bounds) {
        let lit_obj = literal.as_object();

        if let Some(the_string) = lit_obj.get("the_string") {
            let bounds = get_bounds_from_value(the_string.as_object().get("the_string"));
            return (Expression::StringLiteral, bounds);
        }

        if let Some(the_number) = lit_obj.get("the_number") {
            let bounds = get_bounds_from_value(the_number.as_object().get("number"));
            return (Expression::NumberLiteral, bounds);
        }

        if let Some(the_bool) = lit_obj.get("the_bool") {
            let bounds = get_bounds_from_value(the_bool.as_object().get("bool"));
            return (Expression::BooleanLiteral, bounds);
        }

        if let Some(the_null) = lit_obj.get("the_null") {
            let bounds = get_bounds_from_value(the_null.as_object().get("null"));
            return (Expression::NullLiteral, bounds);
        }

        if let Some(the_list) = lit_obj.get("the_list") {
            let mut total_min: Option<i64> = None;
            let mut total_max: Option<i64> = None;
            let mut elements = Vec::new();

            if let Some(elems) = the_list.as_object().get("element") {
                for elem in elems.as_array() {
                    let (expr, bounds) = self.convert_expression(graph, elem);
                    elements.push(expr);
                    total_min = Some(min_ignoring_none(total_min, bounds.0));
                    total_max = Some(max_ignoring_none(total_max, bounds.1));
                }
            }

            let bounds = (
                total_min.map(|m| m - 1).unwrap_or(0),
                total_max.map(|m| m + 1).unwrap_or(0),
            );
            let literal = Expression::list_literal(elements.clone());
            // As a record's fields: what is learnt of an element later is
            // learnt of the list.
            if !elements.iter().any(|e| matches!(e, Expression::Variable { .. })) {
                return (literal, bounds);
            }
            let result = self.unknown();
            for element in elements {
                graph.connect(Edge::equality_of_element(result.clone(), element, bounds));
            }
            graph.connect(Edge::equality(result.clone(), literal, bounds));
            return (result, bounds);
        }

        (Expression::NullLiteral, (0, 0))
    }

    /// Convert a call expression.
    fn convert_call(&mut self, graph: &mut TypesGraph, call: &Json) -> (Expression, Bounds) {
        let call_obj = call.as_object();
        let predicate_name = match call_obj.get("predicate_name") {
            Some(pn) => pn.as_str().to_string(),
            None => return (self.unknown(), (0, 0)),
        };

        // The use's number is taken before its arguments are read.
        let predicate_id = *self.predicate_usages.get(&predicate_name).unwrap_or(&0);
        *self.predicate_usages.entry(predicate_name.clone()).or_insert(0) += 1;
        let result = self.get_or_cache(Expression::predicate_addressing(
            &predicate_name,
            "synalog_value",
            predicate_id,
        ));

        let bounds = self.fill_fields(graph, &predicate_name, predicate_id, call, &result);
        // A list collected (`List= x`, `Set= x`) is a list of its argument.
        if predicate_name == "List" || predicate_name == "Set" {
            let element = self.get_or_cache(Expression::predicate_addressing(&predicate_name, "col0", predicate_id));
            graph.connect(Edge::equality_of_element(result.clone(), element, bounds));
        }
        // `a -> b` is {arg: a, value: b}.
        if predicate_name == "->" {
            for (field, side) in [("arg", "left"), ("value", "right")] {
                let side = self.get_or_cache(Expression::predicate_addressing(&predicate_name, side, predicate_id));
                let field = self.get_or_cache(Expression::subscript_addressing(result.clone(), field));
                graph.connect(Edge::field_belonging(result.clone(), field.clone(), bounds));
                graph.connect(Edge::equality(field, side, bounds));
            }
        }
        // `Array= order -> x` is a list of x.
        if predicate_name == "Array" {
            let arrow = self.get_or_cache(Expression::predicate_addressing(&predicate_name, "col0", predicate_id));
            let element = self.get_or_cache(Expression::subscript_addressing(arrow.clone(), "value"));
            graph.connect(Edge::field_belonging(arrow, element.clone(), bounds));
            graph.connect(Edge::equality_of_element(result.clone(), element, bounds));
        }

        self.connect_arguments(graph, &predicate_name, predicate_id, &result, bounds);

        // Adjust bounds based on predicate name
        let adjusted_bounds = adjust_bounds_for_predicate(bounds, call_obj.get("predicate_name"));

        (result, adjusted_bounds)
    }

    /// What a function's value has of its arguments' types: the greatest of
    /// some values is one of them, the element of a list one of its own.
    fn connect_arguments(&mut self, graph: &mut TypesGraph, function: &str, id: usize, result: &Expression, bounds: Bounds) {
        let argument = |field| Expression::predicate_addressing(function, field, id);
        // A field of `key -> value`, a record of both (`arg` and `value`).
        let mut part = |of: Expression, field| {
            let part = Expression::subscript_addressing(of.clone(), field);
            graph.connect(Edge::field_belonging(of, part.clone(), bounds));
            part
        };
        let edges = match function {
            "->" => vec![
                Edge::equality(part(result.clone(), "arg"), argument("left"), bounds),
                Edge::equality(part(result.clone(), "value"), argument("right"), bounds),
            ],
            "ArgMax" | "ArgMin" => vec![Edge::equality(result.clone(), part(argument("col0"), "arg"), bounds)],
            "ArgMaxK" | "ArgMinK" => vec![Edge::equality_of_element(result.clone(), part(argument("col0"), "arg"), bounds)],
            "Array" => vec![Edge::equality_of_element(result.clone(), part(argument("col0"), "value"), bounds)],
            "Max" | "Min" | "Mode" | "Sort" | "Unique" | "CumulativeMax" | "CumulativeMin" | "WindowMax" | "WindowMin" => {
                vec![Edge::equality(result.clone(), argument("col0"), bounds)]
            }
            "Element" => vec![Edge::equality_of_element(argument("col0"), result.clone(), bounds)],
            _ => Vec::new(),
        };
        edges.into_iter().for_each(|edge| graph.connect(edge));
    }

    /// Convert a subscript expression.
    fn convert_subscript(&mut self, graph: &mut TypesGraph, subscript: &Json) -> (Expression, Bounds) {
        let sub_obj = subscript.as_object();

        let record_expr = match sub_obj.get("record") {
            Some(r) => r,
            None => return (self.unknown(), (0, 0)),
        };

        let (record, (left_start, _)) = self.convert_expression(graph, record_expr);

        let field_name = sub_obj
            .get("subscript")
            .and_then(|s| s.as_object().get("literal"))
            .and_then(|l| l.as_object().get("the_symbol"))
            .and_then(|sym| sym.as_object().get("symbol"))
            .map(|s| s.as_str())
            .unwrap_or("");

        let field_end = sub_obj
            .get("subscript")
            .and_then(|s| s.as_object().get("literal"))
            .and_then(|l| l.as_object().get("the_symbol"))
            .and_then(|sym| sym.as_object().get("symbol"))
            .map(|s| get_end_from_value(s))
            .unwrap_or(0);

        let result = self.get_or_cache(Expression::subscript_addressing(record.clone(), field_name));
        let bounds = (left_start, field_end);

        graph.connect(Edge::field_belonging(record, result.clone(), bounds));

        (result, bounds)
    }

    /// Convert a record expression.
    fn convert_record(&mut self, graph: &mut TypesGraph, field_values: &Json) -> (Expression, Bounds) {
        let mut fields = HashMap::new();
        let mut total_min: Option<i64> = None;
        let mut total_max: Option<i64> = None;

        for field in field_values.as_array() {
            let field_obj = field.as_object();
            let field_name = match field_obj.get("field") {
                Some(f) if f.is_string() => f.as_str().to_string(),
                Some(f) if f.is_int() => format!("col{}", f.as_int()),
                _ => continue,
            };

            let value_expr = match field_obj.get("value") {
                Some(v) => match v.as_object().get("expression") {
                    Some(e) => e,
                    None => continue,
                },
                None => continue,
            };

            let (expr, bounds) = self.convert_expression(graph, value_expr);
            fields.insert(field_name, expr);
            total_min = Some(min_ignoring_none(total_min, bounds.0));
            total_max = Some(max_ignoring_none(total_max, bounds.1));
        }

        let bounds = (
            total_min.map(|m| m - 1).unwrap_or(0),
            total_max.map(|m| m + 1).unwrap_or(0),
        );
        // The literal holds its fields as they are known here: the record has
        // a vertex of its own, tied to what is learnt of each field later.
        let result = self.unknown();
        for (name, value) in &fields {
            let field = self.get_or_cache(Expression::subscript_addressing(result.clone(), name));
            graph.connect(Edge::field_belonging(result.clone(), field.clone(), bounds));
            graph.connect(Edge::equality(field, value.clone(), bounds));
        }
        graph.connect(Edge::equality(result.clone(), Expression::record_literal(fields), bounds));
        (result, bounds)
    }

    /// Convert an implication (if-then-else) expression.
    fn convert_implication(&mut self, graph: &mut TypesGraph, implication: &Json) -> (Expression, Bounds) {
        let impl_obj = implication.as_object();
        let inner_var_name = format!("_IfNode{}", self.if_statements_counter);
        self.if_statements_counter += 1;
        let inner_variable = self.rule_variable(&inner_var_name);

        // Process otherwise clause
        let (otherwise_expr, (mut common_left, mut common_right)) =
            if let Some(otherwise) = impl_obj.get("otherwise") {
                self.convert_expression(graph, otherwise)
            } else {
                (Expression::NullLiteral, (0, 0))
            };

        graph.connect(Edge::equality(
            inner_variable.clone(),
            otherwise_expr,
            (common_left, common_right),
        ));

        // Process if-then clauses
        if let Some(if_thens) = impl_obj.get("if_then") {
            for if_then in if_thens.as_array() {
                let if_then_obj = if_then.as_object();

                // Process condition (for side effects on graph)
                if let Some(condition) = if_then_obj.get("condition") {
                    let _ = self.convert_expression(graph, condition);
                }

                // Process consequence
                if let Some(consequence) = if_then_obj.get("consequence") {
                    let (value_expr, (left, right)) = self.convert_expression(graph, consequence);
                    graph.connect(Edge::equality(
                        inner_variable.clone(),
                        value_expr,
                        (left, right),
                    ));
                    common_left = min_ignoring_none(Some(common_left), left);
                    common_right = max_ignoring_none(Some(common_right), right);
                }
            }
        }

        (inner_variable, (common_left, common_right))
    }
}

/// Get bounds from a JSON value that may have start/stop fields.
fn get_bounds_from_value(value: Option<&Json>) -> Bounds {
    match value {
        Some(v) if v.is_object() => {
            let obj = v.as_object();
            let start = obj
                .get("start")
                .and_then(|s| if s.is_int() { Some(s.as_int() as i64) } else { None })
                .unwrap_or(0);
            let stop = obj
                .get("stop")
                .and_then(|s| if s.is_int() { Some(s.as_int() as i64) } else { None })
                .unwrap_or(0);
            (start, stop)
        }
        _ => (0, 0),
    }
}

/// Get end position from a JSON value.
fn get_end_from_value(value: &Json) -> i64 {
    if !value.is_object() {
        return 0;
    }
    value.as_object()
        .get("stop")
        .and_then(|s| if s.is_int() { Some(s.as_int() as i64) } else { None })
        .unwrap_or(0)
}

/// Adjust bounds based on predicate name position.
fn adjust_bounds_for_predicate(bounds: Bounds, predicate_name: Option<&Json>) -> Bounds {
    match predicate_name {
        Some(pn) if pn.is_object() => {
            let obj = pn.as_object();
            let pn_start = obj
                .get("start")
                .and_then(|s| if s.is_int() { Some(s.as_int() as i64) } else { None });
            let pn_stop = obj
                .get("stop")
                .and_then(|s| if s.is_int() { Some(s.as_int() as i64) } else { None });
            (
                min_ignoring_none(pn_start, bounds.0),
                max_ignoring_none(pn_stop, bounds.1),
            )
        }
        _ => bounds,
    }
}

fn min_ignoring_none(left: Option<i64>, right: i64) -> i64 {
    match left {
        Some(l) => l.min(right),
        None => right,
    }
}

fn max_ignoring_none(left: Option<i64>, right: i64) -> i64 {
    match left {
        Some(l) => l.max(right),
        None => right,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_builder_new() {
        let builder = TypesGraphBuilder::new();
        assert!(builder.predicate_usages.is_empty());
    }

    fn infers(code: &str) -> bool {
        let parsed = crate::parser::parse_file(code, None, &[]).unwrap();
        let rules = parsed.as_object()["rule"].as_array();
        super::super::TypeInference::new(TypesGraphBuilder::new().run_rules(rules.iter())).infer().is_ok()
    }

    #[test]
    fn test_comparison_sides_are_one_type() {
        let facts = r#"Card(bin: 4017, scheme: "GlobalCard");"#;
        assert!(infers(&format!("{facts}\nHigh(bin:) :- Card(bin:), bin > 4000;")));
        assert!(infers(&format!("{facts}\nNamed(scheme:) :- Card(scheme:), scheme != \"NexPay\";")));
        // Text against a number: refused here, not by the database at run time.
        assert!(!infers(&format!("{facts}\nOdd(scheme:) :- Card(scheme:), 1 <= scheme;")));
        assert!(!infers(&format!("{facts}\nOdd(bin:) :- Card(bin:, scheme:), bin < scheme;")));
    }

    /// The type of a value crosses the records and lists it is put in.
    #[test]
    fn test_a_type_crosses_records_and_ordered_lists() {
        let parsed = crate::parser::parse_file(
            "W(m:, l? Array= p -> {q:, a:}) distinct :- m in [0], p in [0], q in [\"A\"], a == Split(\"x,y\", \",\");\n\
             V() Array= m -> {i: m, l:} :- W(m:, l:);", None, &[]).unwrap();
        let rules = parsed.as_object()["rule"].as_array();
        let mut inference = super::super::TypeInference::new(TypesGraphBuilder::new().run_rules(rules.iter()));
        inference.infer().unwrap();
        assert_eq!(
            inference.get_type("V", "synalog_value").unwrap().to_string(),
            "[{i: number, l: [{a: [string], q: string}]}]"
        );
    }

    /// A built-in's argument of the wrong type is refused here, not by the
    /// database at run time; of the right type, accepted.
    #[test]
    fn test_builtin_arguments_have_their_type() {
        let facts = r#"Card(bin: 4017, scheme: "GlobalCard", active: true);"#;
        for (wrong, right) in [
            ("v = Upper(bin)", "v = Upper(scheme)"),
            ("v = Substr(scheme, \"a\", 2)", "v = Substr(scheme, 1, 2)"),
            ("v = Round(scheme)", "v = Round(bin)"),
            ("v = scheme * 2", "v = bin * 2"),
            ("v = -scheme", "v = -bin"),
            ("v = Replace(bin, \"a\", \"b\")", "v = Replace(scheme, \"a\", \"b\")"),
            ("v = Lpad(scheme, \"8\", \"0\")", "v = Lpad(scheme, 8, \"0\")"),
            ("v = (bin && active)", "v = (active && active)"),
            ("v = !bin", "v = !active"),
        ] {
            let rule = |call: &str| format!("{facts}\nT(v:) :- Card(bin:, scheme:, active:), {call};");
            assert!(!infers(&rule(wrong)), "accepted: {wrong}");
            assert!(infers(&rule(right)), "refused: {right}");
        }
        // An aggregate's argument, too.
        assert!(!infers(&format!("{facts}\nT(scheme:, s? += scheme) distinct :- Card(scheme:);")));
        assert!(infers(&format!("{facts}\nT(scheme:, s? += bin) distinct :- Card(scheme:, bin:);")));
    }

    #[test]
    fn test_a_subquery_is_typed_with_its_rule() {
        let facts = r#"Card(bin: 4017, scheme: "GlobalCard");
            Scheme(name: "GlobalCard", fee: 2);"#;
        assert!(infers(&format!("{facts}\nLone(bin:) :- Card(bin:, scheme:), ~Scheme(name: scheme);")));
        // A number where the negated predicate holds text, as in an aggregate.
        assert!(!infers(&format!("{facts}\nLone(bin:) :- Card(bin:), ~Scheme(name: bin);")));
        assert!(!infers(&format!("{facts}\nN(bin:, n? += 1) distinct :- Card(bin:), n = Count{{s :- Scheme(name: s, fee: bin), s > 1}};")));
        // Its value is its aggregate's: a count is a number.
        assert!(infers(&format!("{facts}\nN(bin:, n:) :- Card(bin:), n = Count{{b :- Card(bin: b)}}, n > 1;")));
        assert!(!infers(&format!("{facts}\nN(bin:, n:) :- Card(bin:), n = Count{{b :- Card(bin: b)}}, n == \"x\";")));
    }

    /// Every variable a rule names, at any depth.
    fn named_variables(node: &Json, names: &mut HashSet<String>) {
        match node {
            Json::Object(o) => {
                if let Some(name) = o.get("variable").and_then(|v| v.as_object().get("var_name")) {
                    names.insert(if name.is_int() { name.as_int().to_string() } else { name.as_str().to_string() });
                }
                o.iter().for_each(|(_, child)| named_variables(child, names));
            }
            Json::Array(a) => a.iter().for_each(|child| named_variables(child, names)),
            _ => {}
        }
    }

    /// The variables an expression of the type graph stands for.
    fn typed_variables(expression: &Expression, names: &mut HashSet<String>) {
        match expression {
            Expression::Variable { variable_name, .. } => {
                names.insert(variable_name.split('@').next().unwrap_or_default().to_string());
            }
            Expression::SubscriptAddressing { base, .. } => typed_variables(base, names),
            Expression::ListLiteral { elements, .. } => elements.iter().for_each(|e| typed_variables(e, names)),
            Expression::RecordLiteral { fields, .. } => fields.values().for_each(|e| typed_variables(e, names)),
            _ => {}
        }
    }

    fn programs(dir: &std::path::Path, found: &mut Vec<std::path::PathBuf>) {
        for entry in std::fs::read_dir(dir).unwrap().flatten() {
            let path = entry.path();
            if path.is_dir() {
                programs(&path, found);
            } else if path.extension().is_some_and(|e| e == "l") {
                found.push(path);
            }
        }
    }

    /// Wherever a variable stands in a rule (a negation, an aggregate's body,
    /// a condition, a list), the type graph has it: inference cannot pass over
    /// a part of a rule, and a mistake there wait for the database. Checked on
    /// every test program.
    #[test]
    fn test_every_variable_of_every_rule_is_typed() {
        let mut files = Vec::new();
        programs(&std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("tests/programs"), &mut files);
        let (mut rules, mut missed) = (0, Vec::new());
        for file in &files {
            let source = std::fs::read_to_string(file).unwrap();
            let Ok(parsed) = crate::parser::parse_file(&source, None, &[]) else { continue };
            let Some(all) = parsed.as_object().get("rule") else { continue };
            for rule in all.as_array() {
                let head = rule.as_object().get("head").and_then(|h| h.as_object().get("predicate_name"));
                if head.is_none_or(|name| name.as_str().starts_with('@')) {
                    continue;
                }
                rules += 1;
                let mut named = HashSet::new();
                named_variables(rule, &mut named);
                let mut typed = HashSet::new();
                for graph in TypesGraphBuilder::new().run_rules([rule]).values() {
                    for edge in graph.edges() {
                        match edge {
                            Edge::Equality { left, right, .. } => [left, right].iter().for_each(|e| typed_variables(e, &mut typed)),
                            Edge::EqualityOfElement { list, element, .. } => [list, element].iter().for_each(|e| typed_variables(e, &mut typed)),
                            Edge::FieldBelonging { parent, field, .. } => [parent, field].iter().for_each(|e| typed_variables(e, &mut typed)),
                            Edge::PredicateArgument { synalog_value, argument, .. } => [synalog_value, argument].iter().for_each(|e| typed_variables(e, &mut typed)),
                        }
                    }
                }
                let mut missing: Vec<_> = named.difference(&typed).cloned().collect();
                if !missing.is_empty() {
                    missing.sort();
                    let text = rule.as_object().get("full_text").map(|t| t.as_str().to_string()).unwrap_or_default();
                    missed.push(format!("{}: {:?} in {}", file.display(), missing, text));
                }
            }
        }
        assert!(rules > 5000, "{} rules read", rules);
        assert!(missed.is_empty(), "{} rules have untyped variables, e.g.\n{}", missed.len(), missed.iter().take(15).cloned().collect::<Vec<_>>().join("\n"));
    }

    /// A type mistake refused at the top of a rule is refused wherever it
    /// stands; the same rule with the right types is not.
    #[test]
    fn test_a_mistake_is_refused_in_every_context() {
        let facts = r#"Card(bin: 4017, scheme: "GlobalCard");
            Scheme(name: "GlobalCard", fee: 2);"#;
        // (a mistake, the same with the right types), over `bin`, a number.
        let mistakes = [
            ("Scheme(name: bin)", "Scheme(fee: bin)"),
            ("bin == \"x\"", "bin == 1"),
        ];
        let contexts = [
            "C(bin:) :- Card(bin:), {};",
            "C(bin:) :- Card(bin:), ~({});",
            "C(bin:) :- Card(bin:), ~(Card(bin:), ~({}));",
            "C(bin:) :- Card(bin:), ({} | Card(bin:));",
            "C(bin:, n:) :- Card(bin:), n = Count{{b :- Card(bin: b), {}}};",
            "C(bin:, n:) :- Card(bin:), n = Count{{b :- Card(bin: b), ~({})}};",
        ];
        for context in contexts {
            for (wrong, right) in mistakes {
                let rule = |atom: &str| format!("{facts}\n{}", context.replace("{}", atom).replace("{{", "{").replace("}}", "}"));
                assert!(!infers(&rule(wrong)), "accepted: {}", rule(wrong));
                assert!(infers(&rule(right)), "refused: {}", rule(right));
            }
        }
    }

    #[test]
    fn test_a_subquerys_own_variables_are_its_own() {
        let facts = r#"Card(bin: 4017, scheme: "GlobalCard");
            Scheme(name: "GlobalCard", fee: 2);"#;
        // `x` is a number in one negation and text in the other: two variables.
        assert!(infers(&format!("{facts}\nOdd(bin:) :- Card(bin:), ~Scheme(fee: x), ~Card(scheme: x);")));
    }
}
