// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Rules written in Clingo's language.
//!
//! Only names and numbers are written as they are; a text is always a quoted,
//! escaped literal, so neither the program nor the data can add a rule.

use std::collections::{BTreeSet, HashMap};

use super::outside::read_by;
use super::{Fact, Limits};
use crate::assertion::report::quote_value;
use crate::assertion::{schema, Schema};
use crate::compiler::type_inference::{Type, TypeInference, TypesGraphBuilder};
use crate::parser::{Json, PredicateNames};
use crate::verifier::{builtin_function_names, reserved_predicate_names, string_literal, Reach};

/// Before a predicate's name: Clingo's names start in lower case.
pub const PREFIX: &str = "p_";
/// Ends the name of the predicate the parser gathers the rules of a distinct one in.
const AUX_SUFFIX: &str = "_MultBodyAggAux";

type Rendered = Result<String, String>;

/// The program of `predicates`, given `facts`, added to what the rules give, as
/// the rule of `by` calls it. A rule Clingo cannot read is an error, unless
/// facts stand for its rows ([`stand_for`]).
pub fn render(rules: &[&Json], names: &PredicateNames, by: &str, predicates: &[String], facts: &[Fact]) -> Rendered {
    let schema = schema(rules);
    let head = |r: &Json| r.as_object()["head"].as_object()["predicate_name"].as_str().to_string();
    let asked: BTreeSet<&str> = predicates.iter().map(String::as_str).collect();
    if let Some(unknown) = predicates.iter().find(|p| !rules.iter().any(|r| head(r) == **p)) {
        return Err(format!("'{unknown}' has no rule: define it, or fix its name in the list given to Clingo"));
    }
    let types = types(rules, &asked)?;
    let given: BTreeSet<&str> = facts.iter().map(|f| f.predicate.as_str()).collect();
    if let Some(unasked) = given.iter().find(|p| !asked.contains(*p)) {
        return Err(format!("Facts are given for '{unasked}', which is not in the list given to Clingo: add it"));
    }
    let mut out = String::new();
    for f in facts {
        out += &fact(f, &schema, &types)?;
    }
    let reads = read_by(rules.iter().copied());
    let reach = Reach::of(&reads);
    let stand_for = stand_for(rules, names, by, &reach);
    for rule in rules {
        let name = head(rule);
        let written = name.strip_suffix(AUX_SUFFIX).unwrap_or(&name);
        if !asked.contains(written) {
            continue;
        }
        let r = Renderer { schema: &schema, asked: &asked };
        let text = rule.as_object().get("full_text").map_or("", |t| t.as_str());
        match r.rule(rule) {
            Ok(rendered) => out += &(rendered + "\n"),
            Err(e) => {
                let makers = stand_for.get(written);
                if makers.is_none() && !given.contains(written) {
                    return Err(format!("{e}, in: {text}"));
                }
                // The rows of a rule reading what Clingo is not given come from
                // outside, as the facts; those of any other are its own.
                let from_outside = read_by([*rule]).values().flatten().any(|name| {
                    !asked.contains(name.as_str()) && !builtin_function_names().contains(name) && !reserved_predicate_names().contains(name)
                });
                let read_back = makers.is_some_and(|m| m.iter().any(|maker| reach.under(maker).contains(written)));
                if !from_outside && !read_back {
                    return Err(format!(
                        "{e}; the facts given for '{written}' do not stand for this rule, as they are not read from \
                         '{written}': 'ClingoFact(\"{written}\", [...]) :- {written}(...)', in: {text}"
                    ));
                }
            }
        }
    }
    Ok(out)
}

/// The predicates whose rows the call of `by` is given as facts, with those
/// that make the facts (`Jobs() List= ClingoFact("Job", [name]) :- Job(name:);`).
/// Read from the rules: a table without a row gives no fact at all.
fn stand_for(rules: &[&Json], names: &PredicateNames, by: &str, reach: &Reach) -> HashMap<String, Vec<String>> {
    fn facts_of(json: &Json, out: &mut Vec<String>) {
        match json {
            Json::Object(o) => {
                if super::is_call(o, "ClingoFact") {
                    let first = o.get("record").and_then(|r| record_fields(r).first()).and_then(expression);
                    out.extend(first.and_then(string_literal));
                }
                o.values().for_each(|v| facts_of(v, out));
            }
            Json::Array(items) => items.iter().for_each(|i| facts_of(i, out)),
            _ => {}
        }
    }
    let under = reach.under(by);
    let mut out: HashMap<String, Vec<String>> = HashMap::new();
    for rule in rules {
        let maker = rule.as_object()["head"].as_object()["predicate_name"].as_str();
        if maker != by && !under.contains(maker) {
            continue;
        }
        let mut made = Vec::new();
        facts_of(rule, &mut made);
        made.iter().for_each(|p| out.entry(names.internal(p)).or_default().push(maker.to_string()));
    }
    out
}

type Types = HashMap<String, HashMap<String, Type>>;

/// The types the program's rules give the columns. Facts are texts: Clingo
/// orders a number and a text, so a comparison of values of no known type is
/// an error.
fn types(rules: &[&Json], asked: &BTreeSet<&str>) -> Result<Types, String> {
    let mut inference = TypeInference::new(TypesGraphBuilder::new().run_rules(rules.iter().copied()));
    inference.infer().map_err(|e| e.to_string())?;
    let is_asked = |p: &str| asked.contains(p.strip_suffix(AUX_SUFFIX).unwrap_or(p));
    if let Some((_, value, rule)) = inference.untyped_arguments(is_asked, &["<", "<=", ">", ">=", "Min", "Max"]).first() {
        return Err(format!(
            "Clingo is not told whether {} is a number or a text, which it orders differently: declare it, with '~ Int' or \
             '~ Str', in this rule or where the value is read, in: {rule}",
            value.describe()
        ));
    }
    Ok(inference.all_predicate_types())
}

/// A fact as Clingo reads it: a number where the rules say the column holds
/// numbers, and else a text.
fn fact(f: &Fact, schema: &Schema, types: &Types) -> Rendered {
    let name = &f.predicate;
    let columns = schema.get(name).ok_or_else(|| format!("'{name}' has no named columns: name them, '{name}(column:)'"))?;
    if f.args.len() != columns.len() {
        return Err(format!(
            "The fact ClingoFact(\"{name}\", [{}]) has {} values, and '{name}' has {} columns ({}): give one value for each, in \
             this order",
            f.args.iter().map(|a| quote_value(a)).collect::<Vec<_>>().join(", "), f.args.len(), columns.len(), columns.join(", ")
        ));
    }
    let is_number = |column: &String| types.get(name).and_then(|t| t.get(column)) == Some(&Type::Number);
    let args = columns.iter().zip(&f.args).map(|(column, value)| {
        if !is_number(column) {
            return Ok(quoted(value));
        }
        let number = value.parse::<f64>().ok().filter(|n| n.fract() == 0.0 && n.abs() <= f64::from(i32::MAX));
        number.map(|n| format!("({n:.0})")).ok_or_else(|| {
            format!(
                "The fact given for '{name}' has {} as its '{column}', which the rules use as a number, and Clingo counts in \
                 whole numbers up to {}: round it (ToInt64), or count in another unit",
                quote_value(value), i32::MAX
            )
        })
    });
    Ok(format!("{}({}).\n", predicate_name(name)?, args.collect::<Result<Vec<_>, String>>()?.join(",")))
}

/// The limits [`super::DIRECTIVE`] sets for `predicate`, if it does.
pub fn limits(rules: &[&Json], predicate: &str) -> Option<Limits> {
    let rule = rules.iter().find(|r| super::limited_predicate(r).as_deref() == Some(predicate))?;
    let number = |name: &str| {
        let setting = fields(&rule.as_object()["head"]).iter().find(|f| column(f) == Some(name)).and_then(expression)?;
        let number = setting.as_object().get("literal")?.as_object().get("the_number")?;
        number.as_object()["number"].as_str().parse::<f64>().ok()
    };
    let models = number("models_limit").filter(|n| n.fract() == 0.0 && (1.0..f64::from(u32::MAX)).contains(n))?;
    Some(Limits { models: Some(models as u32), seconds: number("time_limit").filter(|n| n.is_finite() && *n > 0.0) })
}

fn record_fields(record: &Json) -> &[Json] {
    record.as_object().get("field_value").map_or(&[], |f| f.as_array())
}

fn fields(node: &Json) -> &[Json] {
    node.as_object().get("record").map_or(&[], record_fields)
}

fn expression(field: &Json) -> Option<&Json> {
    field.as_object()["value"].as_object().get("expression")
}

fn column(field: &Json) -> Option<&str> {
    Some(&field.as_object()["field"]).filter(|f| f.is_string()).map(|f| f.as_str())
}

fn conjuncts(node: &Json) -> &[Json] {
    node.as_object().get("body").map_or(&[], |b| b.as_object()["conjunction"].as_object()["conjunct"].as_array())
}

fn is_name(s: &str) -> bool {
    !s.is_empty() && s.chars().all(|c| c.is_ascii_alphanumeric() || c == '_')
}

fn predicate_name(name: &str) -> Rendered {
    if !is_name(name) {
        return Err(format!("{} cannot be the name of a predicate: use letters, digits and '_'", quote_value(name)));
    }
    Ok(format!("{PREFIX}{name}"))
}

fn quoted(text: &str) -> String {
    crate::compiler::dialects::quoted(text, synalog_verified::quote::clingo)
}

/// What keeps a total from being that of no value, before it and after it. The
/// greatest of none is below every value to Clingo, and the least above: in
/// SQL it is null, for which no comparison holds.
fn of_some(total: &str) -> (&'static str, &'static str) {
    if total.starts_with("#max") {
        ("#inf < ", " > #inf")
    } else if total.starts_with("#min") {
        ("#sup > ", " < #sup")
    } else {
        ("", "")
    }
}

struct Renderer<'a> {
    schema: &'a Schema,
    asked: &'a BTreeSet<&'a str>,
}

impl Renderer<'_> {
    fn rule(&self, rule: &Json) -> Rendered {
        let o = rule.as_object();
        let head = &o["head"];
        if o.contains_key("shouldbe_denoted") {
            let combine = match fields(head) {
                [only] => expression(only).and_then(|e| e.as_object().get("combine")),
                _ => None,
            };
            let combine = combine.ok_or("A 'shouldbe' rule is a total to make least or greatest: write 'Best() = Min{ c :- Cost(c:) } shouldbe;'")?;
            return Ok(format!("{}.", self.aggregate(combine, true)?));
        }
        let head = if o.contains_key("cantbe_denoted") {
            String::new()
        } else if o.contains_key("couldbe_denoted") {
            format!("{{ {} }}", self.atom(head)?)
        } else {
            self.atom(head)?
        };
        let body = self.body(rule)?;
        Ok(if body.is_empty() { format!("{head}.") } else { format!("{head} :- {body}.") })
    }

    fn body(&self, node: &Json) -> Rendered {
        Ok(conjuncts(node).iter().map(|c| self.condition(c)).collect::<Result<Vec<_>, _>>()?.join(", "))
    }

    fn condition(&self, c: &Json) -> Rendered {
        let o = c.as_object();
        if let Some(u) = o.get("unification") {
            let u = u.as_object();
            return self.comparison("=", &u["left_hand_side"], &u["right_hand_side"]);
        }
        if let Some(i) = o.get("inclusion") {
            return self.inclusion(&i.as_object()["element"], &i.as_object()["list"]);
        }
        let p = o.get("predicate").ok_or("Clingo cannot read this condition: write it as predicates and comparisons")?;
        let name = p.as_object()["predicate_name"].as_str();
        match (name, fields(p)) {
            ("==" | "=" | "!=" | "<" | "<=" | ">" | ">=", [l, r]) => {
                let sides = expression(l).zip(expression(r)).ok_or("A comparison needs two values")?;
                self.comparison(if name == "==" { "=" } else { name }, sides.0, sides.1)
            }
            ("IsNull", [only]) => {
                let denied = expression(only).and_then(|e| e.as_object().get("combine")).map_or(&[][..], conjuncts);
                match denied {
                    [one] if one.as_object().contains_key("predicate") => Ok(format!("not {}", self.condition(one)?)),
                    _ => Err("Clingo can only deny one predicate: give the longer condition a rule of its own, and deny that".into()),
                }
            }
            _ => self.atom(p),
        }
    }

    fn comparison(&self, op: &str, left: &Json, right: &Json) -> Rendered {
        let (left, right) = (self.side(left)?, self.side(right)?);
        if left.starts_with('#') && right.starts_with('#') {
            return Err("Clingo compares a total with a value, not with a total: give one of the two a rule of its own".into());
        }
        Ok(format!("{}{left} {op} {right}{}", of_some(&left).0, of_some(&right).1))
    }

    /// A side of a comparison, the only place Clingo takes a total.
    fn side(&self, e: &Json) -> Rendered {
        match e.as_object().get("combine") {
            Some(combine) => self.aggregate(combine, false),
            None => self.term(e),
        }
    }

    fn inclusion(&self, element: &Json, list: &Json) -> Rendered {
        let element = self.term(element)?;
        let range = list.as_object().get("call").filter(|c| c.as_object()["predicate_name"].as_str() == "Range");
        if let Some(n) = range.and_then(|c| fields(c).first()).and_then(expression) {
            return Ok(format!("{element} = 0..(({}) - 1)", self.term(n)?));
        }
        let items = list.as_object().get("literal").and_then(|l| l.as_object().get("the_list"));
        let items = items.ok_or("Clingo reads 'in' of a list written out or of Range(n) only: give the values as facts of a predicate")?;
        let items = items.as_object()["element"].as_array().iter().map(|e| self.term(e)).collect::<Result<Vec<_>, _>>()?;
        Ok(if items.is_empty() { "#false".into() } else { format!("{element} = ({})", items.join(";")) })
    }

    /// A predicate's row, its columns in the order its first rule declares them.
    fn atom(&self, call: &Json) -> Rendered {
        let name = call.as_object()["predicate_name"].as_str();
        let written = name.strip_suffix(AUX_SUFFIX).unwrap_or(name);
        if !self.asked.contains(written) {
            return Err(if self.schema.contains_key(name) {
                format!("'{name}' is not in the list given to Clingo: add it, also when its rows are given as facts")
            } else {
                format!("Clingo cannot read '{name}': give it the rows, read in a rule outside, as facts (ClingoFact)")
            });
        }
        let columns = self.schema.get(name).ok_or_else(|| format!("'{name}' has no named columns: name them, '{name}(column:)'"))?;
        let mut values = vec!["_".to_string(); columns.len()];
        for f in fields(call) {
            let at = column(f).and_then(|c| columns.iter().position(|d| d == c));
            let at = at.ok_or_else(|| format!("Clingo needs the columns of '{name}' one by one: name each, '{name}(column:)'"))?;
            let value = expression(f).ok_or_else(|| {
                format!("Clingo has no aggregating column: write the total of '{name}' as a value, 'x == ISum{{ id -> v :- ... }}'")
            })?;
            values[at] = self.term(value)?;
        }
        Ok(format!("{}({})", predicate_name(name)?, values.join(",")))
    }

    fn term(&self, e: &Json) -> Rendered {
        let o = e.as_object();
        if let Some(v) = o.get("variable") {
            let name = v.as_object()["var_name"].as_var_name();
            return if is_name(&name) { Ok(format!("V{name}")) } else { Err(format!("Clingo cannot name the variable '{name}': use letters, digits and '_'")) };
        }
        if let Some(l) = o.get("literal") {
            let l = l.as_object();
            if let Some(s) = l.get("the_string") {
                return Ok(quoted(s.as_object()["the_string"].as_str()));
            }
            if let Some(n) = l.get("the_number") {
                let n = n.as_object()["number"].as_str();
                return n.parse::<i32>().map(|n| format!("({n})")).map_err(|_| {
                    format!("Clingo counts in whole numbers up to {}, not {n}: round it, or count in another unit", i32::MAX)
                });
            }
        }
        if let Some(c) = o.get("call") {
            let name = c.as_object()["predicate_name"].as_str();
            let args = fields(c).iter().filter_map(expression).map(|a| self.term(a)).collect::<Result<Vec<_>, _>>()?;
            return match (name, args.as_slice()) {
                ("-", [a]) => Ok(format!("(-{a})")),
                ("+" | "-" | "*" | "/", [a, b]) => Ok(format!("({a} {name} {b})")),
                ("%", [a, b]) => Ok(format!("({a} \\ {b})")),
                _ => Err(format!("Clingo has no '{name}': compute it in a rule outside and give the rows as facts (ClingoFact)")),
            };
        }
        Err("Clingo reads variables, texts, whole numbers and + - * / % of them, and a total only as a side of a comparison: \
             compute the rest in a rule outside and give the rows as facts (ClingoFact)".into())
    }

    /// `Count{ c :- body }`; `best` for the total of a `shouldbe` rule.
    fn aggregate(&self, combine: &Json, best: bool) -> Rendered {
        let value = fields(&combine.as_object()["head"]).first();
        let aggregation = value.and_then(|v| v.as_object()["value"].as_object().get("aggregation"));
        let call = aggregation.and_then(|a| a.as_object()["expression"].as_object().get("call")).ok_or("Clingo cannot read this total")?;
        let function = match (call.as_object()["predicate_name"].as_str(), best) {
            ("Min", true) => "#minimize",
            ("Max", true) => "#maximize",
            ("Count", false) => "#count",
            ("Sum" | "ISum" | "Agg+", false) => "#sum",
            ("Min", false) => "#min",
            ("Max", false) => "#max",
            (other, true) => return Err(format!("A 'shouldbe' rule is a 'Min' or a 'Max', not a '{other}'")),
            (other, false) => return Err(format!("Clingo has no '{other}': use Count, Sum, ISum, Min or Max")),
        };
        let mut tuple = Vec::new();
        self.arrows(fields(call).first().and_then(expression).ok_or("Clingo cannot read this total")?, &mut tuple)?;
        // `id -> v` adds v once per id: Clingo weighs a tuple by its first value.
        tuple.reverse();
        Ok(format!("{function} {{ {} : {} }}", tuple.join(","), self.body(combine)?))
    }

    fn arrows(&self, e: &Json, out: &mut Vec<String>) -> Result<(), String> {
        let arrow = e.as_object().get("call").filter(|c| c.as_object()["predicate_name"].as_str() == "->");
        match arrow {
            Some(c) => fields(c).iter().filter_map(expression).try_for_each(|a| self.arrows(a, out)),
            None => Ok(out.push(self.term(e)?)),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::parser::parse_file;

    fn rendered(source: &str, predicates: &[&str], facts: &[Fact]) -> Rendered {
        let parsed = parse_file(source, None, &[]).unwrap();
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        render(&rules, &PredicateNames::of(&parsed), "M", &predicates.iter().map(|p| p.to_string()).collect::<Vec<_>>(), facts)
    }

    #[test]
    fn test_choice_constraint_and_objective() {
        let source = r#"Item(id: 1, w: 3);
Pick(id:) couldbe :- Item(id:);
Bad() cantbe :- Item(id:), ~Pick(id:), Count{ i :- Pick(id: i) } < 1;
Load(w:) :- w == ISum{ i -> w :- Pick(id: i), Item(w:, id: i) };
Best() = Max{ w :- Load(w:) } shouldbe;"#;
        let expected = "p_Item((1),(3)).\n\
            { p_Pick(Vid) } :- p_Item(Vid,_).\n \
            :- p_Item(Vid,_), not p_Pick(Vid), #count { Vi : p_Pick(Vi) } < (1).\n\
            p_Load(Vw) :- Vw = #sum { Vw,Vi : p_Pick(Vi), p_Item(Vi,Vw) }.\n\
            #maximize { Vw : p_Load(Vw) }.\n";
        assert_eq!(rendered(source, &["Item", "Pick", "Bad", "Load", "Best"], &[]).unwrap(), expected);
    }

    #[test]
    fn test_data_cannot_add_a_rule() {
        let fact = |p: &str, a: &str| Fact { predicate: p.into(), args: vec![a.into()] };
        let evil = "a\"). #script (python) x \\\n";
        assert_eq!(
            rendered("E(x: \"1\");", &["E"], &[fact("E", evil)]).unwrap(),
            "p_E(\"a\\\"). #script (python) x \\\\\\n\").\np_E(\"1\").\n"
        );
        assert!(rendered("E(x: 1);", &["e(1). q"], &[fact("e(1). q", "a")]).unwrap_err().contains("has no rule"));
    }

    #[test]
    fn test_what_clingo_cannot_read_says_what_to_do() {
        for (source, said) in [
            ("P(x:) :- Q(x:); Q(x: 1);", "'Q' is not in the list given to Clingo: add it"),
            ("P(x:) :- orders(x:);", "read in a rule outside, as facts"),
            ("P(x: 1.5);", "whole numbers up to 2147483647, not 1.5"),
            ("P(x: 3000000000);", "not 3000000000"),
            ("P(x: Upper(\"a\"));", "Clingo has no 'Upper'"),
            ("P(x? += 1) distinct;", "no aggregating column"),
        ] {
            let error = rendered(source, &["P"], &[]).unwrap_err();
            assert!(error.contains(said), "{source}: {error}");
        }
        assert!(rendered("P(x: 1);", &["Z"], &[]).unwrap_err().contains("'Z' has no rule"));
    }

    fn given(source: &str, predicates: &[&str], args: &[&str]) -> Rendered {
        let fact = Fact { predicate: "I".into(), args: args.iter().map(|a| a.to_string()).collect() };
        rendered(source, predicates, &[fact])
    }

    #[test]
    fn test_a_fact_has_the_types_of_the_rules() {
        let table = "I(n:, w:) :- items(n:, w:);";
        for uses in [
            "P(n:) :- I(n:, w:), w > 5;",
            "P(n:) :- I(n:, w:), w * 2 > 10;",
            "P(t:) :- t == ISum{ n -> w :- I(n:, w:) };",
            "P(n:) :- I(n:, w:), J(w:);\nJ(w: 3);",
        ] {
            let source = format!("{table}\n{uses}");
            let predicates: &[&str] = if uses.contains("J(") { &["I", "P", "J"] } else { &["I", "P"] };
            let facts = |w: &str| given(&source, predicates, &["tent", w]);
            assert!(facts("3.0").unwrap().contains("p_I(\"tent\",(3)).\n"), "{uses}");
            for bad in ["heavy", "1.5", "3000000000", "nan", "inf", ""] {
                assert!(facts(bad).unwrap_err().contains("which the rules use as a number"), "{uses} {bad}");
            }
        }
        // Text stays text, and so does a value only passed on or matched.
        assert!(given("I(x:) :- items(x:); P(x:) :- I(x:), x < \"b\";", &["I", "P"], &["3"]).unwrap().contains("p_I(\"3\")"));
        assert!(given("I(x:) :- items(x:); P(x:) :- I(x:);", &["I", "P"], &["3"]).unwrap().contains("p_I(\"3\")"));
    }

    #[test]
    fn test_values_of_no_known_type_are_not_ordered() {
        for uses in ["I(x: y), x < y", "x == Max{ y :- I(x: y) }", "x == Min{ y :- I(x: y) }"] {
            let source = |declared: &str| format!("I(x:) :- items(x:); P(x:) :- I(x:), {uses}{declared};");
            let error = given(&source(""), &["I", "P"], &["3"]).unwrap_err();
            assert!(error.contains("declare it, with '~ Int' or '~ Str'"), "{error}");
            assert!(given(&source(", x ~ Int"), &["I", "P"], &["3"]).unwrap().contains("p_I((3))"));
            assert!(given(&source(", x ~ Str"), &["I", "P"], &["3"]).unwrap().contains("p_I(\"3\")"));
        }
    }

    #[test]
    fn test_a_fact_has_a_value_for_each_column() {
        for args in [&["tent"][..], &["tent", "3", "4"], &[]] {
            let error = given("I(n:, w:) :- items(n:, w:);", &["I"], args).unwrap_err();
            assert!(error.contains("has 2 columns (n, w)"), "{error}");
        }
    }

    #[test]
    fn test_the_greatest_of_no_value_is_compared_with_nothing() {
        let source = "Q(x: 1); P() :- Max{ x :- Q(x:) } < 5; R(m:) :- m == Min{ x :- Q(x:) };";
        let program = rendered(source, &["Q", "P", "R"], &[]).unwrap();
        assert!(program.contains("#inf < #max { Vx : p_Q(Vx) } < (5)."), "{program}");
        assert!(program.contains("Vm = #min { Vx : p_Q(Vx) } < #sup."), "{program}");
        let two = "Q(x: 1); P() :- Max{ x :- Q(x:) } < Count{ x :- Q(x:) };";
        assert!(rendered(two, &["Q", "P"], &[]).unwrap_err().contains("give one of the two a rule of its own"));
    }

    #[test]
    fn test_facts_stand_for_a_table_even_without_a_row() {
        let read = "I(x:) :- items(x:);";
        assert!(rendered(read, &["I"], &[]).unwrap_err().contains("as facts"));
        let made = |fact: &str| format!("{read} M() = Clingo([\"I\"], F()); F() List= {fact} :- I(x:);");
        assert_eq!(rendered(&made("ClingoFact(\"I\", [x])"), &["I"], &[]).unwrap(), "");
        // Facts another call is given, or of another predicate, say nothing of it.
        assert!(rendered(&made("ClingoFact(\"J\", [x])"), &["I"], &[]).unwrap_err().contains("as facts"));
        let elsewhere = made("ClingoFact(\"I\", [x])").replace("M()", "N()");
        assert!(rendered(&elsewhere, &["I"], &[]).unwrap_err().contains("as facts"));
    }

    #[test]
    fn test_facts_do_not_hide_a_rule() {
        let source = |fact: &str| format!("I(x: Upper(\"a\")); M() = Clingo([\"I\"], F()); F() List= ClingoFact(\"I\", [x]) :- {fact};");
        let error = given(&source("items(x:)"), &["I"], &["b"]).unwrap_err();
        assert!(error.contains("Clingo has no 'Upper'") && error.contains("not read from 'I'"), "{error}");
        assert_eq!(given(&source("I(x:)"), &["I"], &["A"]).unwrap(), "p_I(\"A\").\n");
    }
}
