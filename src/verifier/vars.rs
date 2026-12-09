// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Variable collection utilities for Synalog AST.
//!
//! Mirrors the Lean 4 specification for variable analysis.

use std::collections::HashSet;
use crate::parser::Json;

/// Comparison operators that don't bind variables.
use crate::compiler::rule_translate::is_constraint_predicate;


/// Aggregation functions.
const AGGREGATION_FNS: &[&str] = &["Sum", "Count", "Min", "Max", "Avg", "List", "Array", "ArrayConcat"];

/// Collects variables from Synalog AST nodes.
pub struct VarCollector;

impl VarCollector {
    /// Collect all variables in an expression.
    pub fn expr_vars(expr: &Json) -> HashSet<String> {
        let mut vars = HashSet::new();
        Self::collect_expr_vars(expr, &mut vars);
        vars
    }

    fn collect_expr_vars(expr: &Json, vars: &mut HashSet<String>) {
        let obj = expr.as_object();

        // Variable
        if let Some(var_obj) = obj.get("variable") {
            let name = var_obj.as_object()["var_name"].as_var_name();
            if name != "_" {
                vars.insert(name);
            }
            return;
        }

        // Literal - no variables
        if obj.contains_key("literal") {
            return;
        }

        // Call (predicate application or function)
        if let Some(call_obj) = obj.get("call") {
            Self::collect_record_vars(call_obj.as_object().get("record"), vars);
            return;
        }

        // Aggregation
        if let Some(agg_obj) = obj.get("aggregation") {
            if let Some(inner) = agg_obj.as_object().get("expression") {
                Self::collect_expr_vars(inner, vars);
            }
            return;
        }

        // Combine (subquery) - collect from the embedded rule
        if let Some(combine_obj) = obj.get("combine") {
            Self::collect_rule_vars(combine_obj, vars);
            return;
        }

        // Implication
        if let Some(impl_obj) = obj.get("implication") {
            if let Some(cond) = impl_obj.as_object().get("condition") {
                Self::collect_expr_vars(cond, vars);
            }
            if let Some(cons) = impl_obj.as_object().get("consequence") {
                Self::collect_expr_vars(cons, vars);
            }
            if let Some(otherwise) = impl_obj.as_object().get("otherwise") {
                Self::collect_expr_vars(otherwise, vars);
            }
            return;
        }

        // Record fields
        if let Some(record) = obj.get("record") {
            Self::collect_record_vars(Some(record), vars);
        }
    }

    fn collect_record_vars(record: Option<&Json>, vars: &mut HashSet<String>) {
        let Some(rec) = record else { return };
        let rec_obj = rec.as_object();
        if let Some(fv_arr) = rec_obj.get("field_value") {
            for fv in fv_arr.as_array() {
                if let Some(value) = fv.as_object().get("value") {
                    if let Some(expr) = value.as_object().get("expression") {
                        Self::collect_expr_vars(expr, vars);
                    }
                }
            }
        }
    }

    /// Collect variables from expression, stopping at aggregation function calls.
    fn collect_expr_vars_excluding_aggregations(expr: &Json, vars: &mut HashSet<String>) {
        let obj = expr.as_object();

        // Variable
        if let Some(var_obj) = obj.get("variable") {
            let name = var_obj.as_object()["var_name"].as_var_name();
            if name != "_" {
                vars.insert(name);
            }
            return;
        }

        // Literal - no variables
        if obj.contains_key("literal") {
            return;
        }

        // Call - stop if it's an aggregation function
        if let Some(call_obj) = obj.get("call") {
            let pred_name = call_obj.as_object()["predicate_name"].as_str();
            if AGGREGATION_FNS.contains(&pred_name) {
                // Don't collect vars inside aggregations
                return;
            }
            // Non-aggregation call: collect its args
            Self::collect_record_vars_excluding_aggregations(call_obj.as_object().get("record"), vars);
            return;
        }

        // Aggregation node
        if obj.contains_key("aggregation") {
            // Don't collect vars inside aggregations
            return;
        }

        // Record fields
        if let Some(record) = obj.get("record") {
            Self::collect_record_vars_excluding_aggregations(Some(record), vars);
        }
    }

    fn collect_record_vars_excluding_aggregations(record: Option<&Json>, vars: &mut HashSet<String>) {
        let Some(rec) = record else { return };
        let rec_obj = rec.as_object();
        if let Some(fv_arr) = rec_obj.get("field_value") {
            for fv in fv_arr.as_array() {
                if let Some(value) = fv.as_object().get("value") {
                    if let Some(expr) = value.as_object().get("expression") {
                        Self::collect_expr_vars_excluding_aggregations(expr, vars);
                    }
                }
            }
        }
    }

    fn collect_rule_vars(rule: &Json, vars: &mut HashSet<String>) {
        let obj = rule.as_object();

        // Head variables
        if let Some(head) = obj.get("head") {
            Self::collect_record_vars(head.as_object().get("record"), vars);
        }

        // Body variables
        if let Some(body) = obj.get("body") {
            Self::collect_conjunction_vars(body, vars);
        }
    }

    fn collect_conjunction_vars(body: &Json, vars: &mut HashSet<String>) {
        let obj = body.as_object();
        if let Some(conj) = obj.get("conjunction") {
            if let Some(conjuncts) = conj.as_object().get("conjunct") {
                for c in conjuncts.as_array() {
                    Self::collect_conjunct_vars(c, vars);
                }
            }
        }
    }

    /// Collect variables from a conjunct.
    pub fn collect_conjunct_vars(conjunct: &Json, vars: &mut HashSet<String>) {
        let obj = conjunct.as_object();

        // Positive predicate
        if let Some(pred) = obj.get("predicate") {
            Self::collect_record_vars(pred.as_object().get("record"), vars);
            return;
        }

        // Unification
        if let Some(unif) = obj.get("unification") {
            if let Some(lhs) = unif.as_object().get("left_hand_side") {
                Self::collect_expr_vars(lhs, vars);
            }
            if let Some(rhs) = unif.as_object().get("right_hand_side") {
                Self::collect_expr_vars(rhs, vars);
            }
            return;
        }

        // Inclusion (x in List)
        if let Some(incl) = obj.get("inclusion") {
            if let Some(elem) = incl.as_object().get("element") {
                Self::collect_expr_vars(elem, vars);
            }
            if let Some(list) = incl.as_object().get("list") {
                Self::collect_expr_vars(list, vars);
            }
            return;
        }

        // Disjunction
        if let Some(disj) = obj.get("disjunction") {
            if let Some(branches) = disj.as_object().get("disjunct") {
                for branch in branches.as_array() {
                    Self::collect_conjunction_vars(branch, vars);
                }
            }
        }
    }

    /// Get variables appearing in rule head.
    pub fn head_vars(rule: &Json) -> HashSet<String> {
        let mut vars = HashSet::new();
        if let Some(head) = rule.as_object().get("head") {
            // A combine's variables are its own, given values by its body
            // (`m: (combine Max= v :- E(g:, v:))`).
            let record = head.as_object().get("record").map(without_combines);
            Self::collect_record_vars(record.as_ref(), &mut vars);
        }
        vars
    }

    /// Input-argument variables of a value-function definition (`F(a, b) = v`).
    ///
    /// A value-function's head record carries a `synalog_value` field (the
    /// returned value); its *other* fields are input parameters, bound by the
    /// caller rather than the body. Returns those parameter variables so the
    /// safety checks treat them as bound. For an ordinary predicate (no
    /// `synalog_value` field) this is empty, leaving predicate checks unchanged.
    pub fn function_input_vars(rule: &Json) -> HashSet<String> {
        let mut vars = HashSet::new();
        let Some(head) = rule.as_object().get("head") else {
            return vars;
        };
        let Some(record) = head.as_object().get("record") else {
            return vars;
        };
        let Some(fv_arr) = record.as_object().get("field_value") else {
            return vars;
        };
        let fields = fv_arr.as_array();
        let is_function = fields
            .iter()
            .any(|fv| matches!(fv.as_object().get("field"), Some(Json::Str(s)) if s == "synalog_value"));
        if !is_function {
            return vars;
        }
        for fv in fields {
            let is_value =
                matches!(fv.as_object().get("field"), Some(Json::Str(s)) if s == "synalog_value");
            if is_value {
                continue;
            }
            if let Some(expr) = fv.as_object().get("value").and_then(|v| v.as_object().get("expression")) {
                Self::collect_expr_vars(expr, &mut vars);
            }
        }
        vars
    }

    /// Get variables appearing in rule body.
    pub fn body_vars(rule: &Json) -> HashSet<String> {
        let mut vars = HashSet::new();
        if let Some(body) = rule.as_object().get("body") {
            Self::collect_conjunction_vars(body, &mut vars);
        }
        vars
    }

    /// Get variables bound positively (safe to use in head/negation).
    pub fn positive_vars(rule: &Json) -> HashSet<String> {
        Self::positive_vars_from(rule, HashSet::new())
    }

    /// The variables a rule's body gives a value, `given` included (the
    /// caller binds those): `positive_vars` with variables bound elsewhere.
    pub fn positive_vars_from(rule: &Json, given: HashSet<String>) -> HashSet<String> {
        let mut vars = given;
        if let Some(body) = rule.as_object().get("body") {
            Self::collect_positive_vars(body, &mut vars);
        }
        vars
    }

    /// The variables `body` gives a value, added to `vars` (those already
    /// bound, outside it). A unification gives a value to a side only when
    /// the other side's variables all have one (`s == a + 1` gives `s` once
    /// `a` is bound, never `a`), to a fixpoint: the order of the conjuncts
    /// is free.
    fn collect_positive_vars(body: &Json, vars: &mut HashSet<String>) {
        let obj = body.as_object();
        if let Some(conj) = obj.get("conjunction") {
            if let Some(conjuncts) = conj.as_object().get("conjunct") {
                loop {
                    let before = vars.len();
                    for c in conjuncts.as_array() {
                        Self::collect_conjunct_positive_vars(c, vars);
                    }
                    if vars.len() == before {
                        break;
                    }
                }
            }
        }
    }

    /// The variables an expression stands for as a pattern (a variable, or
    /// a record of patterns): what a unification can give a value to.
    fn collect_pattern_vars(expr: &Json, vars: &mut HashSet<String>) {
        let obj = expr.as_object();
        if let Some(var_obj) = obj.get("variable") {
            let name = var_obj.as_object()["var_name"].as_var_name();
            if name != "_" {
                vars.insert(name);
            }
        } else if let Some(fv_arr) = obj
            .get("record")
            .and_then(|r| r.as_object().get("field_value"))
        {
            for fv in fv_arr.as_array() {
                if let Some(e) = fv.as_object().get("value").and_then(|v| v.as_object().get("expression")) {
                    Self::collect_pattern_vars(e, vars);
                }
            }
        }
    }

    fn collect_conjunct_positive_vars(conjunct: &Json, vars: &mut HashSet<String>) {
        let obj = conjunct.as_object();

        // Positive predicate - binds variables
        if let Some(pred) = obj.get("predicate") {
            let pred_name = pred.as_object()["predicate_name"].as_str();
            // Conditions (comparisons, `!`, `&&`, `Like`, the IsNull of a
            // negation, ...) constrain but don't bind variables.
            if !is_constraint_predicate(pred_name) {
                Self::collect_record_vars(pred.as_object().get("record"), vars);
            }
            return;
        }

        // Unification - binds variables (excluding those inside aggregations)
        if let Some(unif) = obj.get("unification") {
            let unif = unif.as_object();
            let (Some(lhs), Some(rhs)) = (unif.get("left_hand_side"), unif.get("right_hand_side"))
            else {
                return;
            };
            for (target, value) in [(lhs, rhs), (rhs, lhs)] {
                // A combine's variables are its own, given values by its body.
                let mut needed = HashSet::new();
                Self::collect_expr_vars(&without_combines(value), &mut needed);
                if needed.is_subset(vars) {
                    Self::collect_pattern_vars(target, vars);
                }
            }
            return;
        }

        // Inclusion - element is bound
        if let Some(incl) = obj.get("inclusion") {
            if let Some(elem) = incl.as_object().get("element") {
                Self::collect_expr_vars(elem, vars);
            }
            return;
        }

        // Disjunction - only vars in ALL branches are bound
        if let Some(disj) = obj.get("disjunction") {
            if let Some(branches) = disj.as_object().get("disjunct") {
                let branch_arr = branches.as_array();
                if branch_arr.is_empty() {
                    return;
                }
                // Intersection of all branches
                let mut common: Option<HashSet<String>> = None;
                for branch in branch_arr {
                    // A branch reads what the conjunction already bound.
                    let mut branch_vars = vars.clone();
                    Self::collect_positive_vars(branch, &mut branch_vars);
                    common = Some(match common {
                        None => branch_vars,
                        Some(c) => c.intersection(&branch_vars).cloned().collect(),
                    });
                }
                if let Some(c) = common {
                    vars.extend(c);
                }
            }
        }
    }

    /// Variables whose value the unifications of a rule body read: those of
    /// either side that are not a pattern a unification gives a value to
    /// (`a` in `s == a + 1`), a combine's own left out, in every branch of
    /// its disjunctions.
    pub fn read_vars(rule: &Json) -> HashSet<String> {
        fn walk(body: &Json, read: &mut HashSet<String>, targets: &mut HashSet<String>) {
            let Some(conj) = body.as_object().get("conjunction") else { return };
            let Some(conjuncts) = conj.as_object().get("conjunct") else { return };
            for conjunct in conjuncts.as_array() {
                let obj = conjunct.as_object();
                if let Some(unif) = obj.get("unification") {
                    for side in ["left_hand_side", "right_hand_side"] {
                        if let Some(e) = unif.as_object().get(side) {
                            VarCollector::collect_expr_vars(&without_combines(e), read);
                            VarCollector::collect_pattern_vars(e, targets);
                        }
                    }
                } else if let Some(disj) = obj.get("disjunction") {
                    if let Some(branches) = disj.as_object().get("disjunct") {
                        for branch in branches.as_array() {
                            walk(branch, read, targets);
                        }
                    }
                }
            }
        }
        let (mut read, mut targets) = (HashSet::new(), HashSet::new());
        if let Some(body) = rule.as_object().get("body") {
            walk(body, &mut read, &mut targets);
        }
        read.retain(|v| !targets.contains(v));
        read
    }

    /// Variables of the comparisons (`x > 2`) of a rule body, in every
    /// branch of its disjunctions.
    pub fn compared_vars(rule: &Json) -> HashSet<String> {
        fn walk(body: &Json, vars: &mut HashSet<String>) {
            let Some(conj) = body.as_object().get("conjunction") else { return };
            let Some(conjuncts) = conj.as_object().get("conjunct") else { return };
            for conjunct in conjuncts.as_array() {
                let obj = conjunct.as_object();
                if let Some(pred) = obj.get("predicate") {
                    let name = pred.as_object()["predicate_name"].as_str();
                    if is_constraint_predicate(name) && name != "IsNull" {
                        // A combine's variables are its own, given values by
                        // its body (`kg > (combine Avg= w :- Ship(kg: w))`).
                        let record = pred.as_object().get("record").map(without_combines);
                        VarCollector::collect_record_vars(record.as_ref(), vars);
                    }
                } else if let Some(disj) = obj.get("disjunction") {
                    if let Some(branches) = disj.as_object().get("disjunct") {
                        for branch in branches.as_array() {
                            walk(branch, vars);
                        }
                    }
                }
            }
        }
        let mut vars = HashSet::new();
        if let Some(body) = rule.as_object().get("body") {
            walk(body, &mut vars);
        }
        vars
    }

    /// Get variables appearing in negated predicates. `outer`: those the
    /// rule binds outside its negations, which a negation's body reads
    /// (`~(A(x: t), t == o + 1)` gives `t` a value from `o`).
    pub fn negated_vars(rule: &Json, outer: &HashSet<String>) -> HashSet<String> {
        let mut vars = HashSet::new();
        if let Some(body) = rule.as_object().get("body") {
            Self::collect_negated_vars(body, outer, &mut vars);
        }
        vars
    }

    fn collect_negated_vars(body: &Json, outer: &HashSet<String>, vars: &mut HashSet<String>) {
        let obj = body.as_object();
        if let Some(conj) = obj.get("conjunction") {
            if let Some(conjuncts) = conj.as_object().get("conjunct") {
                for c in conjuncts.as_array() {
                    Self::collect_conjunct_negated_vars(c, outer, vars);
                }
            }
        }
    }

    fn collect_conjunct_negated_vars(conjunct: &Json, outer: &HashSet<String>, vars: &mut HashSet<String>) {
        let obj = conjunct.as_object();

        // IsNull wrapping a combine = negation
        if let Some(pred) = obj.get("predicate") {
            let pred_name = pred.as_object()["predicate_name"].as_str();
            if pred_name == "IsNull" {
                // Get the inner combine's variables
                if let Some(fv_arr) = pred.as_object().get("record")
                    .and_then(|r| r.as_object().get("field_value"))
                {
                    for fv in fv_arr.as_array() {
                        if let Some(expr) = fv.as_object().get("value")
                            .and_then(|v| v.as_object().get("expression"))
                        {
                            if let Some(combine) = expr.as_object().get("combine") {
                                // A variable the negation binds itself and uses
                                // again (`~(A(id:, h:), h > 10)`) is its own: not
                                // negated. One used once is a wildcard, refused.
                                let mut inner = HashSet::new();
                                Self::collect_expr_vars(expr, &mut inner);
                                let mut bound = outer.clone();
                                let mut uses = std::collections::HashMap::new();
                                if let Some(body) = combine.as_object().get("body") {
                                    Self::collect_positive_vars(body, &mut bound);
                                    Self::count_var_uses(body, &mut uses);
                                }
                                vars.extend(inner.into_iter().filter(|v| {
                                    !(bound.contains(v) && uses.get(v).is_some_and(|n| *n >= 2))
                                }));
                            }
                        }
                    }
                }
            }
            return;
        }

        // Disjunction - recurse
        if let Some(disj) = obj.get("disjunction") {
            if let Some(branches) = disj.as_object().get("disjunct") {
                for branch in branches.as_array() {
                    Self::collect_negated_vars(branch, outer, vars);
                }
            }
        }
    }

    /// How many times each variable is written in `node`.
    fn count_var_uses(node: &Json, uses: &mut std::collections::HashMap<String, usize>) {
        match node {
            Json::Object(o) => {
                if let Some(var) = o.get("variable").filter(|v| v.is_object()) {
                    if let Some(name) = var.as_object().get("var_name") {
                        *uses.entry(name.as_var_name()).or_insert(0) += 1;
                    }
                }
                for (_, v) in o.iter() {
                    Self::count_var_uses(v, uses);
                }
            }
            Json::Array(a) => a.iter().for_each(|v| Self::count_var_uses(v, uses)),
            _ => {}
        }
    }

    /// Get variables appearing in aggregations.
    pub fn aggregation_vars(rule: &Json) -> HashSet<String> {
        let mut vars = HashSet::new();
        if let Some(body) = rule.as_object().get("body") {
            Self::collect_aggregation_vars_body(body, &mut vars);
        }
        // Aggregates are usually in the head: `Total(t? += amount) distinct :- ...`.
        if let Some(fields) = rule.as_object().get("head")
            .and_then(|h| h.as_object().get("record"))
            .and_then(|r| r.as_object().get("field_value"))
        {
            for fv in fields.as_array() {
                if let Some(agg) = fv.as_object().get("value")
                    .and_then(|v| v.as_object().get("aggregation"))
                    .and_then(|a| a.as_object().get("expression"))
                {
                    // A combine inside is its own, given values by its body.
                    Self::collect_expr_vars(&without_combines(agg), &mut vars);
                }
            }
        }
        vars
    }

    fn collect_aggregation_vars_body(body: &Json, vars: &mut HashSet<String>) {
        let obj = body.as_object();
        if let Some(conj) = obj.get("conjunction") {
            if let Some(conjuncts) = conj.as_object().get("conjunct") {
                for c in conjuncts.as_array() {
                    Self::collect_aggregation_vars_conjunct(c, vars);
                }
            }
        }
    }

    fn collect_aggregation_vars_conjunct(conjunct: &Json, vars: &mut HashSet<String>) {
        let obj = conjunct.as_object();

        // Check predicates for aggregation expressions
        if let Some(pred) = obj.get("predicate") {
            if let Some(record) = pred.as_object().get("record") {
                if let Some(fv_arr) = record.as_object().get("field_value") {
                    for fv in fv_arr.as_array() {
                        if let Some(expr) = fv.as_object().get("value")
                            .and_then(|v| v.as_object().get("expression"))
                        {
                            Self::collect_aggregation_vars_expr(expr, vars);
                        }
                    }
                }
            }
            return;
        }

        // Check unifications for aggregation expressions (e.g., total == Sum(y))
        if let Some(unif) = obj.get("unification") {
            if let Some(rhs) = unif.as_object().get("right_hand_side") {
                Self::collect_aggregation_vars_expr(rhs, vars);
            }
            if let Some(lhs) = unif.as_object().get("left_hand_side") {
                Self::collect_aggregation_vars_expr(lhs, vars);
            }
            return;
        }

        // Handle disjunctions - recurse into branches
        if let Some(disj) = obj.get("disjunction") {
            if let Some(branches) = disj.as_object().get("disjunct") {
                for branch in branches.as_array() {
                    Self::collect_aggregation_vars_body(branch, vars);
                }
            }
        }
    }

    fn collect_aggregation_vars_expr(expr: &Json, vars: &mut HashSet<String>) {
        let obj = expr.as_object();

        // Explicit aggregation node
        if let Some(agg) = obj.get("aggregation") {
            if let Some(inner) = agg.as_object().get("expression") {
                Self::collect_expr_vars(inner, vars);
            }
        }

        // Call to aggregation function (e.g., Sum, Count, Min, Max)
        if let Some(call) = obj.get("call") {
            let pred_name = call.as_object()["predicate_name"].as_str();
            if AGGREGATION_FNS.contains(&pred_name) {
                // Collect inner variables as aggregation vars
                Self::collect_record_vars(call.as_object().get("record"), vars);
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::json_obj;

    /// Positional-argument normalization (e.g. the `@Recursive` rewrite) can
    /// leave a variable's `var_name` as an integer index rather than a string.
    /// The collector must coerce it instead of panicking in `as_str`.
    #[test]
    fn test_collect_expr_vars_int_var_name() {
        let expr = json_obj!("variable" => json_obj!("var_name" => Json::Int(0)));
        let vars = VarCollector::expr_vars(&expr);
        assert!(vars.contains("0"), "int var_name should collect as \"0\": {vars:?}");
    }

    /// `head_vars` walks the same record path that panicked on the
    /// `35_recursive_annotated` fixture; an int-indexed head column must work.
    #[test]
    fn test_head_vars_int_var_name() {
        let rule = json_obj!(
            "head" => json_obj!(
                "record" => json_obj!("field_value" => Json::Array(vec![
                    json_obj!(
                        "field" => Json::Int(0),
                        "value" => json_obj!(
                            "expression" => json_obj!(
                                "variable" => json_obj!("var_name" => Json::Int(0))
                            )
                        )
                    ),
                ]))
            )
        );
        let vars = VarCollector::head_vars(&rule);
        assert!(vars.contains("0"), "int head column should collect as \"0\": {vars:?}");
    }

    /// A value-function's input args are reported; its `synalog_value` is not.
    #[test]
    fn test_function_input_vars() {
        use crate::parser::parse_file;
        let parsed = parse_file("Inc(x, y) = n :- n == x + y;", None, &[]).unwrap();
        let rule = &parsed.as_object()["rule"].as_array()[0];
        let inputs = VarCollector::function_input_vars(rule);
        assert!(inputs.contains("x") && inputs.contains("y"), "args: {inputs:?}");
        assert!(!inputs.contains("n"), "return value is not an input: {inputs:?}");
    }

    /// An ordinary predicate has no `synalog_value`, so no input vars (which
    /// keeps the head-var safety check unchanged for predicates).
    #[test]
    fn test_predicate_has_no_function_input_vars() {
        use crate::parser::parse_file;
        let parsed = parse_file("Foo(a:, b:) :- Bar(a:, b:);", None, &[]).unwrap();
        let rule = &parsed.as_object()["rule"].as_array()[0];
        assert!(VarCollector::function_input_vars(rule).is_empty());
    }
}

/// `json` with every combine expression replaced by a null literal.
fn without_combines(json: &Json) -> Json {
    match json {
        Json::Object(o) if o.contains_key("combine") => crate::json_obj! {
            "literal" => crate::json_obj! { "the_null" => Json::Str("null".to_string()) }
        },
        Json::Object(o) => {
            let mut out = o.clone();
            for (_, v) in out.iter_mut() {
                *v = without_combines(v);
            }
            Json::Object(out)
        }
        Json::Array(items) => Json::Array(items.iter().map(without_combines).collect()),
        other => other.clone(),
    }
}
