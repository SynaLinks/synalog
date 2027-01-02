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

use std::collections::{BTreeMap, BTreeSet, HashMap};

use crate::parser::Json;

use super::reserved::reserved_predicate_names;
use super::undefined::{builtin_function_names, collect_body_refs, collect_expr_refs};

const AUX_SUFFIX: &str = "_MultBodyAggAux";

/// The predicate whose bodies `name` holds, or `name` itself.
pub(crate) fn of_bodies(name: &str) -> &str {
    name.strip_suffix(AUX_SUFFIX).unwrap_or(name)
}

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

/// What each name reads, through any number of rules. Both what is reached and
/// what is on a cycle are proved by `synalog_verified`.
pub(crate) struct Reach<'a> {
    names: Vec<&'a str>,
    index: HashMap<&'a str, usize>,
    successors: Vec<Vec<usize>>,
    reach: Vec<Vec<bool>>,
}

impl<'a> Reach<'a> {
    pub(crate) fn of(reads: &'a BTreeMap<String, BTreeSet<String>>) -> Self {
        let every: BTreeSet<&str> = reads.iter().flat_map(|(name, read)| std::iter::once(name).chain(read)).map(String::as_str).collect();
        let names: Vec<&str> = every.into_iter().collect();
        let index: HashMap<&str, usize> = names.iter().enumerate().map(|(i, name)| (*name, i)).collect();
        let read_by = |name: &&str| reads.get(*name).into_iter().flatten().map(|read| index[read.as_str()]).collect();
        let successors: Vec<Vec<usize>> = names.iter().map(read_by).collect();
        let reach = synalog_verified::reachability(&successors);
        Reach { names, index, successors, reach }
    }

    /// What `name` depends on: itself only when it is recursive.
    pub(crate) fn under(&self, name: &str) -> BTreeSet<&'a str> {
        let Some(&from) = self.index.get(name) else { return BTreeSet::new() };
        let reached = |v: &usize| self.successors[from].iter().any(|read| self.reach[*read][*v]);
        (0..self.names.len()).filter(reached).map(|v| self.names[v]).collect()
    }

    /// The recursive names.
    #[cfg(feature = "prover")]
    fn recursive(&self) -> BTreeSet<&'a str> {
        let on_cycle = synalog_verified::cycles(&self.successors, &self.reach);
        self.names.iter().zip(on_cycle).filter(|(_, on_cycle)| *on_cycle).map(|(name, _)| *name).collect()
    }
}

/// The assertions that a proof of `name` of `predicate` may use, those about
/// none but the predicates it is about, and whether as an axiom: it is about
/// fewer of them. That orders them, so no assertion is ever proved from
/// itself. One about the same may only be proved along with it.
#[cfg(feature = "prover")]
pub(crate) fn assertions_beside(rules: &[&Json], predicate: &str, name: &str) -> Vec<(String, String, bool)> {
    let reads = reads(rules);
    let reach = Reach::of(&reads);
    let (assertions, _) = super::assertions::check_assertions(rules);
    let about: Vec<BTreeSet<&str>> = assertions
        .iter()
        .map(|a| {
            let named: Vec<&str> = std::iter::once(&a.predicate).chain(&a.predicates).map(String::as_str).collect();
            let below = named.iter().flat_map(|p| reach.under(p)).filter(|p| reads.contains_key(*p));
            below.chain(named.iter().copied()).collect()
        })
        .collect();
    let Some(goal) = assertions.iter().position(|a| a.predicate == predicate && a.name == name) else { return vec![] };
    assertions
        .iter()
        .zip(&about)
        .enumerate()
        .filter(|(i, (a, about_it))| {
            *i != goal && a.status == super::AssertionStatus::Unchecked && about_it.is_subset(&about[goal])
        })
        .map(|(_, (a, about_it))| (a.predicate.clone(), a.name.clone(), *about_it != about[goal]))
        .collect()
}

/// The recursions that some predicates depend on.
#[cfg(feature = "prover")]
pub(crate) struct Recursions {
    /// Of each, the predicates that read each other.
    pub each: Vec<BTreeSet<String>>,
    /// Of what those predicates depend on, and of them, what reads a recursion
    /// and is in none.
    pub readers: BTreeSet<String>,
}

#[cfg(feature = "prover")]
pub(crate) fn recursions_under(rules: &[&Json], from: &[&str]) -> Recursions {
    let reads = reads(rules);
    let reach = Reach::of(&reads);
    let below: BTreeSet<&str> = from.iter().flat_map(|name| reach.under(name)).chain(from.iter().copied()).collect();
    let recursive: BTreeSet<&str> = reach.recursive().intersection(&below).copied().collect();
    let mut each: Vec<BTreeSet<String>> = Vec::new();
    for name in &recursive {
        if !each.iter().any(|known| known.contains(*name)) {
            let with = reach.under(name).into_iter().filter(|other| reach.under(other).contains(name));
            each.push(with.map(str::to_string).collect());
        }
    }
    let readers = below.iter().filter(|name| !recursive.contains(*name) && !reach.under(name).is_disjoint(&recursive));
    Recursions { each, readers: readers.map(|name| name.to_string()).collect() }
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
        found.entry(of_bodies(name).to_string()).or_default().extend(refs);
    }
    found
}
