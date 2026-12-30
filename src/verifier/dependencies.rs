// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! What each predicate of a program depends on.
//!
//! A host that keeps its own dependency graph (one node per predicate, an
//! edge per dependency) reads it from here rather than walking the AST:
//! the edges are then exactly what synalog reads. A predicate depends on
//!   * the predicates and tables its bodies read (`undefined::collect_body_refs`,
//!     a `combine` in its head included);
//!   * the predicates its `@Assert` statements name;
//!   * for a functor's result (`P := F(A: B)`), the functor and its arguments.
//!
//! The bodies synalog splits a multi-body aggregate into
//! (`<Name>_MultBodyAggAux`) are their predicate's. Built-in predicates and
//! functions are left out, and so is the predicate itself.

use std::collections::{BTreeMap, BTreeSet};

use crate::parser::Json;

use super::reserved::reserved_predicate_names;
use super::undefined::{builtin_function_names, collect_body_refs, collect_expr_refs};

const AUX_SUFFIX: &str = "_MultBodyAggAux";

/// Every predicate the program defines, and what it depends on. `rules`
/// must include the annotation rules.
pub fn dependencies(rules: &[&Json]) -> BTreeMap<String, BTreeSet<String>> {
    let mut found = reads(rules);
    let (assertions, _) = super::assertions::check_assertions(rules);
    for assertion in assertions {
        if let Some(refs) = found.get_mut(&assertion.predicate) {
            refs.extend(assertion.predicates);
        }
    }
    let reserved = reserved_predicate_names();
    let builtins = builtin_function_names();
    for (name, refs) in found.iter_mut() {
        refs.retain(|r| r != name && !r.ends_with(AUX_SUFFIX) && !reserved.contains(r) && !builtins.contains(r));
    }
    found
}

/// What `name` depends on, through any number of rules.
#[cfg(feature = "prover")]
fn under<'a>(reads: &'a BTreeMap<String, BTreeSet<String>>, name: &'a str) -> BTreeSet<&'a str> {
    let mut seen = BTreeSet::new();
    let mut next = vec![name];
    while let Some(name) = next.pop() {
        for read in reads.get(name).into_iter().flatten() {
            if seen.insert(read.as_str()) {
                next.push(read);
            }
        }
    }
    seen
}

/// The assertions a proof of `name` of `predicate` may take as axioms: those
/// about some of the predicates it is about, and not all. Being fewer orders
/// them, so no assertion is ever proved from itself.
#[cfg(feature = "prover")]
pub(crate) fn assertions_before(rules: &[&Json], predicate: &str, name: &str) -> Vec<(String, String)> {
    let reads = reads(rules);
    let (assertions, _) = super::assertions::check_assertions(rules);
    let about: Vec<BTreeSet<&str>> = assertions
        .iter()
        .map(|a| {
            let named: Vec<&str> = std::iter::once(&a.predicate).chain(&a.predicates).map(String::as_str).collect();
            let below = named.iter().flat_map(|p| under(&reads, p)).filter(|p| reads.contains_key(*p));
            below.chain(named.iter().copied()).collect()
        })
        .collect();
    let Some(goal) = assertions.iter().position(|a| a.predicate == predicate && a.name == name) else { return vec![] };
    assertions
        .iter()
        .zip(&about)
        .filter(|(a, about_it)| {
            a.status == super::AssertionStatus::Unchecked && about_it.is_subset(&about[goal]) && **about_it != about[goal]
        })
        .map(|(a, _)| (a.predicate.clone(), a.name.clone()))
        .collect()
}

/// A recursive predicate that `from` depends on, itself included.
#[cfg(feature = "prover")]
pub(crate) fn recursion_under(rules: &[&Json], from: &str) -> Option<String> {
    let reads = reads(rules);
    under(&reads, from).into_iter().find(|name| under(&reads, name).contains(name)).map(String::from)
}

/// What the rules of each predicate read, itself and built-ins included.
fn reads(rules: &[&Json]) -> BTreeMap<String, BTreeSet<String>> {
    let mut found: BTreeMap<String, BTreeSet<String>> = BTreeMap::new();
    for rule in rules {
        let head = rule.as_object()["head"].as_object();
        let name = head["predicate_name"].as_str();
        if name == "@Make" {
            if let Some((result, applied, arguments)) = super::functors::functor_names(rule) {
                found.entry(result).or_default().extend(std::iter::once(applied).chain(arguments));
            }
            continue;
        }
        if name.starts_with('@') {
            continue;
        }
        let mut refs = BTreeSet::new();
        if let Some(body) = rule.as_object().get("body") {
            collect_body_refs(body, &mut refs);
        }
        if let Some(record) = head.get("record") {
            collect_expr_refs(record, &mut refs);
        }
        found.entry(name.strip_suffix(AUX_SUFFIX).unwrap_or(name).to_string()).or_default().extend(refs);
    }
    found
}
