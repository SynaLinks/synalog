// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! `Clingo(predicates, facts)`: the models of the program's rules for some
//! predicates, `couldbe`, `cantbe` and `shouldbe` ones among them, as in
//! Logica. The rules are written in Clingo's language ([`render`]) and solved
//! by Clingo, built into the extension ([`solve`]).

pub mod outside;
pub mod render;
#[cfg(feature = "solver")]
pub mod solve;

pub use render::limits;

use crate::parser::Json;

/// The directive that bounds the models a predicate's rules search for:
/// required, as `@Recursive` is, since a search may be as endless.
pub const DIRECTIVE: &str = "@ConstrainedSearch";

/// The function `Clingo` becomes when compiling: given the predicate whose
/// rule calls it too, for its limits to follow the call.
const WITHIN: &str = "SynalogClingoWithin";

/// What to write for the calls of `predicate`.
pub fn limits_fix(predicate: &str) -> String {
    format!("write '{DIRECTIVE}({predicate}, models_limit: 100);'")
}

/// The predicate a rule is of, as written: one of several aggregating rules
/// is of an auxiliary predicate.
pub fn written_predicate(rule: &Json) -> &str {
    let name = rule.as_object()["head"].as_object()["predicate_name"].as_str();
    name.strip_suffix("_MultBodyAggAux").unwrap_or(name)
}

/// The predicate a rule of [`DIRECTIVE`] is about.
pub fn limited_predicate(rule: &Json) -> Option<String> {
    let head = rule.as_object()["head"].as_object();
    if head["predicate_name"].as_str() != DIRECTIVE {
        return None;
    }
    let first = head["record"].as_object()["field_value"].as_array().first()?;
    crate::verifier::predicate_name(first.as_object()["value"].as_object().get("expression")?)
}

fn is_call(json: &crate::parser::JsonObject, name: &str) -> bool {
    json.get("predicate_name").is_some_and(|n| n.is_string() && n.as_str() == name)
}

/// Whether a rule calls `Clingo`.
pub fn calls_clingo(json: &Json) -> bool {
    match json {
        Json::Object(o) => is_call(o, "Clingo") || o.values().any(calls_clingo),
        Json::Array(items) => items.iter().any(calls_clingo),
        _ => false,
    }
}

/// `parsed`, each call of `Clingo` given the predicate whose rule makes it.
pub fn with_callers(parsed: &Json) -> Json {
    let mut parsed = parsed.clone();
    for rule in parsed.as_object_mut().get_mut("rule").expect("a program has rules").as_array_mut() {
        let by = written_predicate(rule).to_string();
        give_caller(rule, &by);
    }
    parsed
}

fn give_caller(json: &mut Json, by: &str) {
    match json {
        Json::Object(o) => {
            if is_call(o, "Clingo") {
                o.insert("predicate_name".into(), Json::Str(WITHIN.into()));
                if let Some(given) = o.get_mut("record").and_then(|r| r.as_object_mut().get_mut("field_value")) {
                    let given = given.as_array_mut();
                    let text = crate::json_obj!("the_string" => crate::json_obj!("the_string" => by));
                    given.push(crate::json_obj!(
                        "field" => Json::Int(given.len() as i64),
                        "value" => crate::json_obj!("expression" => crate::json_obj!("literal" => text))
                    ));
                }
            }
            o.iter_mut().for_each(|(_, v)| give_caller(v, by));
        }
        Json::Array(items) => items.iter_mut().for_each(|i| give_caller(i, by)),
        _ => {}
    }
}

/// A row of a predicate, its values as text.
#[derive(Debug, Clone, PartialEq)]
#[cfg_attr(feature = "python", derive(pyo3::IntoPyObject))]
pub struct Fact {
    pub predicate: String,
    pub args: Vec<String>,
}

#[cfg(feature = "python")]
impl<'py> pyo3::FromPyObject<'_, 'py> for Fact {
    type Error = pyo3::PyErr;

    fn extract(fact: pyo3::Borrowed<'_, 'py, pyo3::PyAny>) -> pyo3::PyResult<Self> {
        use pyo3::types::PyAnyMethods;
        let predicate: Option<String> = fact.get_item("predicate")?.extract()?;
        let args: Option<Vec<Option<String>>> = fact.get_item("args")?.extract()?;
        let without_null = predicate.zip(args.and_then(|args| args.into_iter().collect::<Option<_>>()));
        without_null.map(|(predicate, args)| Fact { predicate, args }).ok_or_else(|| {
            pyo3::exceptions::PyValueError::new_err(
                "A fact given to Clingo holds a null: leave the row out, or give it a value (Coalesce)",
            )
        })
    }
}

/// The limits of a search: past them it fails.
#[derive(Debug, Clone, Default, PartialEq)]
pub struct Limits {
    pub models: Option<u32>,
    pub seconds: Option<f64>,
}
