// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Keys a rule keeps.
//!
//! A key (`@Key`) is columns no two rows of a predicate share the values of.
//! A rule that reads one keyed predicate, and whose other conjuncts only
//! filter or compute, gives at most one row per row it reads: if its head
//! keeps every column of a key unchanged, its rows keep that key too. Then a
//! `distinct` rule has no duplicates to remove, and its `GROUP BY`, which
//! must read every row before the first can be given, can go
//! (`synalog_verified::keys`).

use crate::compiler::rule_translate::is_constraint_predicate;
use crate::parser::Json;

/// The keys of the rule's head that a key of the one predicate its body reads
/// gives, in the head's column names. None when the rule aggregates, reads
/// several predicates or unnests a list (a row read may then give several).
pub fn kept_keys(rule: &Json, keys_of: &mut dyn FnMut(&str) -> Vec<Vec<String>>) -> Vec<Vec<String>> {
    let ro = rule.as_object();
    let head = ro["head"].as_object();
    let mut head_columns: Vec<(String, String)> = Vec::new(); // (column, variable)
    for fv in field_values(head.get("record")) {
        let fo = fv.as_object();
        let value = fo["value"].as_object();
        if value.contains_key("aggregation") {
            return Vec::new();
        }
        if let Some(var) = value.get("expression").and_then(variable_name) {
            head_columns.push((field_name(&fo["field"]), var));
        }
    }
    let Some(conjuncts) = ro
        .get("body")
        .and_then(|b| b.as_object().get("conjunction"))
        .map(|c| c.as_object()["conjunct"].as_array())
    else {
        return Vec::new();
    };
    let mut read = None;
    for conjunct in conjuncts {
        let co = conjunct.as_object();
        if co.contains_key("unification") {
            continue; // a condition, or a value computed from the row
        }
        let Some(predicate) = co.get("predicate") else {
            return Vec::new(); // an inclusion unnests a list: a row per element
        };
        let name = predicate.as_object()["predicate_name"].as_str();
        if is_constraint_predicate(name) || name == "=" {
            continue; // a condition, or an assignment
        }
        if read.replace(predicate).is_some() {
            return Vec::new(); // a join: a row read may meet several
        }
    }
    let Some(read) = read else {
        return Vec::new();
    };
    let ro = read.as_object();
    // The variable each column of the predicate read is bound to.
    let mut bound: Vec<(String, String)> = Vec::new();
    for fv in field_values(ro.get("record")) {
        let fo = fv.as_object();
        if fo.contains_key("except") {
            continue; // the rest of the row, columns unnamed
        }
        let var = fo["value"].as_object().get("expression").and_then(variable_name);
        if let Some(var) = var {
            bound.push((field_name(&fo["field"]), var));
        }
    }
    let lookup = |pairs: &[(String, String)], wanted: &str, by_first: bool| -> Option<String> {
        pairs.iter().find_map(|(c, v)| {
            let (key, value) = if by_first { (c, v) } else { (v, c) };
            (key == wanted).then(|| value.clone())
        })
    };
    keys_of(ro["predicate_name"].as_str())
        .into_iter()
        .filter_map(|key| {
            key.iter()
                .map(|column| lookup(&bound, column, true).and_then(|var| lookup(&head_columns, &var, false)))
                .collect::<Option<Vec<String>>>()
        })
        .collect()
}

fn field_values(record: Option<&Json>) -> &[Json] {
    record
        .and_then(|r| r.as_object().get("field_value"))
        .map(|fvs| fvs.as_array().as_slice())
        .unwrap_or_default()
}

fn field_name(field: &Json) -> String {
    if field.is_int() { format!("col{}", field.as_int()) } else { field.as_str().to_string() }
}

fn variable_name(expression: &Json) -> Option<String> {
    if !expression.is_object() {
        return None;
    }
    let var = expression.as_object().get("variable")?;
    // A generated variable's name is a number (`Json::as_var_name`)
    Some(var.as_object().get("var_name")?.as_var_name())
}

#[cfg(test)]
#[path = "keys_test.rs"]
mod keys_test;
