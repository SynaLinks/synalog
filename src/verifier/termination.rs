// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! A recursion until nothing changes (`@Recursive(P, -1)`) must end.
//!
//! Whether any recursion ends is undecidable, so this accepts what provably
//! ends and refuses the rest, which needs a depth. Every predicate of the
//! recursion is `distinct` and reads the others in plain positive atoms, and
//! every column a recursive rule computes is one of:
//!
//!   * a value the recursion does not make: read from another predicate, a
//!     constant, or computed from those (finitely many, the data is finite);
//!   * a copy of a column of the recursion;
//!   * a counter with a bound: `v + k` where the rule tests `v < limit` (or
//!     `v - k` where it tests `v > limit`), which gives finitely many values;
//!   * a `Min=` of `d` or `d + k`, a `Max=` of `d` or `d - k` (`k >= 0`),
//!     `d` read by nothing else in the rule: each step can only improve it,
//!     and never past the best of the first rows.
//!
//! A recursion whose every step reads one row of it and moves a counter with a
//! bound (`n + 1`, where `n < 6`) also ends, whatever its other columns.
//!
//! The first three make finitely many rows, and a `distinct` recursion only
//! adds rows; the last makes a recursion that improves finitely many times.

use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};

use crate::parser::Json;

use super::assertions::predicate_name;
use super::directives::{arguments, is_unbounded_depth};
use super::recursion::{head_predicate, rule_text, RecursionError};
use super::stratification::{build_dep_graph, recursive_sccs};
use super::vars::VarCollector;

const AUX_SUFFIX: &str = "_MultBodyAggAux";

/// A column of a predicate.
type Column = (String, String);

fn field_name(field: &Json) -> String {
    if field.is_string() { field.as_str().to_string() } else { field.to_string() }
}

/// The (column, value) pairs of a head or of an atom.
fn fields(node: &Json) -> Vec<(String, &Json)> {
    node.as_object()
        .get("record")
        .and_then(|r| r.as_object().get("field_value"))
        .map(|fvs| fvs.as_array().iter().map(|fv| {
            let fv = fv.as_object();
            (field_name(&fv["field"]), &fv["value"])
        }).collect())
        .unwrap_or_default()
}

fn variable(expr: &Json) -> Option<String> {
    let name = expr.as_object().get("variable")?.as_object()["var_name"].as_var_name();
    (name != "_").then_some(name)
}

fn number(expr: &Json) -> Option<f64> {
    let n = expr.as_object().get("literal")?.as_object().get("the_number")?;
    n.as_object()["number"].as_str().parse().ok()
}

/// The operator (`Min`, `+=`'s `Sum`, ...) and the operand of an aggregated column.
fn aggregation(value: &Json) -> Option<(&str, Option<&Json>)> {
    let call = value.as_object().get("aggregation")?.as_object()["expression"].as_object().get("call")?;
    let operand = fields(call).first().and_then(|(_, v)| v.as_object().get("expression"));
    Some((call.as_object()["predicate_name"].as_str(), operand))
}

fn conjuncts(rule: &Json) -> &[Json] {
    rule.as_object()
        .get("body")
        .and_then(|b| b.as_object().get("conjunction"))
        .and_then(|c| c.as_object().get("conjunct"))
        .map(|c| c.as_array().as_slice())
        .unwrap_or_default()
}

/// The atoms and comparisons of a body's top level.
fn atoms(rule: &Json) -> impl Iterator<Item = (&str, &Json)> {
    conjuncts(rule)
        .iter()
        .filter_map(|c| c.as_object().get("predicate"))
        .map(|p| (p.as_object()["predicate_name"].as_str(), p))
}

/// How many times each variable is written in `node`.
fn count_variables(node: &Json, counts: &mut HashMap<String, usize>) {
    match node {
        Json::Object(o) => {
            if let Some(v) = o.get("var_name") {
                *counts.entry(v.as_var_name()).or_default() += 1;
            }
            o.values().for_each(|v| count_variables(v, counts));
        }
        Json::Array(items) => items.iter().for_each(|i| count_variables(i, counts)),
        _ => {}
    }
}

/// The predicates that compute a column from their arguments, as a function
/// does (`Next(x:, y: x + 1);`), and those that read one: reading them can
/// make a new value.
fn computing_predicates(rules: &[&Json]) -> HashSet<String> {
    let mut computing: HashSet<String> = rules
        .iter()
        .filter(|r| {
            !VarCollector::function_input_vars(r).is_empty()
                || (!r.as_object().contains_key("body") && !VarCollector::head_vars(r).is_empty())
        })
        .map(|r| head_predicate(r).to_string())
        .collect();
    loop {
        let more: Vec<String> = rules
            .iter()
            .filter(|r| !computing.contains(head_predicate(r)) && atoms(r).any(|(p, _)| computing.contains(p)))
            .map(|r| head_predicate(r).to_string())
            .collect();
        if more.is_empty() {
            return computing;
        }
        computing.extend(more);
    }
}

/// What a recursive rule knows of its variables.
struct RuleValues<'a> {
    rule: &'a Json,
    /// Variables whose value the recursion does not make.
    finite: HashSet<String>,
    /// Variables read from a column of the recursion.
    read: HashMap<String, Column>,
    /// `v == expression`.
    defined: HashMap<String, &'a Json>,
}

impl<'a> RuleValues<'a> {
    fn new(rule: &'a Json, recursion: &BTreeSet<String>, computing: &HashSet<String>) -> Self {
        let mut values = RuleValues { rule, finite: HashSet::new(), read: HashMap::new(), defined: HashMap::new() };
        for (name, atom) in atoms(rule) {
            // A comparison or a built-in condition gives no variable a value.
            if crate::compiler::rule_translate::is_constraint_predicate(name) || computing.contains(name) {
                continue;
            }
            for (column, value) in fields(atom) {
                let Some(var) = value.as_object().get("expression").and_then(variable) else { continue };
                if recursion.contains(name) {
                    values.read.entry(var).or_insert_with(|| (name.to_string(), column));
                } else {
                    values.finite.insert(var);
                }
            }
        }
        let mut given: Vec<(&Json, &Json)> = Vec::new();
        for conjunct in conjuncts(rule) {
            if let Some(u) = conjunct.as_object().get("unification") {
                let u = u.as_object();
                let (left, right) = (&u["left_hand_side"], &u["right_hand_side"]);
                given.extend([(left, right), (right, left)]);
                for (side, other) in [(left, right), (right, left)] {
                    if let Some(var) = variable(side) {
                        if !values.read.contains_key(&var) {
                            values.defined.entry(var).or_insert(other);
                        }
                    }
                }
            }
            if let Some(i) = conjunct.as_object().get("inclusion") {
                let i = i.as_object();
                given.push((&i["element"], &i["list"]));
            }
        }
        // Values computed from finite ones are finite, in any order.
        loop {
            let more: Vec<String> = given
                .iter()
                .filter(|(_, from)| values.is_finite(from))
                .filter_map(|(to, _)| variable(to))
                .filter(|v| !values.finite.contains(v))
                .collect();
            if more.is_empty() {
                return values;
            }
            values.finite.extend(more);
        }
    }

    fn is_finite(&self, expr: &Json) -> bool {
        VarCollector::expr_vars(expr).is_subset(&self.finite)
    }

    /// `expr` as `v + k`: `v` read from the recursion, `k` a number. With the
    /// variables it goes through, `v` last.
    fn shift(&self, expr: &Json) -> Option<(Vec<String>, f64)> {
        let mut through: Vec<String> = Vec::new();
        let mut total = 0.0;
        let mut expr = expr;
        loop {
            if let Some(var) = variable(expr) {
                if through.contains(&var) {
                    return None;
                }
                through.push(var.clone());
                if self.read.contains_key(&var) {
                    return Some((through, total));
                }
                expr = self.defined.get(&var)?;
                continue;
            }
            let call = expr.as_object().get("call")?;
            let sides = fields(call);
            let [(_, left), (_, right)] = sides.as_slice() else { return None };
            let (left, right) = (left.as_object().get("expression")?, right.as_object().get("expression")?);
            match call.as_object()["predicate_name"].as_str() {
                "+" => match (number(left), number(right)) {
                    (None, Some(k)) => { total += k; expr = left; }
                    (Some(k), None) => { total += k; expr = right; }
                    _ => return None,
                },
                "-" => { total -= number(right)?; expr = left; }
                _ => return None,
            }
        }
    }

    /// Whether the rule bounds one of `vars` on the side they move to.
    fn bounded(&self, vars: &[String], up: bool) -> bool {
        atoms(self.rule).any(|(op, atom)| {
            let sides = fields(atom);
            let [(_, left), (_, right)] = sides.as_slice() else { return false };
            let (Some(left), Some(right)) = (left.as_object().get("expression"), right.as_object().get("expression"))
            else {
                return false;
            };
            let (small, large) = match op {
                "<" | "<=" => (left, right),
                ">" | ">=" => (right, left),
                _ => return false,
            };
            let (moving, limit) = if up { (small, large) } else { (large, small) };
            variable(moving).is_some_and(|v| vars.contains(&v)) && self.is_finite(limit)
        })
    }
}

/// Whether every step moves the same column towards a bound, by one row of the
/// recursion each: its rows are then derived in finitely many steps.
fn counts_down(rules: &[&Json], recursion: &BTreeSet<String>, computing: &HashSet<String>) -> bool {
    let mut steps = Vec::new();
    for rule in rules {
        let read: Vec<&str> = atoms(rule).map(|(p, _)| p).filter(|p| recursion.contains(*p)).collect();
        let predicate = head_predicate(rule);
        // The rule synalog adds to read the bodies it split is not a step.
        if read.is_empty() || read == [format!("{predicate}{AUX_SUFFIX}")] {
            continue;
        }
        if read.len() > 1 {
            return false;
        }
        let values = RuleValues::new(rule, recursion, computing);
        let moved: BTreeSet<(String, bool)> = fields(&rule.as_object()["head"])
            .into_iter()
            .filter_map(|(column, value)| {
                let (through, k) = values.shift(value.as_object().get("expression")?)?;
                let same = values.read[through.last()?].1 == column;
                (same && k != 0.0 && values.bounded(&through, k > 0.0)).then_some((column, k > 0.0))
            })
            .collect();
        steps.push(moved);
    }
    steps.into_iter().reduce(|a, b| &a & &b).is_some_and(|common| !common.is_empty())
}

/// Why a rule of the recursion may add rows forever, or None if it can not.
fn endless(
    rule: &Json,
    recursion: &BTreeSet<String>,
    aggregated: &BTreeMap<Column, String>,
    computing: &HashSet<String>,
) -> Option<String> {
    let head = &rule.as_object()["head"];
    let predicate = head_predicate(rule);

    if !atoms(rule).any(|(p, _)| recursion.contains(p)) {
        return None; // First rows.
    }

    let values = RuleValues::new(rule, recursion, computing);
    let mut improved: HashSet<String> = HashSet::new();
    let mut counts = HashMap::new();
    count_variables(rule, &mut counts);

    for (column, value) in fields(head) {
        let key = (predicate.to_string(), column.clone());
        let operand = match aggregation(value) {
            Some((_, operand)) => operand,
            None => value.as_object().get("expression"),
        };
        let Some(operand) = operand else {
            return Some(format!("nothing bounds its column '{column}'"));
        };
        if values.is_finite(operand) {
            continue;
        }
        let Some((through, k)) = values.shift(operand) else {
            return Some(format!("each step can compute a new value of '{column}'"));
        };
        let source = &values.read[through.last().expect("a shift ends at a variable")];
        match aggregated.get(&key) {
            Some(op) => {
                if (op == "Min" && k < 0.0) || (op == "Max" && k > 0.0) {
                    return Some(format!("each step can compute a better '{op}=' of '{column}'"));
                }
                if aggregated.get(source).is_some_and(|other| other != op) {
                    return Some(format!("'{column}' mixes 'Min=' and 'Max='"));
                }
                // One use each: where it is given its value, and where it is read.
                if through.iter().all(|v| counts[v] == 2) {
                    improved.extend(through);
                }
            }
            None => {
                if k != 0.0 && !values.bounded(&through, k > 0.0) {
                    return Some(format!("each step can compute a new value of '{column}'"));
                }
            }
        }
    }

    // An aggregate of the recursion that a condition or a key reads can take
    // back rows it gave, and swing forever.
    for (name, atom) in atoms(rule).filter(|(p, _)| recursion.contains(*p)) {
        for (column, value) in fields(atom) {
            if !aggregated.contains_key(&(name.to_string(), column.clone())) {
                continue;
            }
            let expr = value.as_object().get("expression");
            let ignored = expr.is_some_and(|e| match e.as_object().get("variable") {
                Some(_) => variable(e).is_none_or(|v| counts[&v] == 1 || improved.contains(&v)),
                None => false,
            });
            if !ignored {
                return Some(format!("it uses the aggregate '{column}' for more than its next value"));
            }
        }
    }
    None
}

/// The predicate of the recursion a rule reads anywhere but in a plain atom:
/// in a combine, a negation or a function's argument.
fn reads_inside<'a>(rule: &Json, recursion: &'a BTreeSet<String>) -> Option<&'a String> {
    let rule_object = rule.as_object();
    recursion.iter().find(|name| {
        let read = rule_object["head"].as_object().get("record").map_or(0, |r| count_reads(r, name))
            + rule_object.get("body").map_or(0, |b| count_reads(b, name));
        read > atoms(rule).filter(|(p, _)| p == name).count()
    })
}

/// How many times `node` reads or calls `predicate`.
fn count_reads(node: &Json, predicate: &str) -> usize {
    match node {
        Json::Object(o) => {
            usize::from(o.get("predicate_name").is_some_and(|n| n.as_str() == predicate))
                + o.values().map(|v| count_reads(v, predicate)).sum::<usize>()
        }
        Json::Array(items) => items.iter().map(|i| count_reads(i, predicate)).sum(),
        _ => 0,
    }
}

/// The predicate the user wrote, for the bodies synalog splits it into.
fn user_name(predicate: &str) -> &str {
    predicate.strip_suffix(AUX_SUFFIX).unwrap_or(predicate)
}

/// The recursions until nothing changes that may never end.
pub fn check_termination(rules: &[&Json]) -> Vec<RecursionError> {
    let unbounded: HashSet<String> = rules
        .iter()
        .filter(|r| head_predicate(r) == "@Recursive")
        .filter_map(|r| {
            let args = arguments(r);
            args.get(1).filter(|d| is_unbounded_depth(d))?;
            predicate_name(args.first()?)
        })
        .collect();
    if unbounded.is_empty() {
        return Vec::new();
    }

    let normal_rules: Vec<&Json> = rules.iter().filter(|r| !head_predicate(r).starts_with('@')).copied().collect();
    let computing = computing_predicates(&normal_rules);
    let mut errors = Vec::new();
    for scc in recursive_sccs(&build_dep_graph(&normal_rules)) {
        let recursion: BTreeSet<String> = scc.into_iter().collect();
        let Some(predicate) = recursion.iter().map(|p| user_name(p)).find(|p| unbounded.contains(*p)) else {
            continue;
        };
        let rules: Vec<&Json> = normal_rules.iter().filter(|r| recursion.contains(head_predicate(r))).copied().collect();

        // The aggregated columns, those of a split predicate's bodies included.
        let mut aggregated: BTreeMap<Column, String> = BTreeMap::new();
        for rule in &rules {
            for (column, value) in fields(&rule.as_object()["head"]) {
                if let Some((op, _)) = aggregation(value) {
                    let name = head_predicate(rule);
                    aggregated.insert((name.to_string(), column.clone()), op.to_string());
                    aggregated.insert((format!("{name}{AUX_SUFFIX}"), column), op.to_string());
                }
            }
        }

        // Reads inside an expression are refused rule by rule, below.
        let counts_down = counts_down(&rules, &recursion, &computing);
        let found = rules.iter().find_map(|rule| {
            let name = head_predicate(rule);
            let distinct = name.ends_with(AUX_SUFFIX) || rule.as_object().contains_key("distinct_denoted");
            let reason = if !distinct {
                Some(format!(
                    "'{name}' is not distinct, so a cycle in the data adds copies of its rows at every step \
                     (make its rules distinct)"
                ))
            } else if let Some(name) = reads_inside(rule, &recursion) {
                Some(format!("it reads '{}' inside an expression", user_name(name)))
            } else if counts_down {
                None
            } else if let Some(((_, column), _)) =
                aggregated.iter().find(|((p, _), op)| p == name && !matches!(op.as_str(), "Min" | "Max"))
            {
                Some(format!("the aggregate '{column}' is neither 'Min=' nor 'Max=', so it can change at every step"))
            } else {
                endless(rule, &recursion, &aggregated, &computing)
            };
            reason.map(|reason| (reason, rule_text(rule)))
        });
        if let Some((reason, rule)) = found {
            errors.push(RecursionError::Endless { predicate: predicate.to_string(), reason, rule });
        }
    }
    errors
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::parser::parse_file;

    const EDGES: &str = "E(a: 1, b: 2, w: 3);\nE(a: 2, b: 1, w: 1);\n";

    fn check(code: &str) -> Vec<String> {
        let parsed = parse_file(&format!("{EDGES}{code}"), None, &[]).unwrap();
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        check_termination(&rules).iter().map(|e| e.to_string()).collect()
    }

    #[test]
    fn test_recursions_that_end() {
        for code in [
            // Copies: a closure, by one row or two, and mutual recursion.
            "@Recursive(R, -1);\nR(a:, b:) distinct :- E(a:, b:);\nR(a:, b: c) distinct :- R(a:, b:), E(a: b, b: c);",
            "@Recursive(R, -1);\nR(a:, b:) distinct :- E(a:, b:);\nR(a:, b: c) distinct :- R(a:, b:), R(a: b, b: c);",
            "@Recursive(P, -1);\nP(x: 1) distinct;\nP(x: b) distinct :- Q(x: a), E(a:, b:);\nQ(x: b) distinct :- P(x: a), E(a:, b:);",
            // Computed from the data only.
            "@Recursive(R, -1);\nR(x: 1) distinct;\nR(x: b + w) distinct :- R(x: a), E(a:, b:, w:);",
            // Counters with a bound, a number or one from the data.
            "@Recursive(N, -1);\nN(x: 0) distinct;\nN(x: y + 1) distinct :- N(x: y), y < 9;",
            "@Recursive(N, -1);\nN(x: 0) distinct;\nN(x:) distinct :- N(x: y), x == y + 1, x <= 9;",
            "@Recursive(N, -1);\nN(x: 9) distinct;\nN(x: y - 1) distinct :- N(x: y), E(a: low), low < y;",
            // A bounded counter bounds the other columns.
            "@Recursive(T, -1);\nT(n: 1, t: 1) distinct;\nT(n: n + 1, t: t * 2) distinct :- T(n:, t:), n < 6;",
            // Fewest steps.
            "@Recursive(D, -1);\nD(n: 1, d? Min= 0) distinct;\nD(n: b, d? Min= d + 1) distinct :- D(n: a, d:), E(a:, b:);",
            "@Recursive(D, -1);\nD(n: 1, d? Min= 0) distinct;\nD(n: b, d? Min= e) distinct :- D(n: a, d:), E(a:, b:), e == d + 1;",
            // A depth bounds anything.
            "@Recursive(N, 50);\nN(x: 1) distinct;\nN(x: y + 1) distinct :- N(x: y);",
        ] {
            assert_eq!(check(code), Vec::<String>::new(), "{code}");
        }
    }

    #[test]
    fn test_recursions_that_may_never_end() {
        for (code, reason) in [
            ("@Recursive(N, -1);\nN(x: 1) distinct;\nN(x: y + 1) distinct :- N(x: y);", "new value of 'x'"),
            ("@Recursive(N, -1);\nN(x: 1) distinct;\nN(x:) distinct :- N(x: y), x == y + 1;", "new value of 'x'"),
            // The bound is on the wrong side, or moves with the recursion.
            ("@Recursive(N, -1);\nN(x: 1) distinct;\nN(x: y + 1) distinct :- N(x: y), y > 0;", "new value of 'x'"),
            ("@Recursive(N, -1);\nN(x: 1, m: 2) distinct;\nN(x: x + 1, m: m + 1) distinct :- N(x:, m:), x < m;", "new value"),
            // One rule of two has a bound.
            ("@Recursive(N, -1);\nN(x: 0) distinct;\nN(x: y + 1) distinct :- N(x: y), y < 9;\nN(x: y * 2) distinct :- N(x: y);", "new value of 'x'"),
            // The counter of one of the two rows read says nothing of the other.
            ("@Recursive(T, -1);\nT(n: 1, t: 1) distinct;\nT(n: n + 1, t: t + u) distinct :- T(n:, t:), T(t: u), n < 6;", "new value of 't'"),
            ("@Recursive(S, -1);\nS(p: \"a\") distinct;\nS(p: p ++ \"b\") distinct :- S(p:);", "new value of 'p'"),
            // Computed through a function, or a predicate that is one.
            ("F(x) = x + 1;\n@Recursive(N, -1);\nN(x: 1) distinct;\nN(x: F(y)) distinct :- N(x: y);", "new value of 'x'"),
            ("Next(x:, y: x + 1);\n@Recursive(N, -1);\nN(x: 1) distinct;\nN(x: z) distinct :- N(x: y), Next(x: y, y: z);", "new value of 'x'"),
            // Through another predicate.
            ("@Recursive(P, -1);\nP(x: 1) distinct;\nP(x:) distinct :- Q(x:);\nQ(x: x + 1) distinct :- P(x:);", "new value of 'x'"),
            // A weight can be negative.
            ("@Recursive(D, -1);\nD(n: 1, d? Min= 0) distinct;\nD(n: b, d? Min= d + w) distinct :- D(n: a, d:), E(a:, b:, w:);", "new value of 'd'"),
            ("@Recursive(D, -1);\nD(n: 1, d? Max= 0) distinct;\nD(n: b, d? Max= d + 1) distinct :- D(n: a, d:), E(a:, b:);", "better 'Max='"),
            // The aggregate is also a condition, or a key.
            ("@Recursive(D, -1);\nD(n: 1, d? Min= 5) distinct;\nD(n: b, d? Min= d) distinct :- D(n: a, d:), E(a:, b:), d > 2;", "for more than its next value"),
            ("@Recursive(D, -1);\nD(n: 1, d? += 1) distinct;\nD(n: b, d? += d) distinct :- D(n: a, d:), E(a:, b:);", "neither 'Min=' nor 'Max='"),
            ("@Recursive(R, -1);\nR(a:) :- E(a:);\nR(a: b) :- R(a:), E(a:, b:);", "not distinct"),
        ] {
            let errors = check(code);
            assert_eq!(errors.len(), 1, "{code}: {errors:?}");
            assert!(errors[0].contains(reason), "{code}: {}", errors[0]);
        }
    }
}
