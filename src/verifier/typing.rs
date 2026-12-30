// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Declared types (`amount ~ Int`): of a variable the rule has, once, and
//! those of a database's columns where the table is declared.

use std::collections::{BTreeSet, HashMap};

use crate::errors::VerifyError;
use crate::parser::{DeclaredType, Json};

use super::undefined::{declared_table, table_names, rule_text};

#[derive(Debug, Clone)]
pub struct TypingError {
    pub message: String,
    pub rule: String,
}

impl std::fmt::Display for TypingError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}", VerifyError::from(self.clone()))
    }
}

impl From<TypingError> for VerifyError {
    fn from(e: TypingError) -> Self {
        VerifyError::InvalidTyping { message: e.message, rule: e.rule }
    }
}

/// The variables of `json`, those of its typings apart.
fn variables(json: &Json, out: &mut BTreeSet<String>) {
    match json {
        Json::Object(o) => {
            out.extend(variable(json));
            o.iter().filter(|(key, _)| *key != "typing").for_each(|(_, v)| variables(v, out));
        }
        Json::Array(items) => items.iter().for_each(|v| variables(v, out)),
        _ => {}
    }
}

fn variable(expression: &Json) -> Option<String> {
    Some(expression.as_object().get("variable")?.as_object().get("var_name")?.as_var_name())
}

/// The typings of a rule's subqueries.
fn nested<'a>(json: &'a Json, out: &mut Vec<&'a Json>) {
    match json {
        Json::Object(o) => {
            for (key, v) in o.iter() {
                if key == "typing" {
                    out.extend(v.as_array());
                } else {
                    nested(v, out);
                }
            }
        }
        Json::Array(items) => items.iter().for_each(|v| nested(v, out)),
        _ => {}
    }
}

/// A type declared of a table's column.
pub struct ColumnType {
    /// The predicate that declares the table.
    pub predicate: String,
    pub table: String,
    /// The column's name in the table.
    pub column: String,
    pub of: DeclaredType,
}

/// The types a program declares of its tables' columns.
pub fn column_types(rules: &[&Json]) -> Vec<ColumnType> {
    let is_table = table_names(rules);
    let mut found = Vec::new();
    for rule in rules {
        let object = rule.as_object();
        let (Some(typings), Some(table)) = (object.get("typing"), declared_table(rule, &is_table)) else { continue };
        let read = &object["body"].as_object()["conjunction"].as_object()["conjunct"].as_array()[0].as_object()["predicate"];
        let fields = read.as_object()["record"].as_object()["field_value"].as_array();
        for typing in typings.as_array() {
            let typed = variable(&typing.as_object()["expression"]);
            for field in fields {
                let value = field.as_object()["value"].as_object().get("expression").and_then(variable);
                if typed.is_some() && value == typed {
                    found.push(ColumnType {
                        predicate: object["head"].as_object()["predicate_name"].as_str().to_string(),
                        table: table.clone(),
                        column: field.as_object()["field"].as_var_name(),
                        of: DeclaredType::of(typing),
                    });
                }
            }
        }
    }
    found
}

pub fn check_typing(rules: &[&Json]) -> Vec<TypingError> {
    let is_table = table_names(rules);
    let mut errors: Vec<TypingError> = Vec::new();
    for rule in rules {
        let object = rule.as_object();
        let mut typings: Vec<(&Json, bool)> = Vec::new();
        if let Some(own) = object.get("typing") {
            typings.extend(own.as_array().iter().map(|t| (t, true)));
        }
        let mut inner = Vec::new();
        for part in ["head", "body"].into_iter().filter_map(|key| object.get(key)) {
            nested(part, &mut inner);
        }
        typings.extend(inner.into_iter().map(|t| (t, false)));
        if typings.is_empty() {
            continue;
        }
        let mut bound = BTreeSet::new();
        variables(rule, &mut bound);
        let mut columns = BTreeSet::new();
        if declared_table(rule, &is_table).is_some() {
            variables(&object["body"], &mut columns);
        }
        let mut declared: HashMap<String, DeclaredType> = HashMap::new();
        for (typing, own) in typings {
            let of = DeclaredType::of(typing);
            let expression = &typing.as_object()["expression"];
            let name = variable(expression);
            let mut messages = Vec::new();
            let mut used = BTreeSet::new();
            variables(expression, &mut used);
            for unknown in used.difference(&bound) {
                messages.push(format!(
                    "'{unknown} ~ {of}' gives a type to a variable the rule does not have: \
                     read '{unknown}' from a predicate, or fix its name"
                ));
            }
            if of.only_of_a_column() && messages.is_empty() && !(own && name.as_ref().is_some_and(|n| columns.contains(n))) {
                messages.push(format!(
                    "'{of}' is a type of a table's column: write it in the rule that declares the table \
                     (`Orders(id:) :- orders(id:), id ~ {of};`), whose readers then have it; \
                     here, declare Num, Str or Bool, or nothing"
                ));
            }
            if let (Some(name), true) = (name, own) {
                match declared.get(&name) {
                    Some(other) if *other != of => {
                        messages.push(format!("'{name}' is declared '{other}' and '{of}': keep one of them"))
                    }
                    _ => {
                        declared.insert(name, of);
                    }
                }
            }
            for message in messages {
                // A disjunction makes several rules of one.
                if !errors.iter().any(|e| e.message == message && e.rule == rule_text(rule)) {
                    errors.push(TypingError { message, rule: rule_text(rule) });
                }
            }
        }
    }
    errors
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::parser::parse_file;

    fn errors(code: &str) -> Vec<String> {
        let parsed = parse_file(code, None, &[]).unwrap();
        check_typing(&parsed.as_object()["rule"].as_array().iter().collect::<Vec<_>>())
            .into_iter()
            .map(|e| e.message)
            .collect()
    }

    #[test]
    fn a_table_declares_the_types_of_its_columns() {
        assert!(errors("T(a:, b: x, c:) :- t(a:, b: x, c:), a ~ Required(Int), x ~ Decimal(12, 2), c ~ [Time];").is_empty());
        assert!(errors("P(l:) :- l ~ [{a: Num}], l == [];").is_empty());
        assert!(errors("P(x:) :- T(x:), ~(U(y: x), x ~ Num);\nT(x: 1);\nU(y: 1);").is_empty());
    }

    #[test]
    fn a_type_is_of_one_known_variable() {
        for (code, expected) in [
            ("P(x:) :- T(x:), x ~ Int;\nT(x: 1);", "'Int' is a type of a table's column"),
            ("P(x:) :- T(x:), x ~ [{a: Float}];\nT(x: 1);", "'[{a: Float}]' is a type of a table's column"),
            ("T(x:) :- t(x:), y ~ Num;", "the rule does not have"),
            ("T(x:) :- t(x:), x ~ Int, x ~ Str;", "'x' is declared 'Int' and 'Str'"),
        ] {
            let found = errors(code);
            assert!(found.len() == 1 && found[0].contains(expected), "{code}: {found:?}");
        }
    }
}
