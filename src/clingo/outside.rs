// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! `Clingo(predicates, facts)` on an engine whose queries cannot call it:
//! each call is run before the query that reads it, and its models given back
//! as rules.
//!
//! The call `i` gets two predicates that list what it is given
//! ([`asked`], [`given`]), and becomes a call of [`MODELS`]`i()`, which splits
//! the models out of one text.

use std::collections::{BTreeMap, BTreeSet};

use super::WITHIN;
use crate::parser::{parse_file, Json};

/// Between the rows of the models, the parts of a row, and its values
/// (control characters, which a text to give Clingo may not hold).
pub const ROWS: char = '\u{1e}';
pub const PARTS: char = '\u{1f}';
pub const VALUES: char = '\u{1d}';

const MODELS: &str = "SynalogClingoModels";

/// The predicate of the names given to the call `i`.
pub fn asked(i: usize) -> String {
    format!("SynalogClingoAsked{i}")
}

/// The predicate of the facts given to the call `i`.
pub fn given(i: usize) -> String {
    format!("SynalogClingoGiven{i}")
}

/// Logica's functions on the models, for the engines without `Clingo`.
const LIBRARY: &str = r#"
ClingoFact(predicate, args) = {predicate:, args:};
ExtractClingoCall(a, b, c, d, e, f, g, h, predicate:, model_id:) = models :-
  models ~ [{model_id: Num, model: [{predicate: Str, args: [Str]}]}],
  model in models, model_id == model.model_id, entry in model.model, entry.predicate == predicate, args == entry.args,
  a == Element(args, 0), b == Element(args, 1), c == Element(args, 2), d == Element(args, 3),
  e == Element(args, 4), f == Element(args, 5), g == Element(args, 6), h == Element(args, 7);
RenderClingoModel(model, sep) = Coalesce(Join(
    List{fact.predicate ++ "(" ++ Coalesce(Join(fact.args, ", "), "") ++ ")" :- fact in model}, sep), "");
"#;

/// Takes the calls of `Clingo` out of `rules`. `models` holds those already
/// run, as the texts of `synalog.runners`; the calls `predicate` still waits
/// for are returned, each with the predicate whose rule makes it.
pub fn take_out(rules: &mut Vec<Json>, predicate: &str, models: &BTreeMap<usize, String>) -> Result<Vec<(usize, String)>, String> {
    let mut calls: Vec<Json> = Vec::new();
    for rule in rules.iter_mut() {
        let text = rule.as_object().get("full_text").map_or(String::new(), |t| t.as_str().to_string());
        replace(rule, &mut calls).map_err(|e| format!("{e}, in: {text}"))?;
    }
    if calls.is_empty() {
        return Ok(vec![]);
    }
    let mut callers = Vec::new();
    rules.extend(parsed(LIBRARY));
    for (i, call) in calls.iter().enumerate() {
        let arguments: Vec<&Json> = call.as_object()["record"].as_object()["field_value"].as_array().iter()
            .filter_map(|f| f.as_object()["value"].as_object().get("expression")).collect();
        let [predicates, facts, by] = arguments[..] else {
            return Err("Clingo takes the list of predicates and the list of facts: 'Clingo([\"P\", \"Q\"], [])'".into());
        };
        callers.push(crate::verifier::string_literal(by).expect("with_callers gives a text"));
        // An empty list has no type an engine could read it with.
        let facts_of = if is_empty_list(facts) { "1 == 2, f == ClingoFact(\"\", [\"\"])" } else { "f in synalog_facts" };
        let listed = parsed(&format!(
            "{}(name:) :- name in synalog_list;\n\
             {}(predicate: f.predicate, args: Join(f.args, \"{VALUES}\"), size: Size(f.args)) :- \
             {facts_of}, f ~ {{predicate: Str, args: [Str]}};",
            asked(i), given(i)
        ));
        rules.extend(listed.iter().map(|r| substituted(&substituted(r, "synalog_list", predicates), "synalog_facts", facts)));
        if let Some(text) = models.get(&i) {
            rules.extend(models_rules(i, text));
        }
    }
    let reads = read_by(rules);
    let model_calls = |from: &str| -> Vec<usize> {
        let read = reached(from, &reads);
        (0..calls.len()).filter(|i| read.contains(&format!("{MODELS}{i}"))).collect()
    };
    for (made, functor) in functors(rules) {
        if !model_calls(&functor).is_empty() {
            return Err(format!(
                "'{made}' applies a functor to '{functor}', which calls Clingo: only duckdb runs that; write the rules of '{made}' out"
            ));
        }
    }
    Ok(model_calls(predicate).into_iter().filter(|i| !models.contains_key(i)).map(|i| (i, callers[i].clone())).collect())
}

fn is_empty_list(json: &Json) -> bool {
    let list = json.as_object().get("literal").and_then(|l| l.as_object().get("the_list"));
    list.is_some_and(|l| l.as_object()["element"].as_array().is_empty())
}

fn parsed(source: &str) -> Vec<Json> {
    let parsed = parse_file(source, None, &[]).expect("synalog's own rules parse");
    parsed.as_object()["rule"].as_array().clone()
}

/// The rules of the models of the call `i`: a row of the text is a model, the
/// row's place, a predicate, its number of values and the values.
fn models_rules(i: usize, text: &str) -> Vec<Json> {
    let source = format!(
        r#"SynalogClingoRow{i}(row: Split(text, "{PARTS}")) :- text in Split("synalog_text", "{ROWS}"), text != "";
SynalogClingoFact{i}(model_id: ToInt64(ToFloat64(Element(row, 0))), place: ToInt64(ToFloat64(Element(row, 1))),
  predicate: Element(row, 2), args: if Element(row, 3) == "0" then null else Split(Element(row, 4), "{VALUES}")) :- SynalogClingoRow{i}(row:);
SynalogClingoWorld{i}(model_id:, model? Array= place -> {{predicate:, args:}}) distinct :- SynalogClingoFact{i}(model_id:, place:, predicate:, args:);
{MODELS}{i}() Array= model_id -> {{model_id:, model:}} :-
  SynalogClingoWorld{i}(model_id:, model:), model_id ~ Num, model ~ [{{predicate: Str, args: [Str]}}];"#
    );
    parsed(&source).iter().map(|r| with_text(r, text)).collect()
}

fn with_text(json: &Json, text: &str) -> Json {
    map(json, &|j| {
        let holder = matches!(j, Json::Object(o) if o.get("the_string").is_some_and(|s| s.is_string() && s.as_str() == "synalog_text"));
        holder.then(|| crate::json_obj!("the_string" => text))
    })
}

fn substituted(json: &Json, variable: &str, by: &Json) -> Json {
    map(json, &|j| {
        let Json::Object(o) = j else { return None };
        let v = o.get("variable").filter(|v| v.is_object())?;
        (v.as_object()["var_name"].as_var_name() == variable).then(|| by.clone())
    })
}

/// `json` with each node `change` gives another for replaced by it.
fn map(json: &Json, change: &dyn Fn(&Json) -> Option<Json>) -> Json {
    if let Some(other) = change(json) {
        return other;
    }
    match json {
        Json::Object(o) => Json::Object(o.iter().map(|(k, v)| (k.clone(), map(v, change))).collect()),
        Json::Array(items) => Json::Array(items.iter().map(|i| map(i, change)).collect()),
        other => other.clone(),
    }
}

/// Replaces the calls of `Clingo` in `json`, adding them to `calls`: the same
/// call written twice is one.
fn replace(json: &mut Json, calls: &mut Vec<Json>) -> Result<(), String> {
    match json {
        Json::Object(o) => {
            for (_, v) in o.iter_mut() {
                replace(v, calls)?;
            }
            let Some(call) = o.get("call").filter(|c| c.as_object()["predicate_name"].as_str() == WITHIN) else { return Ok(()) };
            let mut free = BTreeSet::new();
            free_variables(call, &mut free);
            if let Some(v) = free.first() {
                return Err(format!(
                    "Clingo is given '{v}', a value of the row: it would run once per row, which only duckdb can; \
                     give it a list computed on its own ('Facts() List= ClingoFact(...) :- ...;')"
                ));
            }
            let i = calls.iter().position(|c| c == call).unwrap_or_else(|| {
                calls.push(call.clone());
                calls.len() - 1
            });
            let models = crate::json_obj!(
                "predicate_name" => format!("{MODELS}{i}").as_str(),
                "record" => crate::json_obj!("field_value" => Json::Array(vec![]))
            );
            o.insert("call".into(), models);
            Ok(())
        }
        Json::Array(items) => items.iter_mut().try_for_each(|i| replace(i, calls)),
        _ => Ok(()),
    }
}

/// The variables of `json`, those of its `List{... :- ...}` left out: they are its own.
fn free_variables(json: &Json, out: &mut BTreeSet<String>) {
    match json {
        Json::Object(o) => {
            if let Some(v) = o.get("variable").filter(|v| v.is_object()) {
                out.insert(v.as_object()["var_name"].as_var_name());
            }
            o.iter().filter(|(k, _)| *k != "combine").for_each(|(_, v)| free_variables(v, out));
        }
        Json::Array(items) => items.iter().for_each(|i| free_variables(i, out)),
        _ => {}
    }
}

fn names(json: &Json, out: &mut BTreeSet<String>) {
    match json {
        Json::Object(o) => {
            if let Some(name) = o.get("predicate_name").filter(|n| n.is_string()) {
                out.insert(name.as_str().to_string());
            }
            o.values().for_each(|v| names(v, out));
        }
        Json::Array(items) => items.iter().for_each(|i| names(i, out)),
        _ => {}
    }
}

/// `(result, functor)` of each `result := functor(...)`.
fn functors(rules: &[Json]) -> Vec<(String, String)> {
    let refs = rules.iter().filter(|r| r.as_object()["head"].as_object()["predicate_name"].as_str() == "@Make");
    refs.filter_map(|r| crate::verifier::functor_names(r).map(|(result, functor, _)| (result, functor))).collect()
}

/// Every name each predicate's rules hold.
fn read_by(rules: &[Json]) -> BTreeMap<String, BTreeSet<String>> {
    let mut out: BTreeMap<String, BTreeSet<String>> = BTreeMap::new();
    for rule in rules {
        let head = rule.as_object()["head"].as_object();
        let made = if head["predicate_name"].as_str() == "@Make" { crate::verifier::functor_names(rule).map(|f| f.0) } else { None };
        let name = made.unwrap_or_else(|| head["predicate_name"].as_str().to_string());
        let found = out.entry(name).or_default();
        if let Some(record) = head.get("record") {
            names(record, found);
        }
        if let Some(body) = rule.as_object().get("body") {
            names(body, found);
        }
    }
    out
}

fn reached(from: &str, reads: &BTreeMap<String, BTreeSet<String>>) -> BTreeSet<String> {
    let mut out = BTreeSet::new();
    let mut next = vec![from.to_string()];
    while let Some(name) = next.pop() {
        for read in reads.get(&name).into_iter().flatten() {
            if out.insert(read.clone()) {
                next.push(read.clone());
            }
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn waiting(source: &str, predicate: &str, models: &[usize]) -> Result<Vec<usize>, String> {
        let program = super::super::with_callers(&parse_file(source, None, &[]).unwrap());
        let mut rules = program.as_object()["rule"].as_array().clone();
        let waiting = take_out(&mut rules, predicate, &models.iter().map(|i| (*i, String::new())).collect())?;
        Ok(waiting.into_iter().map(|(i, _)| i).collect())
    }

    const TWO: &str = r#"A(x: 1); M() = Clingo(["A"], []); F() List= ClingoFact("A", ["b"]) :- m in M();
N() = Clingo(["A"], F()); P(n:) :- m in N(), n == m.model_id; Q(n:) :- m in M(), n == m.model_id; R(x:) :- A(x:);"#;

    #[test]
    fn test_a_predicate_waits_for_the_calls_it_reads() {
        assert_eq!(waiting(TWO, "R", &[]).unwrap(), Vec::<usize>::new());
        assert_eq!(waiting(TWO, "Q", &[]).unwrap(), [0]);
        assert_eq!(waiting(TWO, "P", &[]).unwrap(), [1]);
        assert_eq!(waiting(TWO, &given(1), &[]).unwrap(), [0]);
        assert_eq!(waiting(TWO, "P", &[0, 1]).unwrap(), Vec::<usize>::new());
    }

    #[test]
    fn test_what_only_duckdb_runs_says_so() {
        let per_row = r#"G(id: "a"); P(id:) :- G(id:), m in Clingo(["G"], [ClingoFact("G", [id])]);"#;
        assert!(waiting(per_row, "P", &[]).unwrap_err().contains("once per row"));
        let functor = format!("{TWO} B(x: 2); Z := Q(A: B);");
        assert!(waiting(&functor, "R", &[]).unwrap_err().contains("write the rules of 'Z' out"));
    }
}
