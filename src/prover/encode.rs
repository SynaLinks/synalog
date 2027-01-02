// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! The rules a proof follows ([`read`](super::read)), as a formula: whether a
//! database exists on which a predicate has a row.
//!
//! A value is whether it is null, and a number. The number is the value itself
//! for those computed with, integers ([`Kind::Integer`]) or not ([`Kind::Real`]),
//! and for other classes its rank, an integer, among the values of a database:
//! those are finitely many, so ranks order them as the engine does.
//!
//! A table is a relation about which nothing is said. A predicate is written
//! out wherever it is read, a row of its own each time.

use std::collections::{BTreeMap, BTreeSet, HashMap};
use std::time::Duration;

use z3::ast::{exists_const, Ast, Bool, Dynamic, Int, Real};
use z3::{FuncDecl, Params, SatResult, Solver, Sort};

use synalog_verified::decimal::{self, Comparison, Test};

use super::digits::{float, Form};
use super::read::{Aggregate, Class, Cond, Kind, Program, Rule, Term};
use super::rounding::{self, real, Operand};

/// A program reading more predicates than this, once written out, is refused:
/// the formula doubles with each predicate read twice by the next.
const MAX_READS: usize = 1000;

/// Up to here a double holds every integer: `ToInt64` rounds through one.
pub const EXACT_IN_DOUBLE: i64 = 1 << 53;

/// Digits a decimal literal keeps whether an engine reads it as a decimal or
/// as a double.
const DECIMAL_DIGITS: usize = f64::DIGITS as usize;

/// The column of the counterexamples of a statement without variables.
const NO_VARIABLE: &str = "violated";

/// What a proof knows a part of, and the part it knows.
const OF_AGGREGATES: &str = "of an aggregate, a proof knows that it is null, or bounds the values, and not what it is";
const OF_REMAINDERS: &str = "of a remainder of decimals, a proof knows its sign and that it is below the divisor, and not what it is";
const OF_ROUNDED: &str = "of a quotient, and of what is computed in floats, a proof knows the sign and bounds, and not the last digits";
const OF_DECIMALS: &str = "of a column of decimals, a proof knows how many digits are before the point, and not after";
const OF_TO_INT64: &str = "of 'ToInt64', a proof knows that the same value gives the same integer, and not which";

/// What is said of a search that `seconds` were not enough for.
pub fn undecided(seconds: f64) -> String {
    format!(
        "Z3 found neither a proof nor a counterexample in {seconds} seconds: split the statement, \
         or state it of the predicates this one reads"
    )
}

type Result<T> = std::result::Result<T, String>;

#[derive(Clone)]
struct Value {
    null: Bool,
    value: Number,
}

#[derive(Clone)]
enum Number {
    Int(Int),
    Real(Real),
}

impl Number {
    fn of(n: i64) -> Self {
        Number::Int(Int::from_i64(n))
    }

    fn part(&self) -> Dynamic {
        match self {
            Number::Int(n) => Dynamic::from_ast(n),
            Number::Real(n) => Dynamic::from_ast(n),
        }
    }

    fn real(&self) -> Real {
        match self {
            Number::Int(n) => Real::from_int(n),
            Number::Real(n) => n.clone(),
        }
    }

    /// Of a class of integers, or of ranks.
    fn int(&self) -> &Int {
        match self {
            Number::Int(n) => n,
            Number::Real(_) => unreachable!("a class of integers holds a real"),
        }
    }

    /// The test `ints` or `reals` is of the two, of the type both have.
    fn compared(&self, other: &Self, ints: fn(&Int, &Int) -> Bool, reals: fn(&Real, &Real) -> Bool) -> Bool {
        match (self, other) {
            (Number::Int(a), Number::Int(b)) => ints(a, b),
            _ => reals(&self.real(), &other.real()),
        }
    }

    fn eq(&self, other: &Self) -> Bool {
        self.compared(other, |a, b| a.eq(b), |a, b| a.eq(b))
    }

    fn lt(&self, other: &Self) -> Bool {
        self.compared(other, |a, b| a.lt(b), |a, b| a.lt(b))
    }

    fn le(&self, other: &Self) -> Bool {
        self.compared(other, |a, b| a.le(b), |a, b| a.le(b))
    }

    /// The first where `holds`, else the second.
    fn chosen(holds: &Bool, then: &Self, otherwise: &Self) -> Self {
        match (then, otherwise) {
            (Number::Int(a), Number::Int(b)) => Number::Int(holds.ite(a, b)),
            _ => Number::Real(holds.ite(&then.real(), &otherwise.real())),
        }
    }
}

/// A condition's truth: true, false, or null when neither.
struct Truth {
    yes: Bool,
    no: Bool,
}

type Row = HashMap<String, Value>;

/// Ok when no database gives `predicate` a row and those of `empty` none, with
/// the places in `empty` of those that took; else why that is not proved, and
/// `advice` on a counterexample. Of the tables of a step of a recursion, those
/// in `rowless` have no row. Z3 has `left` of the `seconds` asked for.
#[allow(clippy::too_many_arguments)]
pub fn refute(
    program: &Program,
    predicate: &str,
    columns: &[String],
    empty: &[&str],
    rowless: &BTreeSet<&str>,
    advice: &str,
    left: Duration,
    seconds: f64,
) -> Result<Vec<usize>> {
    let mut encoder = Encoder {
        program,
        rowless,
        telling: true,
        reads: 0,
        fresh: 0,
        partly: BTreeSet::new(),
        literals: BTreeMap::new(),
    };
    let mut row = Row::new();
    for column in columns {
        let class = program.column(predicate, column);
        row.insert(column.clone(), encoder.value(class).0);
    }
    let has_row = encoder.has(predicate, &row)?;
    let mut axioms = Vec::new();
    for predicate in empty {
        // As `~predicate()` in a rule.
        let some = encoder.negated(|encoder| encoder.has(predicate, &Row::new()))?;
        axioms.push((Bool::new_const(format!("axiom {predicate}")), some.not()));
    }

    let solver = Solver::new();
    let mut params = Params::new();
    params.set_u32("timeout", left.as_millis().clamp(1, u32::MAX.into()) as u32);
    solver.set_params(&params).map_err(|e| e.to_string())?;
    solver.assert(&has_row);
    for fact in encoder.literal_facts()? {
        solver.assert(&fact);
    }
    for (used, axiom) in &axioms {
        solver.assert(used.implies(axiom));
    }
    let used: Vec<Bool> = axioms.into_iter().map(|(used, _)| used).collect();
    match solver.check_assumptions(&used) {
        SatResult::Unsat => {
            let core = solver.get_unsat_core();
            Ok((0..used.len()).filter(|i| core.contains(&used[*i])).collect())
        }
        SatResult::Unknown => Err(undecided(seconds)),
        SatResult::Sat => {
            let model = solver.get_model();
            let shown: Vec<String> = columns
                .iter()
                .filter(|column| *column != NO_VARIABLE)
                .filter_map(|column| {
                    let value = &row[column];
                    let model = model.as_ref()?;
                    let class = program.column(predicate, column)?;
                    if model.eval(&value.null, true)?.as_bool()? {
                        return Some(format!("{column} = null"));
                    }
                    encoder.shown(class, &value.value, model).map(|v| format!("{column} = {v}"))
                })
                .collect();
            let example = if shown.is_empty() { String::new() } else { format!(", for example with {}", shown.join(", ")) };
            let partly: Vec<&str> = encoder.partly.iter().copied().collect();
            let found = if partly.is_empty() {
                format!("the rules allow a counterexample{example}")
            } else {
                format!("the rules, as far as a proof follows them, allow a counterexample{example}, and there may be none ({})", partly.join("; "))
            };
            Err(format!("{found}{advice}"))
        }
    }
}

struct Encoder<'a> {
    program: &'a Program,
    rowless: &'a BTreeSet<&'a str>,
    /// Whether to say what is known of aggregates. It is true of every
    /// database, so of the formula's meaning it changes nothing: Z3 needs it
    /// of the rows there are, not of those a negation looks for.
    telling: bool,
    reads: usize,
    fresh: usize,
    /// What it says a part of: a counterexample may then not exist.
    partly: BTreeSet<&'static str>,
    /// The numbers and texts written in the rules, by class.
    literals: BTreeMap<Class, BTreeMap<String, Int>>,
}

impl Encoder<'_> {
    fn name(&mut self, stem: &str) -> String {
        self.fresh += 1;
        format!("{stem}!{}", self.fresh)
    }

    /// An unknown value of a class, and the constants it is made of.
    fn value(&mut self, class: Option<Class>) -> (Value, Vec<Dynamic>) {
        let null = Bool::new_const(self.name("null"));
        let name = self.name("value");
        let value = if self.is_real(class) { Number::Real(Real::new_const(name)) } else { Number::Int(Int::new_const(name)) };
        let parts = vec![Dynamic::from_ast(&null), value.part()];
        (Value { null, value }, parts)
    }

    fn is_real(&self, class: Option<Class>) -> bool {
        class.is_some_and(|class| self.program.kind(class) == Kind::Real)
    }

    /// Whether `predicate` has the row `row`, which gives some of its columns.
    fn has(&mut self, predicate: &str, row: &Row) -> Result<Bool> {
        self.reads += 1;
        if self.reads > MAX_READS {
            return Err(format!(
                "its rules read more than {MAX_READS} predicates once written out: state the property of the \
                 predicates this one reads"
            ));
        }
        let program = self.program;
        if let Some(rules) = program.rules.get(predicate) {
            let ways = rules.iter().map(|rule| self.gives(predicate, rule, row)).collect::<Result<Vec<_>>>()?;
            return Ok(Bool::or(&ways));
        }
        if self.rowless.contains(predicate) {
            return Ok(Bool::from_bool(false));
        }
        // A table: a relation of all the columns the program reads of it.
        let mut arguments = Vec::new();
        let mut all = Vec::new();
        let mut unread = Vec::new();
        for column in &program.tables[predicate] {
            let class = program.column(predicate, column);
            let value = match row.get(column) {
                Some(value) => value.clone(),
                None => {
                    let (value, parts) = self.value(class);
                    unread.extend(parts);
                    value
                }
            };
            // What a rule computes may be larger.
            let stored = !program.unknown.contains(predicate);
            if stored && class.is_some_and(|class| program.kind(class) == Kind::Integer) {
                all.push(in_64_bits(value.value.int()));
            }
            if let (Number::Real(number), Some(form)) = (&value.value, program.form(predicate, column)) {
                let past = Real::from_rational_str(&format!("1{}", "0".repeat(form.whole() as usize)), "1").unwrap();
                all.push(Bool::and(&[number.lt(&past), number.gt(&-&past)]));
                self.partly.insert(OF_DECIMALS);
            }
            if program.required.contains(&(predicate.to_string(), column.clone())) {
                all.push(value.null.not());
            }
            arguments.push(Dynamic::from_ast(&value.null));
            arguments.push(value.value.part());
        }
        all.push(apply(&format!("table {predicate}"), &arguments, &Sort::bool()).as_bool().unwrap());
        Ok(exists(&unread, &Bool::and(&all)))
    }

    /// Whether `rule` gives `predicate` the row `row`.
    fn gives(&mut self, predicate: &str, rule: &Rule, row: &Row) -> Result<Bool> {
        let missing = |column: &str| {
            format!("the rules of '{predicate}' do not all give '{column}': name the same columns in each head")
        };
        for column in row.keys() {
            if !rule.columns.iter().any(|(c, _)| c == column) && !rule.aggregates.iter().any(|(c, _, _)| c == column) {
                return Err(missing(column));
            }
        }
        if !rule.grouped && rule.aggregates.is_empty() {
            let (parts, env, mut all) = self.body(rule, &Row::new(), &passed(rule, row))?;
            for (column, term) in &rule.columns {
                if let Some(value) = row.get(column) {
                    let term = self.term(term, &env)?;
                    all.push(same(value, &term));
                }
            }
            return Ok(exists(&parts, &Bool::and(&all)));
        }

        // The row of a group: its key, and what the group gives, a function
        // of the key.
        let mut key = Row::new();
        let mut outside = Vec::new();
        for (column, _) in &rule.columns {
            let value = match row.get(column) {
                Some(value) => value.clone(),
                None => {
                    let (value, parts) = self.value(self.program.column(predicate, column));
                    outside.extend(parts);
                    value
                }
            };
            key.insert(column.clone(), value);
        }
        let group: Vec<Dynamic> = rule
            .columns
            .iter()
            .flat_map(|(column, _)| {
                let value = &key[column];
                let known = Number::chosen(&value.null, &Number::of(0), &value.value);
                [Dynamic::from_ast(&value.null), known.part()]
            })
            .collect();
        let of_group = |what: &str, column: &str, sort: &Sort| {
            apply(&format!("{what} {predicate}.{column}"), &group, sort)
        };
        let mut all = Vec::new();
        let mut results = Vec::new();
        let mut shown = Vec::new();
        for (column, aggregate, _) in &rule.aggregates {
            if row.contains_key(column) {
                self.partly.insert(OF_AGGREGATES);
            }
            let result = Value {
                null: match aggregate {
                    Aggregate::Count => Bool::from_bool(false),
                    _ => of_group("null", column, &Sort::bool()).as_bool().unwrap(),
                },
                value: if self.is_real(self.program.column(predicate, column)) {
                    Number::Real(of_group("value", column, &Sort::real()).as_real().unwrap())
                } else {
                    Number::Int(of_group("value", column, &Sort::int()).as_int().unwrap())
                },
            };
            if let Some(value) = row.get(column) {
                shown.push(same(value, &result));
            }
            results.push(result);
        }
        let (parts, env, member) = self.member(rule, &key)?;
        let mut facts = vec![member];
        facts.extend(shown);
        for ((column, aggregate, term), result) in rule.aggregates.iter().zip(&results) {
            if self.telling && row.contains_key(column) {
                facts.push(self.aggregate_facts(rule, &key, *aggregate, term, result, &env)?);
            }
        }
        let mut members = vec![exists(&parts, &Bool::and(&facts))];
        if rule.columns.is_empty() {
            // Without a key there is one row, even of no rows.
            let (parts, _, member) = self.negated(|encoder| encoder.member(rule, &key))?;
            let mut empty = vec![exists(&parts, &member).not()];
            for (column, aggregate, _) in &rule.aggregates {
                if let Some(value) = row.get(column) {
                    empty.push(match aggregate {
                        Aggregate::Count => Bool::and(&[value.null.not(), value.value.eq(&Number::of(0))]),
                        _ => value.null.clone(),
                    });
                }
            }
            members.push(Bool::and(&empty));
        }
        all.push(Bool::or(&members));
        Ok(exists(&outside, &Bool::and(&all)))
    }

    /// What `encode` writes under a negation.
    fn negated<T>(&mut self, encode: impl FnOnce(&mut Self) -> Result<T>) -> Result<T> {
        self.telling = !self.telling;
        let encoded = encode(self);
        self.telling = !self.telling;
        encoded
    }

    /// A row of `rule`'s body in the group of `key`.
    fn member(&mut self, rule: &Rule, key: &Row) -> Result<(Vec<Dynamic>, Row, Bool)> {
        let (parts, env, mut all) = self.body(rule, &Row::new(), &passed(rule, key))?;
        for (column, term) in &rule.columns {
            let term = self.term(term, &env)?;
            all.push(same(&key[column], &term));
        }
        Ok((parts, env, Bool::and(&all)))
    }

    /// What is known of an aggregate's `result`, `env` being a row of its
    /// group: proved of every group in `synalog_verified::aggregates`.
    fn aggregate_facts(
        &mut self,
        rule: &Rule,
        key: &Row,
        aggregate: Aggregate,
        term: &Term,
        result: &Value,
        env: &Row,
    ) -> Result<Bool> {
        let here = self.term(term, env)?;
        if aggregate == Aggregate::Count {
            let least = Number::chosen(&here.null, &Number::of(0), &Number::of(1));
            return Ok(least.le(&result.value));
        }
        // Null when every value is.
        let null = result.null.implies(&here.null);
        // Of some row of the group, whose value is not null.
        let some = |encoder: &mut Self, holds: &dyn Fn(&Value) -> Bool| -> Result<Bool> {
            let (parts, env, member) = encoder.member(rule, key)?;
            let value = encoder.term(term, &env)?;
            Ok(exists(&parts, &Bool::and(&[member, value.null.not(), holds(&value)])))
        };
        let zero = Number::of(0);
        if matches!(aggregate, Aggregate::Min | Aggregate::Max) {
            let bound = if aggregate == Aggregate::Max {
                here.value.le(&result.value)
            } else {
                result.value.le(&here.value)
            };
            let reached =
                some(self, &|value| Bool::and(&[value.value.eq(&result.value)]))?;
            return Ok(Bool::and(&[
                null,
                Bool::or(&[here.null.clone(), bound]),
                Bool::or(&[result.null.clone(), reached]),
            ]));
        }
        // At least each value when none is negative, at most each when none is
        // positive, however often rows repeat.
        let negative = some(self, &|value| value.value.lt(&zero))?;
        let positive = some(self, &|value| zero.lt(&value.value))?;
        // Of floats, as far as their roundings go.
        let (least, most) = (&|value: &Number| match aggregate {
            Aggregate::SumOfFloats => Number::Real(&value.real() - &rounding::slack(&value.real())),
            _ => value.clone(),
        }, &|value: &Number| match aggregate {
            Aggregate::SumOfFloats => Number::Real(&value.real() + &rounding::slack(&value.real())),
            _ => value.clone(),
        });
        let bounded = some(self, &|value| {
            Bool::and(&[
                Bool::or(&[negative.clone(), least(&value.value).le(&result.value)]),
                Bool::or(&[positive.clone(), result.value.le(&most(&value.value))]),
            ])
        })?;
        Ok(Bool::and(&[null, Bool::or(&[result.null.clone(), bounded])]))
    }

    /// A row the body of `rule` gives, with the variables around it, and the
    /// values some of its own have ([`passed`]).
    fn body(&mut self, rule: &Rule, outer: &Row, passed: &Row) -> Result<(Vec<Dynamic>, Row, Vec<Bool>)> {
        let mut env = outer.clone();
        let mut parts = Vec::new();
        let mut all = Vec::new();
        for (source, columns) in &rule.reads {
            let mut row = Row::new();
            for (column, var) in columns {
                let value = match passed.get(var) {
                    Some(value) => value.clone(),
                    None => {
                        let (value, made) = self.value(self.program.column(source, column));
                        parts.extend(made);
                        value
                    }
                };
                env.insert(var.clone(), value.clone());
                row.insert(column.clone(), value);
            }
            all.push(self.has(source, &row)?);
        }
        for (var, class, values) in &rule.lists {
            let values = values.iter().map(|v| self.term(v, &env)).collect::<Result<Vec<_>>>()?;
            let (element, made) = self.value(Some(*class));
            parts.extend(made);
            let ways: Vec<Bool> = values
                .iter()
                .map(|v| same(&element, v))
                .collect();
            all.push(Bool::or(&ways));
            env.insert(var.clone(), element);
        }
        for condition in &rule.conditions {
            all.push(self.condition(condition, &env)?.yes);
        }
        Ok((parts, env, all))
    }

    fn term(&mut self, term: &Term, env: &Row) -> Result<Value> {
        let exact = |value: Int| Value { null: Bool::from_bool(false), value: Number::Int(value) };
        Ok(match term {
            Term::Var(name) => env[name].clone(),
            Term::Null => Value { null: Bool::from_bool(true), value: Number::of(0) },
            Term::Text(text, class) => exact(self.literal(*class, text)),
            Term::Number(number, class) if self.program.kind(*class) == Kind::Integer => {
                // `decimal` took the others, unless compared with each other.
                exact(Int::from_i64(number.parse().map_err(|_| {
                    format!("the numbers a comparison with {number} writes are both literals: write its result instead")
                })?))
            }
            Term::Number(number, class) if self.program.kind(*class) == Kind::Real => Value {
                null: Bool::from_bool(false),
                value: match number.parse::<i64>() {
                    Ok(whole) if self.program.dialect.decimals_in_floats && whole.unsigned_abs() > EXACT_IN_DOUBLE as u64 => {
                        return Err(too_long(number))
                    }
                    Ok(whole) => Number::of(whole),
                    Err(_) => Number::Real(as_float(number).ok_or_else(|| too_long(number))?),
                },
            },
            Term::Number(number, class) => exact(self.literal(*class, number)),
            Term::Truth(condition) => {
                let truth = self.condition(condition, env)?;
                Value {
                    null: Bool::and(&[truth.yes.not(), truth.no.not()]),
                    value: Number::chosen(&truth.yes, &Number::of(1), &Number::of(0)),
                }
            }
            Term::Arithmetic(operator, left, right) => {
                let (left, right) = (self.term(left, env)?, self.term(right, env)?);
                let (a, b) = (left.value.int(), right.value.int());
                let result = match operator {
                    '+' => a + b,
                    '-' => a - b,
                    _ => a * b,
                };
                Value { null: Bool::or(&[left.null, right.null]), value: Number::Int(result) }
            }
            Term::Opposite(value) => {
                let value = self.term(value, env)?;
                let opposite = match &value.value {
                    Number::Int(n) => Number::Int(-n),
                    Number::Real(n) => Number::Real(-n),
                };
                Value { null: value.null, value: opposite }
            }
            Term::Remainder(left, right) => {
                let (left, right) = (self.term(left, env)?, self.term(right, env)?);
                let (a, b, zero) = (left.value.int(), right.value.int(), Int::from_i64(0));
                // Z3's is never negative; an engine's has the sign of `a`
                // (`synalog_verified::rounding::lemma_remainder`).
                let size = b.ge(&zero).ite(b, &-b);
                let least = a.modulo(b);
                let signed = Bool::or(&[a.ge(&zero), least.eq(&zero)]).ite(&least, &(&least - &size));
                Value { null: Bool::or(&[left.null, right.null, b.eq(&zero)]), value: Number::Int(signed) }
            }
            Term::RemainderOfDecimals(left, right, _) => {
                let (left, right) = (self.term(left, env)?, self.term(right, env)?);
                let (a, b) = (left.value.real(), right.value.real());
                self.partly.insert(OF_REMAINDERS);
                let parts = [&a, &b].map(|part| Dynamic::from_ast(part));
                let result = apply("remainder", &parts, &Sort::real()).as_real().unwrap();
                let value = rounding::remainder(&a, &b, self.program.dialect.decimals_in_floats, &result);
                Value { null: Bool::or(&[left.null, right.null, b.eq(real(0))]), value: Number::Real(value) }
            }
            Term::Power(value, by, form) => {
                let value = self.term(value, env)?;
                let result = if *by == 0 {
                    real(1)
                } else {
                    self.partly.insert(OF_ROUNDED);
                    let float = self.in_float("float", &value.value.real(), *form);
                    let result = apply(&format!("power {by}"), &[Dynamic::from_ast(&float)], &Sort::real()).as_real().unwrap();
                    rounding::power(&float, *by, &result)
                };
                Value { null: value.null, value: Number::Real(result) }
            }
            Term::Real(operator, left, right, forms) => {
                let literal = [&**left, &**right].map(|side| matches!(side, Term::Number(..)));
                let (left, right) = (self.term(left, env)?, self.term(right, env)?);
                let (a, b) = (left.value.real(), right.value.real());
                let mut null = vec![left.null, right.null];
                if *operator == '/' {
                    null.push(b.eq(real(0)));
                }
                let exact = forms.iter().all(|form| form.is_exact()) && !self.program.dialect.decimals_in_floats;
                let value = match operator {
                    '+' if exact => a + b,
                    '-' if exact => a - b,
                    '*' if exact => a * b,
                    _ => self.rounded(*operator, [a, b], *forms, literal),
                };
                Value { null: Bool::or(&null), value: Number::Real(value) }
            }
            Term::ToInteger(value, class) => {
                let value = self.term(value, env)?;
                let class = self.program.class_of(*class);
                let number = if self.is_real(Some(class)) { Number::Real(value.value.real()) } else { value.value.clone() };
                let argument = [number.part()];
                let rounded = apply(&format!("integer {class}"), &argument, &Sort::int()).as_int().unwrap();
                // One of 64 bits, whatever the function gives.
                self.partly.insert(OF_TO_INT64);
                let rounded = in_64_bits(&rounded).ite(&rounded, &Int::from_i64(0));
                let integer = if self.program.kind(class) == Kind::Integer {
                    let integer = value.value.int();
                    let kept = Bool::and(&[
                        integer.ge(Int::from_i64(-EXACT_IN_DOUBLE)),
                        integer.le(Int::from_i64(EXACT_IN_DOUBLE)),
                    ]);
                    kept.ite(integer, &rounded)
                } else {
                    rounded
                };
                Value { null: value.null, value: Number::Int(integer) }
            }
            Term::If(condition, then, otherwise) => {
                let holds = self.condition(condition, env)?.yes;
                let (then, otherwise) = (self.term(then, env)?, self.term(otherwise, env)?);
                Value {
                    null: holds.ite(&then.null, &otherwise.null),
                    value: Number::chosen(&holds, &then.value, &otherwise.value),
                }
            }
        })
    }

    /// What an engine computes in floats.
    fn rounded(&mut self, operator: char, [a, b]: [Real; 2], forms: [Form; 2], literal: [bool; 2]) -> Real {
        self.partly.insert(OF_ROUNDED);
        let [x, mut y] = [(a, forms[0], literal[0]), (b, forms[1], literal[1])]
            .map(|(exact, form, literal)| Operand { float: self.in_float("float", &exact, form), exact, literal });
        if operator == '-' {
            // The sum of `a` and `-b`.
            (y.exact, y.float) = (-&y.exact, -&y.float);
        }
        let parts = [&x.float, &y.float].map(|part| Dynamic::from_ast(part));
        let name = if operator == '-' { '+' } else { operator };
        let result = apply(&format!("rounded {name}"), &parts, &Sort::real()).as_real().unwrap();
        let ordered = Form::stay_ordered(forms[0], forms[1]);
        match operator {
            '*' => rounding::product(&x, &y, &result),
            '/' => rounding::quotient(&x, &y, ordered, &result),
            _ => rounding::sum(&x, &y, ordered, &result),
        }
    }

    /// A number once in a float, by the conversion `named`.
    fn in_float(&mut self, named: &str, exact: &Real, form: Form) -> Real {
        // Where decimals are floats, one is computed in them.
        let is_one = !form.is_exact() || (self.program.dialect.decimals_in_floats && !form.is_whole());
        if is_one || (form.is_whole() && form.is_in_float()) {
            return exact.clone();
        }
        let float = apply(named, &[Dynamic::from_ast(exact)], &Sort::real()).as_real().unwrap();
        rounding::in_float(exact, form.is_whole(), &float)
    }

    /// The sides of a comparison, one of them no integer, as the engine
    /// compares them.
    fn sides(&mut self, terms: [&Term; 2], values: [&Number; 2], forms: [Option<Form>; 2]) -> Result<[Number; 2]> {
        let unknown = "how a number compared here is held is not known: declare the types of its columns, as in Decimal(12, 2)";
        let mut of = [Form::INT; 2];
        for i in [0, 1] {
            of[i] = match (forms[i], values[i]) {
                (Some(form), _) => form,
                (None, Number::Int(_)) => Form::INT,
                (None, Number::Real(_)) => return Err(unknown.to_string()),
            };
        }
        let mut sides = values.map(Number::clone);
        if self.program.dialect.decimals_in_floats || of[0].is_exact() == of[1].is_exact() {
            return Ok(sides);
        }
        let (exact, rounded) = if of[0].is_exact() { (0, 1) } else { (1, 0) };
        if let Term::Number(text, _) = terms[rounded] {
            if !of[exact].is_apart_from(text) {
                return Err(too_long(text));
            }
            let (digits, power) = over_power_of_ten(text).ok_or_else(|| too_long(text))?;
            sides[rounded] = Number::Real(Real::from_rational(digits, power));
            return Ok(sides);
        }
        // Some engines compare them in floats, others exactly: the same of
        // few digits.
        let named = if of[exact].is_told_apart() { "float" } else { "compared" };
        sides[exact] = Number::Real(self.in_float(named, &sides[exact].real(), of[exact]));
        Ok(sides)
    }

    fn condition(&mut self, condition: &Cond, env: &Row) -> Result<Truth> {
        let known = |null: &Bool, holds: Bool| Truth {
            yes: Bool::and(&[null.not(), holds.clone()]),
            no: Bool::and(&[null.not(), holds.not()]),
        };
        Ok(match condition {
            Cond::Bool(holds) => Truth { yes: Bool::from_bool(*holds), no: Bool::from_bool(!holds) },
            Cond::IsNull(term) => {
                let null = self.term(term, env)?.null;
                Truth { no: null.not(), yes: null }
            }
            Cond::Holds(term) => {
                let value = self.term(term, env)?;
                if self.program.dialect.integer_booleans {
                    known(&value.null, value.value.eq(&Number::of(0)).not())
                } else {
                    known(&value.null, value.value.eq(&Number::of(1)))
                }
            }
            Cond::Not(inner) => {
                let inner = self.condition(inner, env)?;
                Truth { yes: inner.no, no: inner.yes }
            }
            Cond::And(left, right) => {
                let (left, right) = (self.condition(left, env)?, self.condition(right, env)?);
                Truth { yes: Bool::and(&[left.yes, right.yes]), no: Bool::or(&[left.no, right.no]) }
            }
            Cond::Or(left, right) => {
                let (left, right) = (self.condition(left, env)?, self.condition(right, env)?);
                Truth { yes: Bool::or(&[left.yes, right.yes]), no: Bool::and(&[left.no, right.no]) }
            }
            Cond::Nothing(rule) => {
                let (parts, _, all) = self.negated(|encoder| encoder.body(rule, env, &Row::new()))?;
                let some = exists(&parts, &Bool::and(&all));
                Truth { yes: some.not(), no: some }
            }
            Cond::Compare(operator, class, left, right, forms) => {
                let terms = [left, right];
                if self.program.kind(*class) == Kind::Integer {
                    // An integer against a decimal: against the integers around it.
                    if let Some(bound) = decimal(right)? {
                        let left = self.term(left, env)?;
                        return Ok(known(&left.null, against_decimal(comparison(operator), left.value.int(), bound)));
                    }
                    if let Some(bound) = decimal(left)? {
                        let right = self.term(right, env)?;
                        return Ok(known(&right.null, against_decimal(decimal::mirrored(comparison(operator)), right.value.int(), bound)));
                    }
                }
                let left = self.term(left, env)?;
                let right = self.term(right, env)?;
                let [l, r] = match (&left.value, &right.value) {
                    (Number::Int(_), Number::Int(_)) => [left.value.clone(), right.value.clone()],
                    (l, r) => self.sides(terms, [l, r], *forms)?,
                };
                let holds = match *operator {
                    "==" => l.eq(&r),
                    "!=" => l.eq(&r).not(),
                    "<" => l.lt(&r),
                    "<=" => l.le(&r),
                    ">" => r.lt(&l),
                    _ => r.le(&l),
                };
                known(&Bool::or(&[left.null, right.null]), holds)
            }
        })
    }

    /// A number or text the rules write, in a class only compared.
    fn literal(&mut self, class: Class, text: &str) -> Int {
        let class = self.program.class_of(class);
        let literals = self.literals.entry(class).or_default();
        // Numbered: Z3's names hold no NUL, which a text may.
        let next = literals.len();
        literals.entry(text.to_string()).or_insert_with(|| Int::new_const(format!("literal {class} {next}"))).clone()
    }

    /// How the literals of each class compare with each other.
    fn literal_facts(&self) -> Result<Vec<Bool>> {
        let mut facts = Vec::new();
        for (class, literals) in &self.literals {
            let literals: Vec<(&String, &Int)> = literals.iter().collect();
            if self.program.kind(*class) == Kind::Number {
                for (number, _) in &literals {
                    in_floats(number)?;
                }
            }
            for (i, (a, x)) in literals.iter().enumerate() {
                for (b, y) in &literals[i + 1..] {
                    if self.program.kind(*class) == Kind::Text {
                        // Apart for any collation; their order is not known.
                        if a.is_ascii() && b.is_ascii() && folded(a) != folded(b) {
                            facts.push(Ast::eq(*x, *y).not());
                        }
                        continue;
                    }
                    // A column of floats holds a number to 24 bits or 53: the
                    // numbers it is compared with stay apart there, or the
                    // engine finds one value equal to both.
                    let (low, high) = (in_floats(a)?, in_floats(b)?);
                    if low == high {
                        return Err(format!(
                            "the numbers {a} and {b} are one in a column of floats: \
                             compare integers, 'ToInt64(...)', or write numbers further apart"
                        ));
                    }
                    facts.push(if low < high { x.lt(*y) } else { x.gt(*y) });
                }
            }
        }
        Ok(facts)
    }

    /// A value of a counterexample, when it can be said.
    fn shown(&self, class: Class, value: &Number, model: &z3::Model) -> Option<String> {
        let class = self.program.class_of(class);
        let value = match value {
            Number::Int(value) => &model.eval(value, true)?,
            Number::Real(value) => {
                let (number, over) = model.eval(value, true)?.as_rational()?;
                return Some((number as f64 / over as f64).to_string());
            }
        };
        match self.program.kind(class) {
            Kind::Integer => Some(value.as_i128().map_or(value.to_string(), |v| v.to_string())),
            Kind::Bool => Some((value.as_i64()? != 0).to_string()),
            kind => {
                let literals = self.literals.get(&class)?;
                let (text, _) = literals.iter().find(|(_, l)| model.eval(*l, true).as_ref() == Some(value))?;
                Some(if kind == Kind::Text { crate::assertion::report::quote_value(text) } else { text.clone() })
            }
        }
    }
}

/// The variables that `rule` gives as they are in its row `row`, with their
/// values there: searching for others equal to them is what Z3 gets lost in.
fn passed(rule: &Rule, row: &Row) -> Row {
    let given = rule.columns.iter().filter_map(|(column, term)| match term {
        Term::Var(name) => Some((name.clone(), row.get(column)?.clone())),
        _ => None,
    });
    given.collect()
}

fn in_64_bits(value: &Int) -> Bool {
    Bool::and(&[value.ge(Int::from_i64(i64::MIN)), value.le(Int::from_i64(i64::MAX))])
}

fn exists(parts: &[Dynamic], holds: &Bool) -> Bool {
    let parts: Vec<&dyn Ast> = parts.iter().map(|p| p as &dyn Ast).collect();
    exists_const(&parts, &[], holds)
}

/// An unknown function applied: the same arguments give the same value.
fn apply(name: &str, arguments: &[Dynamic], range: &Sort) -> Dynamic {
    let sorts: Vec<Sort> = arguments.iter().map(|a| a.get_sort()).collect();
    let function = FuncDecl::new(name, &sorts.iter().collect::<Vec<_>>(), range);
    function.apply(&arguments.iter().map(|a| a as &dyn Ast).collect::<Vec<_>>())
}

/// A literal that engines read as a float, as that float is.
fn as_float(text: &str) -> Option<Real> {
    // Every digit it has, which are at most as many as the powers of two below one.
    let digits = format!("{:.1074}", float(text)?);
    let (whole, fraction) = digits.split_once('.')?;
    let fraction = fraction.trim_end_matches('0');
    Real::from_rational_str(&format!("{whole}{fraction}"), &format!("1{}", "0".repeat(fraction.len())))
}

/// Both null, or the same value.
fn same(a: &Value, b: &Value) -> Bool {
    Bool::and(&[a.null.iff(&b.null), Bool::or(&[a.null.clone(), a.value.eq(&b.value)])])
}

/// The value of a literal that is not a 64-bit integer, compared with
/// integers: an integer over a power of ten.
fn decimal(term: &Term) -> Result<Option<(i64, i64)>> {
    let Term::Number(text, _) = term else { return Ok(None) };
    if text.parse::<i64>().is_ok() {
        return Ok(None);
    }
    number(text)?;
    let exact = over_power_of_ten(text).filter(|(digits, _)| digits.abs() <= EXACT_IN_DOUBLE);
    exact.map(Some).ok_or_else(|| too_long(text))
}

/// `1.5` as 15 over 10, `2e3` as 2000 over 1, where 64 bits hold both.
fn over_power_of_ten(text: &str) -> Option<(i64, i64)> {
    let (mantissa, exponent) = text.split_once(['e', 'E']).unwrap_or((text, "0"));
    let (whole, fraction) = mantissa.split_once('.').unwrap_or((mantissa, ""));
    let digits: i64 = format!("{whole}{fraction}").parse().ok()?;
    let places = exponent.parse::<i64>().ok()?.checked_sub(i64::try_from(fraction.len()).ok()?)?;
    let power = 10i64.checked_pow(u32::try_from(places.unsigned_abs()).ok()?)?;
    if places < 0 { Some((digits, power)) } else { Some((digits.checked_mul(power)?, 1)) }
}

fn too_long(text: &str) -> String {
    format!("the number {text} has more digits than every engine keeps: write a shorter one")
}

/// A number written with decimals, the same read as a decimal or as a double.
fn number(text: &str) -> Result<f64> {
    let digits = text.split(['e', 'E']).next().unwrap().chars().filter(char::is_ascii_digit).count();
    match text.parse::<f64>() {
        Ok(value) if digits <= DECIMAL_DIGITS && value.abs() < EXACT_IN_DOUBLE as f64 => Ok(value),
        _ => Err(too_long(text)),
    }
}

/// A number as a column of 32-bit floats holds it, a whole one exactly.
fn in_floats(text: &str) -> Result<f32> {
    let value = number(text)?;
    if text.parse::<i64>().is_ok() && f64::from(value as f32) != value {
        return Err(format!("the number {text} is not exact in a column of floats: compare integers, 'ToInt64(...)'"));
    }
    Ok(value as f32)
}

/// An integer compared with a decimal, as the test of integers that Verus
/// proves it is.
fn against_decimal(comparison: Comparison, integer: &Int, (digits, scale): (i64, i64)) -> Bool {
    let at = |bound: i64| Int::from_i64(bound);
    match decimal::against(comparison, digits, scale) {
        Test::Is(n) => integer.eq(at(n)),
        Test::IsNot(n) => integer.eq(at(n)).not(),
        Test::AtMost(n) => integer.le(at(n)),
        Test::AtLeast(n) => integer.ge(at(n)),
        Test::Always => Bool::from_bool(true),
        Test::Never => Bool::from_bool(false),
    }
}

fn comparison(operator: &str) -> Comparison {
    match operator {
        "==" => Comparison::Equal,
        "!=" => Comparison::NotEqual,
        "<" => Comparison::Less,
        "<=" => Comparison::AtMost,
        ">" => Comparison::Greater,
        _ => Comparison::AtLeast,
    }
}

/// An ASCII text as the loosest collation compares it: its letters and
/// digits, whatever their case.
fn folded(text: &str) -> String {
    text.chars().filter(char::is_ascii_alphanumeric).map(|c| c.to_ascii_lowercase()).collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_decimal_is_an_integer_over_a_power_of_ten() {
        for (text, exact) in [
            ("1.5", Some((15, 10))), ("-0.25", Some((-25, 100))), (".5", Some((5, 10))), ("150.0", Some((1500, 10))),
            ("1.5e2", Some((150, 1))), ("2E+3", Some((2000, 1))), ("15e-1", Some((15, 10))), ("0e400", None), ("1e-19", None), ("1e19", None),
        ] {
            assert_eq!(over_power_of_ten(text), exact, "{text}");
        }
    }
}
