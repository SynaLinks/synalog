// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! One step of a recursion, as rules that are not recursive.
//!
//! A recursion starts from no row, and each step applies its rules once to
//! the rows of the step before (`compiler::functors`). So what no step breaks
//! holds at any depth, and where the recursion stops by itself:
//!
//! - *first*: it holds of the rules applied to no row;
//! - *then*: it holds of the rules applied to any rows of which it holds.
//!
//! [`OneStep`] is the program in which to prove both. A recursive predicate
//! `P` keeps its rules, which read the rows of the step before in a table of
//! unknown rows, `before_P`. A predicate that reads `P` is there twice, as `Q`
//! and `before_Q`: what is computed of a step is computed again of the next.
//!
//! The other recursions are complete when one starts, or do not matter to it:
//! their rows are unknown, the same at every step.

use std::collections::{BTreeMap, BTreeSet};

use super::digits::SCALE;
use crate::compiler::functors::{extract_predicate_names, walk_replace_predicate};
use crate::parser::Json;
use crate::verifier::{functor_names, of_bodies, Recursions};

pub struct OneStep {
    pub parsed: Json,
    /// The tables of the rows of the step before, and their predicates.
    pub tables: BTreeMap<String, String>,
    /// Of each predicate that depends on a recursion, its name a step before.
    before: BTreeMap<String, String>,
    /// What those names start with, and nothing else in the program.
    prefix: String,
    /// The times at most that the rules of a recursive predicate are applied,
    /// one to the rows of another.
    pub times: usize,
}

/// The depth of a recursion whose `@Recursive` gives none.
const DEPTH: usize = 8;

/// The depth that a `@Recursive` gives.
fn depth(directive: &Json) -> Option<usize> {
    let given = directive.as_object()["head"].as_object()["record"].as_object()["field_value"].as_array();
    let depth = given.get(1)?.as_object()["value"].as_object().get("expression")?.as_object().get("literal")?;
    depth.as_object().get("the_number")?.as_object()["number"].as_str().parse().ok()
}

impl OneStep {
    /// The steps of `recursion`, one of `recursions`.
    pub fn of(parsed: &Json, recursions: &Recursions, recursion: &BTreeSet<String>) -> Result<Self, String> {
        let written = parsed.to_string();
        let mut prefix = "before_".to_string();
        while written.contains(&prefix) {
            prefix.push('_');
        }
        let recursive: BTreeSet<&String> = recursions.each.iter().flatten().collect();
        let named = |name: &String| (name.clone(), format!("{prefix}{name}"));
        let heads = parsed.as_object()["rule"].as_array().iter()
            .map(|rule| rule.as_object()["head"].as_object()["predicate_name"].as_str().to_string());
        let bodies: BTreeSet<String> =
            heads.filter(|head| of_bodies(head) != head && recursions.readers.contains(of_bodies(head))).collect();
        let before: BTreeMap<String, String> =
            recursive.iter().copied().chain(&recursions.readers).chain(&bodies).map(named).collect();
        let others: BTreeMap<String, String> =
            recursive.iter().copied().filter(|name| !recursion.contains(*name)).map(named).collect();
        let renamed = |rule: &Json, names: &BTreeMap<String, String>| {
            let mut rule = rule.clone();
            for (from, to) in names {
                walk_replace_predicate(&mut rule, from, to);
            }
            rule
        };

        let mut rules = Vec::new();
        let mut deepest = DEPTH;
        for rule in parsed.as_object()["rule"].as_array() {
            let head = rule.as_object()["head"].as_object()["predicate_name"].as_str().to_string();
            if head == "@Make" {
                if let Some((result, ..)) = functor_names(rule).filter(|(result, ..)| before.contains_key(result)) {
                    return Err(format!(
                        "'{result}' is made by a functor and depends on a recursion, which a proof does not follow: \
                         write its rules out, or state the property of the rules it reads"
                    ));
                }
            }
            let about = || extract_predicate_names(&rule.as_object()["head"].as_object()["record"]);
            if head == "@Recursive" && about().iter().any(|name| recursive.contains(name)) {
                deepest = deepest.max(depth(rule).unwrap_or(DEPTH));
                continue;
            }
            if recursive.contains(&of_bodies(&head).to_string()) {
                let mut step = renamed(rule, &before);
                step.as_object_mut().get_mut("head").unwrap().as_object_mut().insert("predicate_name".into(), Json::Str(head));
                rules.push(step);
                continue;
            }
            if recursions.readers.contains(of_bodies(&head)) || head == "@Limit" && about().iter().any(|name| recursions.readers.contains(name)) {
                rules.push(renamed(rule, &before));
            }
            // A directive is about the predicate, not what its rules read.
            rules.push(if head.starts_with('@') { rule.clone() } else { renamed(rule, &others) });
        }
        let mut program = parsed.as_object().clone();
        program.insert("rule".into(), Json::Array(rules.into_iter().collect()));
        let tables = recursive.iter().map(|name| (before[*name].clone(), name.to_string())).collect();
        // Each recursive predicate may read the next, and a recursion another.
        // Enough for one that adds digits after the point at each step to pass
        // those there are: a table of steps has as many as the first give it,
        // and would round the others.
        let times = recursive.len() * (deepest.max(SCALE as usize + 1) + 1);
        Ok(OneStep { parsed: Json::Object(program), tables, before, prefix, times })
    }

    /// `predicate` as it is a step before, or as it always is.
    pub fn before<'a>(&'a self, predicate: &'a str) -> &'a str {
        self.before.get(predicate).map_or(predicate, String::as_str)
    }

    /// The predicate that `name` is one step or another of.
    pub fn written<'a>(&self, name: &'a str) -> &'a str {
        name.strip_prefix(&self.prefix).unwrap_or(name)
    }

    /// `detail` with the names as the program has them.
    pub fn as_written(&self, detail: &str) -> String {
        detail.replace(&self.prefix, "")
    }
}
