// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Proofs of assertions, for every database, with Z3.
//!
//! An assertion holds on a database when the predicate of its counterexamples
//! ([`crate::assertion::translate`]) is empty there. It is proved when that
//! predicate is empty on *every* database: the rules it reads are written as a
//! formula over tables of unknown rows ([`read`], then [`encode`]), and Z3
//! finds that nothing satisfies it. What is proved is thus exactly what
//! `verify` checks, on the queries the compiler writes.
//!
//! ## Never a wrong proof
//!
//! The formula holds at least the counterexamples a database can give; where
//! it cannot, the rules are refused ([`read`] says why). So:
//!
//! - a value is null or not, and conditions have SQL's three truth values;
//! - a table holds any rows, none included, duplicates of no consequence: a
//!   sum is an unknown value of its group, known only by bounds that repeated
//!   rows keep;
//! - integers are those of mathematics: past 64 bits a query stops, or gives
//!   a larger type (`Dialect::checks_overflow`), on every engine;
//! - floats are never computed with, and values are only compared: what a
//!   proof needs of the columns' types is said with it ([`Proof::assuming`]);
//! - an assertion taken as an axiom is the condition `~counterexamples()`,
//!   under the same rules as a negation the program writes;
//! - Z3 finding neither a proof nor a counterexample is no proof.

mod encode;
mod read;

use std::time::{Duration, Instant};

pub use read::Assumed;

use crate::assertion::Translation;
use crate::compiler::universe::SynalogProgram;
use crate::parser::Json;
use crate::verifier::recursion_under;

/// The engines whose queries the formula is known to describe: those that
/// tests compare proofs with (`tests/cli/test_proofs.py`, `tests/e2e/test_proofs_live.py`).
const ENGINES: &[&str] = &["duckdb", "sqlite", "psql", "mysql", "clickhouse", "trino", "presto", "databricks"];

/// What an engine does its own way, of what the formula describes.
#[derive(Debug, Clone, Copy, Default)]
struct Dialect {
    /// A NaN is not equal to itself, nor before or after a number.
    nan_apart: bool,
    /// Booleans are integers, any of which but 0 is true.
    integer_booleans: bool,
}

impl Dialect {
    fn of(engine: &str) -> Self {
        Dialect {
            nan_apart: matches!(engine, "clickhouse" | "trino" | "presto"),
            integer_booleans: matches!(engine, "sqlite" | "mysql"),
        }
    }
}

/// The answer for one assertion.
#[derive(Debug, Clone, Default, PartialEq)]
pub struct Proof {
    pub proved: bool,
    /// The axioms it takes, by their places among those offered.
    pub given: Vec<usize>,
    /// What the proof takes for granted of the tables' columns.
    pub assuming: Vec<Assumed>,
    /// Why there is no proof, and what to do about it.
    pub detail: Option<String>,
}

/// Prove that the counterexamples of `goal` are none on any database, or on
/// any where those of some `axioms` are none: the fewest found. `parsed` is
/// the program with the rules of every translation, `program` the same
/// compiled; Z3 searches for `seconds` at most in all.
///
/// An axiom is an assertion that only the data can confirm (or one proved in
/// turn). The caller offers those of [`crate::verifier::assertions_before`]:
/// two assertions never prove each other.
pub fn prove(parsed: &Json, program: &SynalogProgram, goal: &Translation, axioms: &[Translation], seconds: f64) -> Proof {
    match attempt(parsed, program, goal, axioms, seconds) {
        Ok((given, assuming)) => Proof { proved: true, given, assuming, detail: None },
        Err(detail) => Proof { detail: Some(detail), ..Proof::default() },
    }
}

type Found = (Vec<usize>, Vec<Assumed>);

fn attempt(
    parsed: &Json,
    program: &SynalogProgram,
    goal: &Translation,
    axioms: &[Translation],
    seconds: f64,
) -> Result<Found, String> {
    if !ENGINES.contains(&program.engine()) {
        return Err(format!(
            "proofs follow the queries of {}, not of {}: ask for one with '--engine {}'",
            ENGINES.join(", "),
            program.engine(),
            ENGINES[0]
        ));
    }
    let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
    if let Some(name) = recursion_under(&rules, &goal.predicate) {
        return Err(format!(
            "'{name}' is recursive, and a proof does not follow a recursion: state the property of the rules it reads"
        ));
    }
    let started = Instant::now();
    let time = Duration::from_secs_f64(seconds);
    let read_with = |places: &[usize]| {
        let axioms = places.iter().map(|i| axioms[*i].predicate.as_str());
        read::read(program, &std::iter::once(goal.predicate.as_str()).chain(axioms).collect::<Vec<_>>())
    };
    // With the axioms at `places`: those the proof takes. A search may end or
    // not by chance: while `others` may follow, it leaves them half the time.
    let with = |places: &[usize], others: bool| -> Result<Found, String> {
        let Some(left) = time.checked_sub(started.elapsed()) else { return Err(encode::undecided(seconds)) };
        let left = if others { left / 2 } else { left };
        let read = read_with(places)?;
        let empty: Vec<&str> = places.iter().map(|i| axioms[*i].predicate.as_str()).collect();
        let used = encode::refute(&read, &goal.predicate, &goal.columns, &empty, left, seconds)?;
        Ok((used.into_iter().map(|i| places[i]).collect(), read.assuming()))
    };

    let alone = match with(&[], !axioms.is_empty()) {
        Ok(found) => return Ok(found),
        Err(detail) => detail,
    };
    read_with(&[])?;
    // An axiom that a proof cannot follow, or not with the others, says nothing.
    let mut places: Vec<usize> = Vec::new();
    for (i, axiom) in axioms.iter().enumerate() {
        places.push(i);
        if recursion_under(&rules, &axiom.predicate).is_some() || read_with(&places).is_err() {
            places.pop();
        }
    }
    if places.is_empty() {
        return Err(alone);
    }
    let mut found = with(&places, true)?;
    // Fewer axioms say more, and assume no more of the tables.
    let mut rest = found.0.clone();
    while let Some(i) = rest.pop() {
        let fewer: Vec<usize> = found.0.iter().copied().filter(|other| *other != i).collect();
        if let Ok(better) = with(&fewer, true) {
            rest.retain(|i| better.0.contains(i));
            found = better;
        }
    }
    // The types assumed are those of the axioms taken, not of all offered.
    let taken = found.0.clone();
    Ok(with(&taken, false).unwrap_or(found))
}

#[cfg(test)]
#[path = "prover_test.rs"]
mod prover_test;
