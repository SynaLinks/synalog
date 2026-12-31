// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Variable safety checks for Synalog rules.
//!
//! Mirrors the Lean 4 specification:
//! - All head variables must appear in body (range restriction)
//! - Variables in negated predicates must appear positively
//! - Variables in aggregations must be bound outside the aggregate

use std::collections::{HashMap, HashSet};

use crate::parser::Json;
use crate::errors::VerifyError;
use super::vars::VarCollector;

/// Safety check error (legacy type).
///
/// For new code, prefer using `crate::errors::VerifyError`.
#[derive(Debug, Clone)]
pub enum SafetyError {
    /// Variable in head not bound in body.
    UnboundHeadVar {
        rule: String,
        var: String,
        hint: String,
    },
    /// Variable compared in the body but bound by nothing.
    UnboundComparedVar {
        rule: String,
        var: String,
    },
    /// Variable whose value a unification reads, bound by nothing.
    UnboundReadVar {
        rule: String,
        var: String,
        hint: String,
    },
    /// Variable only appears in negated context.
    UnsafeNegation {
        rule: String,
        var: String,
        hint: String,
    },
    /// Variable in aggregation not bound outside.
    UnsafeAggregation {
        rule: String,
        var: String,
        hint: String,
    },
    /// A function used as a condition: it holds whatever the function's value.
    FunctionAsCondition {
        rule: String,
        function: String,
    },
    DisjunctionInside {
        rule: String,
    },
    /// An aggregate called outside an aggregation.
    AggregateOutside {
        rule: String,
        function: String,
    },
}

impl std::fmt::Display for SafetyError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}", VerifyError::from(self.clone()))
    }
}

impl std::error::Error for SafetyError {}

impl From<SafetyError> for VerifyError {
    fn from(e: SafetyError) -> Self {
        match e {
            SafetyError::UnboundHeadVar { rule, var, hint } => {
                VerifyError::UnboundHeadVar { var, rule, hint }
            }
            SafetyError::UnboundComparedVar { rule, var } => {
                VerifyError::UnboundComparedVar { var, rule }
            }
            SafetyError::UnboundReadVar { rule, var, hint } => {
                VerifyError::UnboundReadVar { var, rule, hint }
            }
            SafetyError::UnsafeNegation { rule, var, hint } => {
                VerifyError::UnsafeNegation { var, rule, hint }
            }
            SafetyError::UnsafeAggregation { rule, var, hint } => {
                VerifyError::UnsafeAggregation { var, rule, hint }
            }
            SafetyError::FunctionAsCondition { rule, function } => {
                VerifyError::FunctionAsCondition { function, rule }
            }
            SafetyError::DisjunctionInside { rule } => VerifyError::DisjunctionInside { rule },
            SafetyError::AggregateOutside { rule, function } => VerifyError::AggregateOutside { function, rule },
        }
    }
}

impl From<SafetyError> for crate::errors::SynalogError {
    fn from(e: SafetyError) -> Self {
        crate::errors::SynalogError::Verify(e.into())
    }
}

/// Get the source text of a rule for error messages.
fn rule_text(rule: &Json) -> String {
    rule.as_object()
        .get("full_text")
        .map(|j| j.as_str().to_string())
        .unwrap_or_else(|| "<unknown>".to_string())
}

/// Check if a rule is a fact (no body).
fn is_fact(rule: &Json) -> bool {
    !rule.as_object().contains_key("body")
}

/// The variables of `vars` that `allowed` does not bind — the safety
/// violations, in the order they appear in `vars`, with the wildcard `_`
/// skipped.
///
/// The decision is `synalog_verified::safety::unbound`, proved with Verus to
/// report *exactly* the required-but-unbound variables (nothing safe flagged,
/// nothing unsafe missed). Names are interned to `u64` symbols for the kernel,
/// with `_` as the wildcard id `0`.
fn unbound_vars<'a>(vars: &'a [String], allowed: &'a HashSet<String>) -> Vec<String> {
    use std::collections::HashMap;

    // Intern a name to its symbol, minting a fresh id the first time. A name in
    // both `allowed` and `vars` interns to the same id, so the kernel's
    // membership test matches string equality; `_` is always the wildcard. Keys
    // borrow from `allowed`/`vars`, which outlive `ids`.
    const WILDCARD: u64 = 0;
    let mut ids: HashMap<&str, u64> = HashMap::new();
    let mut next: u64 = 1;
    let intern = |key: &'a str,
                  ids: &mut HashMap<&'a str, u64>,
                  next: &mut u64| -> u64 {
        if key == "_" {
            return WILDCARD;
        }
        match ids.get(key) {
            Some(&id) => id,
            None => {
                let id = *next;
                *next += 1;
                ids.insert(key, id);
                id
            }
        }
    };

    let mut allowed_ids: Vec<u64> = Vec::with_capacity(allowed.len());
    for a in allowed {
        allowed_ids.push(intern(a.as_str(), &mut ids, &mut next));
    }
    let mut var_ids: Vec<u64> = Vec::with_capacity(vars.len());
    let mut name_of: HashMap<u64, &str> = HashMap::new();
    for v in vars {
        let id = intern(v.as_str(), &mut ids, &mut next);
        name_of.insert(id, v.as_str());
        var_ids.push(id);
    }

    synalog_verified::safety::unbound(&var_ids, &allowed_ids, WILDCARD)
        .into_iter()
        .map(|id| name_of[&id].to_string())
        .collect()
}

/// The positively-bound variables of a rule: those a positive body literal
/// binds, plus a value-function's input arguments (the caller binds those; the
/// returned value still has to be body-bound), and those `given` by the rule
/// around it when the rule is a combine.
fn positive_vars(rule: &Json, given: &HashSet<String>) -> HashSet<String> {
    let mut bound = VarCollector::function_input_vars(rule);
    bound.extend(given.iter().cloned());
    VarCollector::positive_vars_from(rule, bound)
}

/// Check 1: All head variables must be positively bound in the body (range
/// restriction).
fn check_head_vars_bound(rule: &Json, given: &HashSet<String>) -> Vec<SafetyError> {
    if is_fact(rule) {
        return vec![];
    }
    let text = rule_text(rule);
    let head: Vec<String> = VarCollector::head_vars(rule).into_iter().collect();
    unbound_vars(&head, &positive_vars(rule, given))
        .into_iter()
        .map(|var| {
            let hint = unbound_head_hint(rule, &var);
            SafetyError::UnboundHeadVar { rule: text.clone(), var, hint }
        })
        .collect()
}

/// What to write when a combine computes `var` and writes `var` itself.
fn named_again_hint(rule: &Json, var: &str) -> Option<String> {
    VarCollector::is_read_by_its_combine(rule, var).then(|| format!(
        "the braces that compute '{var}' write '{var}' too, which is the same variable: \
         write another name inside them."
    ))
}

/// What to write for a head variable the body does not bind: when a body
/// predicate reads the column of that name into another variable
/// (`Measure(measure: ms)`), that variable; otherwise the ways to bind it.
fn unbound_head_hint(rule: &Json, var: &str) -> String {
    if let Some(hint) = named_again_hint(rule, var) {
        return hint;
    }
    match rule.as_object().get("body").and_then(|body| column_read_into(body, var)) {
        Some(other) => format!(
            "the body reads the column '{var}' into '{other}': write '{var}: {other}' in the head."
        ),
        None => format!(
            "give it a value in the body: {}, or compute it ('{var} == ...').",
            read_into(rule, &var)
        ),
    }
}

/// How to read a column into `var`, shown on the first predicate the body
/// reads: "read a column into it ('Numbers(y:)', or 'Numbers(column: y)')".
fn read_into(rule: &Json, var: &str) -> String {
    let conjuncts = rule
        .as_object()
        .get("body")
        .and_then(|b| b.as_object().get("conjunction"))
        .and_then(|c| c.as_object().get("conjunct"));
    let read = conjuncts.and_then(|cs| {
        cs.as_array().iter().find_map(|c| {
            let name = c.as_object().get("predicate")?.as_object().get("predicate_name")?;
            // A negation is `IsNull(combine ...)`: it reads no row. Nor does an operator (`&&`).
            let name = name.as_str();
            (name != "IsNull" && name.starts_with(char::is_alphabetic)).then(|| name.to_string())
        })
    });
    let p = read.unwrap_or_else(|| "P".to_string());
    format!("read a column into it ('{p}({var}:)', or '{p}(column: {var})')")
}

/// The predicate and column a negated literal reads `var` from, as in
/// `~Done(task: t)`: ("Done", "task").
fn negated_column(rule: &Json, var: &str) -> Option<(String, String)> {
    fn find(json: &Json, var: &str) -> Option<(String, String)> {
        match json {
            Json::Array(items) => items.iter().find_map(|j| find(j, var)),
            Json::Object(obj) => {
                if let (Some(Json::Str(name)), Some(record)) =
                    (obj.get("predicate_name"), obj.get("record"))
                {
                    if name != "IsNull" {
                        let fields = record.as_object().get("field_value");
                        for fv in fields.map(|f| f.as_array().as_slice()).unwrap_or(&[]) {
                            let fv = fv.as_object();
                            let read = fv
                                .get("value")
                                .and_then(|v| v.as_object().get("expression"))
                                .and_then(|e| e.as_object().get("variable"))
                                .map(|v| v.as_object()["var_name"].as_var_name());
                            if read.as_deref() == Some(var) {
                                if let Some(Json::Str(field)) = fv.get("field") {
                                    return Some((name.clone(), field.clone()));
                                }
                            }
                        }
                    }
                }
                obj.values().find_map(|j| find(j, var))
            }
            _ => None,
        }
    }
    find(rule.as_object().get("body")?, var)
}

/// The variable a body predicate reads its column `column` into, when it is
/// another variable than `column`.
fn column_read_into(json: &Json, column: &str) -> Option<String> {
    match json {
        Json::Array(items) => items.iter().find_map(|j| column_read_into(j, column)),
        Json::Object(obj) => {
            if let Some(Json::Str(field)) = obj.get("field") {
                if field == column {
                    let read = obj
                        .get("value")
                        .and_then(|v| v.as_object().get("expression"))
                        .and_then(|e| e.as_object().get("variable"))
                        .map(|v| v.as_object()["var_name"].as_var_name());
                    if let Some(other) = read.filter(|other| other != column) {
                        return Some(other);
                    }
                }
            }
            obj.values().find_map(|j| column_read_into(j, column))
        }
        _ => None,
    }
}

/// Check 2: Safe negation - negated variables must appear positively.
fn check_safe_negation(rule: &Json, given: &HashSet<String>) -> Vec<SafetyError> {
    if is_fact(rule) {
        return vec![];
    }
    let text = rule_text(rule);
    let positive = positive_vars(rule, given);
    let negated: Vec<String> = VarCollector::negated_vars(rule, &positive).into_iter().collect();
    unbound_vars(&negated, &positive)
        .into_iter()
        .map(|var| {
            let hint = match negated_column(rule, &var) {
                Some((predicate, column)) => format!(
                    "give '{var}' a value in a literal that is not negated, or write \
                     '~{predicate}({column}: _)' if the negation does not compare it"
                ),
                None => format!("give '{var}' a value in a literal that is not negated"),
            };
            SafetyError::UnsafeNegation { rule: text.clone(), var, hint }
        })
        .collect()
}

/// Check 3: Safe aggregation - aggregated variables must be bound outside.
fn check_safe_aggregation(rule: &Json, given: &HashSet<String>) -> Vec<SafetyError> {
    if is_fact(rule) {
        return vec![];
    }
    let text = rule_text(rule);
    let agg: Vec<String> = VarCollector::aggregation_vars(rule).into_iter().collect();
    unbound_vars(&agg, &positive_vars(rule, given))
        .into_iter()
        .map(|var| {
            let hint = named_again_hint(rule, &var).unwrap_or_else(|| format!(
                "give '{var}' a value in the body ({}), or aggregate a variable the body gives",
                read_into(rule, &var)
            ));
            SafetyError::UnsafeAggregation { rule: text.clone(), var, hint }
        })
        .collect()
}

/// Check 4: a variable compared in the body (`x > 2`) must get its value from
/// somewhere else in the body: a comparison filters, it does not bind. A head
/// variable left unbound is already reported by check 1, so it is allowed here.
fn check_compared_vars_bound(rule: &Json, given: &HashSet<String>) -> Vec<SafetyError> {
    if is_fact(rule) {
        return vec![];
    }
    let text = rule_text(rule);
    let mut allowed = positive_vars(rule, given);
    allowed.extend(VarCollector::head_vars(rule));
    let mut compared: Vec<String> = VarCollector::compared_vars(rule).into_iter().collect();
    compared.sort();
    unbound_vars(&compared, &allowed)
        .into_iter()
        .map(|var| SafetyError::UnboundComparedVar { rule: text.clone(), var })
        .collect()
}

/// Check 5: a variable whose value a unification reads (`s == x + 1`) must
/// get it from somewhere: a unification gives a value only from bound ones.
/// Reported before check 1: a head variable it was to give a value is
/// unbound because of it.
fn check_read_vars_bound(rule: &Json, given: &HashSet<String>) -> Vec<SafetyError> {
    if is_fact(rule) {
        return vec![];
    }
    let text = rule_text(rule);
    let positive = positive_vars(rule, given);
    let unbound = |vars: HashSet<String>| {
        let mut vars: Vec<String> = vars.into_iter().collect();
        vars.sort();
        unbound_vars(&vars, &positive)
    };
    let (read, targets) = VarCollector::read_vars(rule);
    let mut unread = unbound(read.difference(&targets).cloned().collect());
    if unread.is_empty() {
        // Each would get its value from another, or from itself (`y in [y]`).
        // Those of the head have their own check.
        let of_head = &VarCollector::head_vars(rule) | &VarCollector::aggregation_vars(rule);
        unread = unbound(&targets - &of_head);
    }
    unread.into_iter()
        .map(|var| {
            let hint = named_again_hint(rule, &var)
                .unwrap_or_else(|| format!("give it one with a predicate ('P(column: {var})') or 'in'"));
            SafetyError::UnboundReadVar { rule: text.clone(), var, hint }
        })
        .collect()
}

/// Run all safety checks on a single rule, and on the combines in it.
pub fn check_rule_safety(rule: &Json) -> Vec<SafetyError> {
    check_rule_safety_in(rule, &HashSet::new())
}

/// `check_rule_safety` of a rule inside another, a combine, which `given`
/// variables reach from outside it.
pub fn check_rule_safety_in(rule: &Json, given: &HashSet<String>) -> Vec<SafetyError> {
    // First: what it holds is not bound where the other checks look.
    let mut errors = check_disjunctions_inside(&[rule]);
    errors.extend(check_read_vars_bound(rule, given));
    errors.extend(check_head_vars_bound(rule, given));
    errors.extend(check_compared_vars_bound(rule, given));
    errors.extend(check_safe_negation(rule, given));
    errors.extend(check_safe_aggregation(rule, given));
    if errors.is_empty() {
        let mut given = given.clone();
        given.extend(VarCollector::written_vars(rule));
        for combine in VarCollector::combines(rule) {
            errors.extend(check_rule_safety_in(combine, &given));
        }
    }
    errors
}

/// Run all safety checks on a program's rules.
pub fn check_safety(rules: &[&Json]) -> Vec<SafetyError> {
    let mut errors: Vec<SafetyError> = rules.iter().flat_map(|r| check_rule_safety(r)).collect();
    errors.extend(check_functions_as_conditions(rules));
    errors.extend(check_aggregates_outside(rules));
    errors
}

/// The aggregates: built in, and the program's names for them
/// (`Top2(x) = ArgMaxK(x, 2);`).
const AGGREGATES: &[&str] = &[
    "Sum", "Count", "ExactCount", "Min", "Max", "Avg", "List", "Set", "Array", "StringAgg",
    "Median", "Quantile", "Mode", "SomeValue", "AnyValue", "ArgMax", "ArgMin", "ArgMaxK", "ArgMinK",
];

/// An aggregate called where nothing aggregates: as a plain value
/// (`Q(t: Sum(p)) distinct`) or in a condition (`p == Max(p)`), which SQL
/// refuses (`GROUP BY` or `WHERE` holding an aggregate); and `ArgMaxK` or
/// `ArgMinK` aggregating without the number of values to keep, `Quantile`
/// without its fraction.
fn check_aggregates_outside(rules: &[&Json]) -> Vec<SafetyError> {
    fn call_of(e: &Json) -> Option<(&str, usize)> {
        let c = e.as_object().get("call").filter(|c| c.is_object())?.as_object();
        let name = c.get("predicate_name").filter(|n| n.is_string())?.as_str();
        let n = c.get("record")
            .and_then(|r| r.as_object().get("field_value"))
            .map(|fvs| fvs.as_array().len())
            .unwrap_or(0);
        Some((name, n))
    }
    fn value_of(fv: &Json) -> &Json {
        let val = &fv.as_object()["value"];
        val.as_object().get("expression").unwrap_or(val)
    }
    // The program's names for aggregates: a value-function whose value calls an
    // aggregate is one, transitively. That monotone closure is reachability in
    // the graph of value-calls (head -> the name its value calls) from the
    // built-in aggregate names, computed with the Verus-proved graph kernels
    // (`reachability` + `reaches_any`).
    let mut index: HashMap<String, usize> = HashMap::new();
    let mut names: Vec<String> = Vec::new();
    let intern = |name: &str, index: &mut HashMap<String, usize>, names: &mut Vec<String>| -> usize {
        match index.get(name) {
            Some(&i) => i,
            None => {
                let i = names.len();
                names.push(name.to_string());
                index.insert(name.to_string(), i);
                i
            }
        }
    };
    // The built-in aggregate names are the seeds.
    for a in AGGREGATES {
        intern(a, &mut index, &mut names);
    }
    let mut successors_edges: Vec<(usize, usize)> = Vec::new();
    for rule in rules {
        let head = rule.as_object()["head"].as_object();
        let head_name = head["predicate_name"].as_str();
        let Some(fvs) = head.get("record").and_then(|r| r.as_object().get("field_value")) else { continue };
        for fv in fvs.as_array() {
            let f = &fv.as_object()["field"];
            if f.is_string() && f.as_str() == "synalog_value" {
                if let Some((n, _)) = call_of(value_of(fv)) {
                    let u = intern(head_name, &mut index, &mut names);
                    let w = intern(n, &mut index, &mut names);
                    successors_edges.push((u, w));
                }
            }
        }
    }
    let n = names.len();
    let mut successors: Vec<Vec<usize>> = vec![Vec::new(); n];
    for (u, w) in successors_edges {
        successors[u].push(w);
    }
    let seed: Vec<bool> = names.iter().map(|nm| AGGREGATES.contains(&nm.as_str())).collect();
    let reach = synalog_verified::reachability(&successors);
    let mut aggregates: HashSet<String> = AGGREGATES.iter().map(|s| s.to_string()).collect();
    for i in 0..n {
        if synalog_verified::reaches_any(&successors, &reach, &seed, i) {
            aggregates.insert(names[i].clone());
        }
    }
    fn walk(json: &Json, aggregates: &HashSet<String>, found: &mut Vec<String>) {
        match json {
            Json::Object(o) => {
                if let Some(agg) = o.get("aggregation") {
                    // An aggregation's operator is its aggregate: a K one
                    // needs its count.
                    let e = agg.as_object().get("expression").unwrap_or(agg);
                    if let Some((name, n)) = call_of(e) {
                        if matches!(name, "ArgMaxK" | "ArgMinK" | "Quantile") && n < 2 {
                            found.push(name.to_string());
                        }
                        if let Some(fvs) = e.as_object()["call"].as_object().get("record")
                            .and_then(|r| r.as_object().get("field_value")) {
                            for fv in fvs.as_array() {
                                walk(value_of(fv), aggregates, found);
                            }
                        }
                    }
                    return;
                }
                if let Some((name, _)) = call_of(json) {
                    if aggregates.contains(name) {
                        found.push(name.to_string());
                    }
                }
                for (key, v) in o.iter() {
                    if key != "aggregation" {
                        walk(v, aggregates, found);
                    }
                }
            }
            Json::Array(items) => items.iter().for_each(|i| walk(i, aggregates, found)),
            _ => {}
        }
    }
    let mut errors = Vec::new();
    for rule in rules {
        let head = rule.as_object()["head"].as_object();
        if head["predicate_name"].as_str().starts_with('@') {
            continue;
        }
        let mut found = Vec::new();
        if let Some(fvs) = head.get("record").and_then(|r| r.as_object().get("field_value")) {
            for fv in fvs.as_array() {
                let f = &fv.as_object()["field"];
                // A function's value may be an aggregate: it names one.
                if !(f.is_string() && f.as_str() == "synalog_value") {
                    walk(&fv.as_object()["value"], &aggregates, &mut found);
                }
            }
        }
        if let Some(body) = rule.as_object().get("body") {
            walk(body, &aggregates, &mut found);
        }
        let mut seen = HashSet::new();
        for function in found {
            if seen.insert(function.clone()) {
                errors.push(SafetyError::AggregateOutside { rule: rule_text(rule), function });
            }
        }
    }
    errors
}

/// A disjunction among the conditions of a combine (an aggregate expression,
/// or a negation `~(A | B)`, which is one): the compiler writes each combine
/// as one query and cannot split it into alternatives.
fn check_disjunctions_inside(rules: &[&Json]) -> Vec<SafetyError> {
    fn has_disjunction_in_combine(json: &Json) -> bool {
        match json {
            Json::Object(o) => {
                if let Some(combine) = o.get("combine") {
                    let conjuncts = combine.as_object().get("body")
                        .and_then(|b| b.as_object().get("conjunction"))
                        .and_then(|c| c.as_object().get("conjunct"));
                    if conjuncts.is_some_and(|cs| cs.as_array().iter().any(|c| c.as_object().contains_key("disjunction"))) {
                        return true;
                    }
                }
                o.values().any(has_disjunction_in_combine)
            }
            Json::Array(items) => items.iter().any(has_disjunction_in_combine),
            _ => false,
        }
    }
    rules.iter()
        .filter(|r| has_disjunction_in_combine(r))
        .map(|r| SafetyError::DisjunctionInside { rule: rule_text(r) })
        .collect()
}

/// A function (`F(x) = ...`) written as a condition, `F(x)` in a body: a
/// function has a row for every argument, whatever its value, so the
/// condition holds for every `x`, also where `F(x)` is false. Its value is
/// compared instead (`F(x) == true`).
fn check_functions_as_conditions(rules: &[&Json]) -> Vec<SafetyError> {
    let has_value = |record: &Json| {
        record.as_object().get("field_value").is_some_and(|fvs| {
            fvs.as_array().iter().any(|fv| {
                let field = &fv.as_object()["field"];
                field.is_string() && field.as_str() == "synalog_value"
            })
        })
    };
    // Functions: predicates every rule of which defines a value.
    let mut defines: std::collections::HashMap<String, bool> = std::collections::HashMap::new();
    for rule in rules {
        let head = rule.as_object()["head"].as_object();
        let name = head["predicate_name"].as_str().to_string();
        let value = head.get("record").is_some_and(|r| has_value(r));
        defines.entry(name).and_modify(|all| *all &= value).or_insert(value);
    }
    fn conditions<'a>(json: &'a Json, out: &mut Vec<&'a Json>) {
        match json {
            Json::Object(o) => {
                if let Some(p) = o.get("predicate") {
                    out.push(p);
                }
                for (key, value) in o.iter() {
                    if key != "predicate" {
                        conditions(value, out);
                    }
                }
            }
            Json::Array(items) => items.iter().for_each(|i| conditions(i, out)),
            _ => {}
        }
    }
    let mut errors = Vec::new();
    for rule in rules {
        let Some(body) = rule.as_object().get("body") else { continue };
        let mut found = Vec::new();
        conditions(body, &mut found);
        for p in found {
            let name = p.as_object()["predicate_name"].as_str();
            let is_function = defines.get(name).copied().unwrap_or(false);
            if is_function && !p.as_object().get("record").is_some_and(|r| has_value(r)) {
                errors.push(SafetyError::FunctionAsCondition {
                    rule: rule_text(rule),
                    function: name.to_string(),
                });
            }
        }
    }
    errors
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::parser::parse_file;

    fn parse(code: &str) -> Json {
        parse_file(code, None, &[]).unwrap()
    }

    fn program_safety(code: &str) -> Vec<String> {
        let parsed = parse(code);
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        check_safety(&rules).iter().map(|e| e.to_string()).collect()
    }

    #[test]
    fn test_a_disjunction_inside_a_combine_is_refused() {
        let errors = program_safety("V(x: 1);\nQ(x:) :- V(x:), ~(V(x: 2) | V(x: 3));");
        assert!(errors.iter().any(|e| e.contains("A disjunction inside a negation or a combine")), "{errors:?}");
        let errors = program_safety("V(x: 1);\nQ(t:) :- t == (combine += 1 :- V(x:), (x == 1 | x == 2));");
        assert!(errors.iter().any(|e| e.contains("A disjunction inside")), "{errors:?}");
        // At the top of a body, a disjunction is alternatives of the rule.
        assert!(program_safety("V(x: 1);\nQ(x:) :- V(x:), (x == 1 | x == 2);").is_empty());
    }

    #[test]
    fn test_quantile_and_mode_aggregate_only_as_operators() {
        // Quantile aggregates under a name that gives its fraction.
        let errors = program_safety("V(x: 1);\nQ(p? Quantile= x) distinct :- V(x:);");
        assert!(errors.iter().any(|e| e.contains("Quantile is an aggregate that takes the fraction")), "{errors:?}");
        assert!(program_safety("P90(x) = Quantile(x, 0.9);\nV(x: 1);\nQ(p? P90= x) distinct :- V(x:);").is_empty());
        // Called as a value, both are refused.
        let errors = program_safety("P90(x) = Quantile(x, 0.9);\nV(x: 1);\nQ(p: P90(x)) :- V(x:);");
        assert!(errors.iter().any(|e| e.contains("'P90' is an aggregate")), "{errors:?}");
        let errors = program_safety("V(x: 1);\nQ(m: Mode(x)) :- V(x:);");
        assert!(errors.iter().any(|e| e.contains("'Mode' is an aggregate")), "{errors:?}");
        assert!(program_safety("V(x: 1);\nQ(m? Mode= x) distinct :- V(x:);").is_empty());
    }

    #[test]
    fn test_function_as_a_condition_is_refused() {
        let errors = program_safety("IsEven(x) = (x % 2 == 0);\nV(x: 1);\nE(x:) :- V(x:), IsEven(x);\n");
        assert_eq!(errors.len(), 1, "{:?}", errors);
        assert!(errors[0].contains("'IsEven' is a function"), "{}", errors[0]);
    }

    #[test]
    fn test_function_value_compared_is_safe() {
        let errors = program_safety("IsEven(x) = (x % 2 == 0);\nV(x: 1);\nE(x:) :- V(x:), IsEven(x) == true;\n");
        assert!(errors.is_empty(), "{:?}", errors);
    }

    #[test]
    fn test_fact_is_safe() {
        let parsed = parse("Person(\"Alice\");");
        let rules = parsed.as_object()["rule"].as_array();
        let errors = check_rule_safety(&rules[0]);
        assert!(errors.is_empty());
    }

    #[test]
    fn test_bound_vars_safe() {
        let parsed = parse("Adult(name:) :- Person(name:, age:), age > 18;");
        let rules = parsed.as_object()["rule"].as_array();
        let errors = check_rule_safety(&rules[0]);
        assert!(errors.is_empty());
    }

    #[test]
    fn test_compared_but_unbound_var() {
        let parsed = parse("V(y:) :- y in [1], x > 2;");
        let errors = check_rule_safety(&parsed.as_object()["rule"].as_array()[0]);
        assert_eq!(errors.len(), 1, "{:?}", errors);
        assert!(matches!(&errors[0], SafetyError::UnboundComparedVar { var, .. } if var == "x"));
    }

    #[test]
    fn test_a_variable_taken_from_a_list_that_reads_it_is_unbound() {
        for (body, var) in [
            ("Q(y:) :- y in [y, 1];", "y"),
            ("Q(y:) :- V(x:), y in [x, y];", "y"),
            ("Q(y:) :- y in Range(y);", "y"),
            ("Q(y:) :- y in l, l == [y];", "y"),
            ("Q(t: 1) :- V(x:), y in [y];", "y"),
            ("Q(t: 1) :- V(x:), y == y + 1;", "y"),
            ("Q(x:) :- V(x:), ~(y in [y]);", "y"),
            ("Q(t: Sum{y :- y in [y, 1]}) :- V(x:);", "y"),
            ("Q(l: [z]) :- V(x:);", "z"),
        ] {
            let errors = program_safety(&format!("V(x: 1);\n{body}"));
            assert!(errors.iter().any(|e| e.contains(&format!("'{var}'"))), "{body} {errors:?}");
        }
        for body in [
            "Q(x:) :- V(x:), x in [x, 2];",
            "Q(y:) :- y in [z], z in [1, 2];",
            "Q(x:) :- V(x:), x in List{x + 1 :- x in [0, 5]};",
            "Q(a:) :- {a:} in [{a: 1}];",
            "Q(m: Max{y :- y in List{z + 1 :- z in [x]}}) :- V(x:);",
        ] {
            let errors = program_safety(&format!("V(x: 1);\n{body}"));
            assert!(errors.is_empty(), "{body} {errors:?}");
        }
    }

    #[test]
    fn test_what_is_inside_braces_is_checked() {
        let errors = program_safety("V(x: 1);\nQ(t: Sum{y :- V(x:)});");
        assert!(errors.iter().any(|e| e.contains("Unsafe aggregation: variable 'y'")), "{errors:?}");
        let errors = program_safety("V(x: 1);\nQ(t:) :- t == Sum{x :- V(x:), x > z};");
        assert!(errors.iter().any(|e| e.contains("Unbound variable 'z'")), "{errors:?}");
        // The same name inside the braces is the same variable.
        for rule in ["Q(x:) :- x in List{x + 1 :- x in [1, 2]};", "Q(m: Max{x :- x in List{x + 1 :- x in [1, 2]}});"] {
            let errors = program_safety(rule);
            assert!(errors.iter().any(|e| e.contains("write another name inside them")), "{rule} {errors:?}");
        }
    }

    #[test]
    fn test_a_combine_compared_binds_its_own_variables() {
        let errors = program_safety("V(g: 1, x: 2);\nQ(g:) :- V(g:, x:), x > (combine Avg= w :- V(g:, x: w));");
        assert!(errors.is_empty(), "{:?}", errors);
        let errors = program_safety("V(g: 1, x: 2);\nQ(g:) :- V(g:), (combine Min= x :- V(g:, x:)) > 1;");
        assert!(errors.is_empty(), "{:?}", errors);
    }

    #[test]
    fn test_a_value_read_from_an_unbound_variable_is_refused() {
        // `am_` is bound by nothing: `s` cannot take its value. The read
        // variable is the cause, reported first; `s`, in the head, follows.
        let errors = program_safety("S(a: 1);\nT(s:) :- S(a: am), s == am_ + 1;");
        assert!(errors[0].contains("Unbound variable 'am_': its value is read"), "{errors:?}");
        assert!(errors.iter().all(|e| !e.contains("'am'")), "{errors:?}");
    }

    #[test]
    fn test_an_unbound_head_variable_says_what_to_write() {
        let renamed = program_safety("M(measure: 1);\nC(measure:) :- M(measure: ms);");
        assert!(
            renamed.first().is_some_and(|e| e.contains(
                "the body reads the column 'measure' into 'ms': write 'measure: ms' in the head."
            )),
            "{renamed:?}"
        );
        let missing = program_safety("M(measure: 1);\nC(label:) :- M(measure:);");
        assert!(
            missing.first().is_some_and(|e| e.contains("read a column into it ('M(label:)'")),
            "{missing:?}"
        );
        let negated = program_safety("V(x: 1);\nD(w: 1);\nQ(x:) :- V(x:), ~D(w: y);");
        assert!(
            negated.iter().any(|e| e.contains("or write '~D(w: _)' if the negation does not compare it")),
            "{negated:?}"
        );
        let aggregated = program_safety("V(x: 1);\nQ(s? += y) distinct :- V(x:);");
        assert!(
            aggregated.iter().any(|e| e.contains("give 'y' a value in the body (read a column into it ('V(y:)'")),
            "{aggregated:?}"
        );
    }

    #[test]
    fn test_a_value_read_in_an_if_branch_is_checked() {
        // In the condition, a consequence or the last value: each is read.
        for (code, var) in [
            ("S(a: 1);\nT(p:) :- S(a:), p == (if w > 9 then 1 else 0);", "w"),
            ("S(a: 1);\nT(p:) :- S(a:), p == (if a > 9 then w else 0);", "w"),
            ("S(a: 1);\nT(p:) :- S(a:), p == (if a > 9 then 1 else if a > 3 then 2 else w);", "w"),
        ] {
            let errors = program_safety(code);
            let expected = format!("Unbound variable '{var}': its value is read");
            assert!(errors.first().is_some_and(|e| e.contains(&expected)), "{code}: {errors:?}");
        }
        let bound = "S(a: 1);\nT(p:) :- S(a:), p == (if a > 9 then a else if a > 3 then 2 else 0);";
        assert!(program_safety(bound).is_empty(), "{:?}", program_safety(bound));
    }

    #[test]
    fn test_a_unification_gives_a_value_from_bound_ones_in_any_order() {
        // Chained, written backwards, inside a disjunction reading outer
        // variables, from a combine, a record destructured, a literal: all bound.
        for code in [
            "S(a: 1);\nT(s:) :- t == s - 1, S(a:), s == a + 1;",
            "S(a: 1);\nT(s:) :- S(a:), a + 1 == s;",
            "S(a: 1);\nT(s:) :- S(a:), (s == a + 1 | s == a + 2);",
            "S(a: 1);\nT(n:) :- S(a:), n == (combine += 1 :- S(a: b), b > a);",
            "S(a: 1);\nT(p:) :- S(a:), {p:} == {p: a};",
            "T(k:) :- k == Upper(\"x\");",
        ] {
            assert!(program_safety(code).is_empty(), "{code}: {:?}", program_safety(code));
        }
    }

    #[test]
    fn test_a_negation_gives_a_value_from_variables_bound_outside_it() {
        // `t` takes its value from `o`, bound outside the negation.
        let code = "S(o: 1);\nA(x: 2);\nT(o:) :- S(o:), ~(A(x: t), t == o + 1);";
        assert!(program_safety(code).is_empty(), "{:?}", program_safety(code));
        // Bound nowhere, inside or out, `u` is refused.
        let code = "S(o: 1);\nA(x: 2);\nT(o:) :- S(o:), ~(A(x: t), t == u + 1);";
        assert!(!program_safety(code).is_empty());
    }

    #[test]
    fn test_unbound_on_both_sides_binds_neither() {
        let errors = program_safety("T(x:, y:) :- x == y;");
        assert_eq!(errors.len(), 2, "{errors:?}");
    }

    #[test]
    fn test_compared_and_bound_var() {
        let parsed = parse("V(y:) :- y in [1, 3], y > 2;");
        assert!(check_rule_safety(&parsed.as_object()["rule"].as_array()[0]).is_empty());
    }

    #[test]
    fn test_unbound_head_var() {
        let parsed = parse("Test(x, y) :- Source(x);");
        let rules = parsed.as_object()["rule"].as_array();
        let errors = check_rule_safety(&rules[0]);
        assert!(errors.iter().any(|e| matches!(e, SafetyError::UnboundHeadVar { var, .. } if var == "y")));
    }

    #[test]
    fn test_value_function_with_body_args_are_inputs() {
        // A value-function's argument variables are inputs, not body-bound; the
        // returned value (here bound by `n == x + 1`) is. This must pass.
        let parsed = parse("Inc(x) = n :- n == x + 1;");
        let rules = parsed.as_object()["rule"].as_array();
        assert!(
            check_rule_safety(&rules[0]).is_empty(),
            "value-function input args must count as bound: {:?}",
            check_rule_safety(&rules[0])
        );
    }

    #[test]
    fn test_value_function_multi_arg_with_helper_call() {
        // Mirrors the temporal `DaysInMonth(y, m)` doc helper: multiple inputs,
        // an intermediate var, and a conditional value.
        let parsed = parse(
            "DaysInMonth(y, m) = n :- \
               leap == (if y % 4 == 0 then 1 else 0), \
               n == (if m == 2 then 28 + leap else 31);",
        );
        let rules = parsed.as_object()["rule"].as_array();
        assert!(check_rule_safety(&rules[0]).is_empty());
    }

    #[test]
    fn test_value_function_unbound_return_value_still_flagged() {
        // The fix must not blanket-exempt function heads: a return value that
        // the body never binds is still an error.
        let parsed = parse("Bad(x) = n :- x > 0;");
        let rules = parsed.as_object()["rule"].as_array();
        assert!(
            check_rule_safety(&rules[0])
                .iter()
                .any(|e| matches!(e, SafetyError::UnboundHeadVar { var, .. } if var == "n")),
            "unbound function return value must still be flagged"
        );
    }
}
