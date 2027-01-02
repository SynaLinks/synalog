// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Proofs of assertions, whatever the data, with Z3.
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
//! - a recursion is followed by its steps ([`step`]): what no step breaks holds
//!   at any depth;
//! - Z3 finding neither a proof nor a counterexample is no proof.

mod digits;
mod encode;
mod read;
mod rounding;
mod step;

use std::collections::BTreeSet;
use std::time::{Duration, Instant};

pub use read::Assumed;

use crate::assertion::Translation;
use crate::compiler::universe::SynalogProgram;
use crate::parser::Json;
use crate::verifier::recursions_under;

use step::OneStep;

/// What an engine does its own way, of what the formula describes.
#[derive(Debug, Clone, Copy, Default)]
struct Dialect {
    /// A NaN is not equal to itself, nor before or after a number.
    nan_apart: bool,
    /// Booleans are integers, any of which but 0 is true.
    integer_booleans: bool,
    /// Decimals are floats.
    decimals_in_floats: bool,
}

impl Dialect {
    fn of(engine: &str) -> Self {
        Dialect {
            nan_apart: matches!(engine, "clickhouse" | "trino" | "presto" | "bigquery"),
            integer_booleans: matches!(engine, "sqlite" | "mysql"),
            decimals_in_floats: engine == "sqlite",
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

/// An assertion a proof may use.
pub struct Beside {
    pub translation: Translation,
    /// As an axiom: one that only the data can confirm, or proved in turn.
    /// Any other may only be proved along with the goal.
    pub axiom: bool,
}

/// Prove that the counterexamples of `goal` are none on any database, or on
/// any where those of some axioms among `beside` are none: the fewest found.
/// `parsed` is the program with the rules of every translation, which `build`
/// compiles; Z3 searches for `seconds` at most in all.
///
/// The caller offers the assertions of [`crate::verifier::assertions_beside`]:
/// two assertions never prove each other.
pub fn prove(
    parsed: &Json,
    build: &dyn Fn(&Json) -> Result<SynalogProgram, String>,
    goal: &Translation,
    beside: &[Beside],
    seconds: f64,
) -> Proof {
    let search = Search { parsed, build, goal, beside, seconds, started: Instant::now() };
    match search.proof() {
        Ok((given, assuming)) => Proof { proved: true, given, assuming, detail: None },
        Err(detail) => Proof { detail: Some(detail), ..Proof::default() },
    }
}

type Found = (Vec<usize>, Vec<Assumed>);

const ADVICE: &str = ": rule it out with a condition in a rule, in a premise of the \
                      statement ('… → …'), or by an assertion about a predicate it reads";

struct Search<'a> {
    parsed: &'a Json,
    build: &'a dyn Fn(&Json) -> Result<SynalogProgram, String>,
    goal: &'a Translation,
    beside: &'a [Beside],
    seconds: f64,
    started: Instant,
}

impl Search<'_> {
    fn proof(&self) -> Result<Found, String> {
        let rules: Vec<&Json> = self.parsed.as_object()["rule"].as_array().iter().collect();
        let program = (self.build)(self.parsed)?;
        let recursions = recursions_under(&rules, &[&self.goal.predicate]);
        let axioms: Vec<usize> = (0..self.beside.len()).filter(|i| self.beside[*i].axiom).collect();
        if recursions.each.is_empty() {
            let read_with = |places: &[usize]| {
                let axioms = places.iter().map(|i| self.beside[*i].translation.predicate.as_str());
                read::read(&program, None, &std::iter::once(self.goal.predicate.as_str()).chain(axioms).collect::<Vec<_>>())
            };
            return self.fewest(
                // What reads a recursion the goal does not says nothing of it.
                axioms.into_iter().filter(|i| recursions_under(&rules, &[&self.beside[*i].translation.predicate]).each.is_empty()),
                &|places| read_with(places).map(|_| ()),
                &|places, others| {
                    let read = read_with(places)?;
                    let empty: Vec<&str> = places.iter().map(|i| self.beside[*i].translation.predicate.as_str()).collect();
                    let used = self.refute(&read, self.goal, &self.goal.predicate, &empty, &BTreeSet::new(), ADVICE, others)?;
                    Ok((used.into_iter().map(|i| places[i]).collect(), read.assuming()))
                },
            );
        }

        let all: Vec<&str> =
            self.beside.iter().map(|b| b.translation.predicate.as_str()).chain([self.goal.predicate.as_str()]).collect();
        let under = recursions.each;
        let recursions = recursions_under(&rules, &all);
        let mut why = None;
        for recursion in &under {
            let step = OneStep::of(self.parsed, &recursions, recursion)?;
            let compiled = (self.build)(&step.parsed).map_err(|e| step.as_written(&e))?;
            let steps = Steps { search: self, step: &step, compiled: &compiled, written: &program, recursion };
            // Of any rows the recursions may end with, by what is said of them.
            if why.is_none() {
                if let Ok(found) = steps.at_the_end(&axioms) {
                    return Ok(found);
                }
            }
            let free: Vec<usize> = axioms.iter().copied().filter(|i| !steps.changes(&rules, *i)).collect();
            let along: Vec<usize> = (0..self.beside.len()).filter(|i| steps.changes(&rules, *i)).collect();
            match steps.by_induction(&free, along) {
                Ok(found) => return Ok(found),
                Err(detail) => why = why.or(Some(step.as_written(&detail))),
            }
        }
        Err(why.expect("a recursion"))
    }

    /// What `with` finds with the fewest of `axioms`, by their places. It is
    /// told whether others may follow.
    fn fewest(
        &self,
        axioms: impl IntoIterator<Item = usize>,
        followed: &dyn Fn(&[usize]) -> Result<(), String>,
        with: &dyn Fn(&[usize], bool) -> Result<Found, String>,
    ) -> Result<Found, String> {
        let axioms: Vec<usize> = axioms.into_iter().collect();
        let alone = match with(&[], !axioms.is_empty()) {
            Ok(found) => return Ok(found),
            Err(detail) => detail,
        };
        followed(&[])?;
        // An axiom that a proof cannot follow, or not with the others, says nothing.
        let mut places: Vec<usize> = Vec::new();
        for i in axioms {
            places.push(i);
            if followed(&places).is_err() {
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

    /// [`encode::refute`] of the counterexamples of `of`, those of
    /// `predicate`. A search may end or not by chance: while `others` may
    /// follow, it leaves them half the time.
    #[allow(clippy::too_many_arguments)]
    fn refute(
        &self,
        read: &read::Program,
        of: &Translation,
        predicate: &str,
        empty: &[&str],
        rowless: &BTreeSet<&str>,
        advice: &str,
        others: bool,
    ) -> Result<Vec<usize>, String> {
        let time = Duration::from_secs_f64(self.seconds);
        let Some(left) = time.checked_sub(self.started.elapsed()) else { return Err(encode::undecided(self.seconds)) };
        let left = if others { left / 2 } else { left };
        encode::refute(read, predicate, &of.columns, empty, rowless, advice, left, self.seconds)
    }
}

/// The proofs of a goal that depends on recursions, by the steps of one.
struct Steps<'a> {
    search: &'a Search<'a>,
    step: &'a OneStep,
    compiled: &'a SynalogProgram,
    written: &'a SynalogProgram,
    recursion: &'a BTreeSet<String>,
}

impl Steps<'_> {
    fn beside(&self, i: usize) -> &Translation {
        &self.search.beside[i].translation
    }

    /// Whether the assertion at `i` is about what the steps change.
    fn changes(&self, rules: &[&Json], i: usize) -> bool {
        let under = recursions_under(rules, &[&self.beside(i).predicate]);
        under.each.contains(self.recursion)
    }

    fn read(&self, predicates: &[&str]) -> Result<read::Program, String> {
        read::read(self.compiled, Some((self.step, self.written)), predicates)
    }

    /// Whatever rows the recursions end with, where `axioms` hold of them.
    fn at_the_end(&self, axioms: &[usize]) -> Result<Found, String> {
        let goal = self.search.goal;
        let names = |places: &[usize]| places.iter().map(|i| self.step.before(&self.beside(*i).predicate)).collect::<Vec<_>>();
        let read_with = |places: &[usize]| {
            let goal = std::iter::once(self.step.before(&goal.predicate));
            self.read(&goal.chain(names(places)).collect::<Vec<_>>())
        };
        self.search.fewest(
            axioms.iter().copied(),
            &|places| read_with(places).map(|_| ()),
            &|places, _| {
                let read = read_with(places)?;
                let goal_before = self.step.before(&goal.predicate);
                let used = self.search.refute(&read, goal, goal_before, &names(places), &BTreeSet::new(), ADVICE, true)?;
                Ok((used.into_iter().map(|i| places[i]).collect(), read.assuming()))
            },
        )
    }

    /// At each step, where `axioms`, which no step changes, hold: with as few
    /// as needed of the assertions `along`, each proved as well.
    fn by_induction(&self, axioms: &[usize], mut along: Vec<usize>) -> Result<Found, String> {
        let followed = |along: &[usize], axioms: &[usize]| self.read_steps(along, axioms).map(|_| ());
        let alone = self.search.fewest(axioms.iter().copied(), &|axioms| followed(&[], axioms), &|axioms, _| {
            self.each_step(&[], axioms).map_err(|(_, detail)| detail)
        });
        let Err(detail) = alone else { return alone };
        followed(&[], &[])?;
        along.retain(|i| followed(&[*i], &[]).is_ok());
        let mut free: Vec<usize> = Vec::new();
        for i in axioms {
            free.push(*i);
            if followed(&[], &free).is_err() {
                free.pop();
            }
        }
        // Those that a step may break say nothing of the next: without them
        // others may break, until all that are left hold together.
        loop {
            if along.is_empty() {
                return Err(detail);
            }
            match self.each_step(&along, &free) {
                Ok(_) => break,
                Err((Some(i), _)) => along.retain(|other| *other != i),
                Err((None, _)) => return Err(detail),
            }
        }
        for i in along.clone() {
            let fewer: Vec<usize> = along.iter().copied().filter(|other| *other != i).collect();
            if self.each_step(&fewer, &free).is_ok() {
                along = fewer;
            }
        }
        self.search.fewest(free, &|axioms| followed(&along, axioms), &|axioms, _| {
            self.each_step(&along, axioms).map_err(|(_, detail)| detail)
        })
    }

    fn read_steps(&self, along: &[usize], axioms: &[usize]) -> Result<read::Program, String> {
        let proved = along.iter().map(|i| self.beside(*i).predicate.as_str()).chain([self.search.goal.predicate.as_str()]);
        let before = proved.clone().map(|p| self.step.before(p));
        let axioms = axioms.iter().map(|i| self.step.before(&self.beside(*i).predicate));
        self.read(&proved.clone().chain(before).chain(axioms).collect::<Vec<_>>())
    }

    /// Prove the goal and the assertions `along` of the first step, then of
    /// the next, where all hold of the one before; else say which is not: none
    /// of them for the goal.
    fn each_step(&self, along: &[usize], axioms: &[usize]) -> Result<Found, (Option<usize>, String)> {
        let read = self.read_steps(along, axioms).map_err(|detail| (None, detail))?;
        let none: BTreeSet<&str> = self.recursion.iter().map(|name| self.step.before(name)).collect();
        let names: Vec<&str> = self.recursion.iter().map(String::as_str).collect();
        let advice = format!(
            " after a step of the recursion of '{}', from rows where the statement holds: assert something stronger \
             that every step keeps, or rule it out with a condition in a rule",
            names.join("' and '")
        );
        let proved: Vec<(Option<usize>, &Translation)> =
            std::iter::once((None, self.search.goal)).chain(along.iter().map(|i| (Some(*i), self.beside(*i)))).collect();
        let given: Vec<&str> = axioms.iter().map(|i| self.step.before(&self.beside(*i).predicate)).collect();
        let held: Vec<&str> = given.iter().copied().chain(proved.iter().map(|(_, of)| self.step.before(&of.predicate))).collect();
        let mut used = BTreeSet::new();
        for (i, of) in proved {
            for (empty, rowless, advice) in [(&given, &none, ADVICE), (&held, &BTreeSet::new(), advice.as_str())] {
                let took = self.search.refute(&read, of, &of.predicate, empty, rowless, advice, true).map_err(|detail| (i, detail))?;
                used.extend(took.into_iter().filter_map(|i| axioms.get(i).copied()));
            }
        }
        Ok((used.into_iter().collect(), read.assuming()))
    }
}

#[cfg(test)]
#[path = "prover_test.rs"]
mod prover_test;
