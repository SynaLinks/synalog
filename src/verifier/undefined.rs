// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Undefined predicate reference check.
//!
//! In Synalog a body reference to a name that is not defined anywhere is *not*
//! an error by itself: the compiler silently treats it as an external database
//! table (a "table alias", see `compiler::universe`). That is exactly what makes
//! a misspelled predicate name dangerous — `Custmer(id:)` does not fail to
//! compile, it quietly reads from a phantom `custmer` table and returns nothing.
//!
//! This check flags such references and, when a defined predicate is close
//! enough by edit distance, proposes it ("did you mean ...?").
//!
//! ## What is checked
//!
//! Only *predicate references* (`{"predicate": {...}}` in a body) whose name is
//! written in the predicate convention (an initial uppercase letter). Two kinds
//! of names are deliberately left alone:
//!   * **Lowercase references** — these are raw database tables, referenced by
//!     their database name in the `# Tables` section (`Table(c:) :- table(c:)`).
//!   * **Function calls** (`{"call": {...}}`) — any unknown function name is
//!     emitted as an uppercased SQL function (`Coalesce` → `COALESCE`), so an
//!     undefined call name is a legitimate SQL passthrough, not a typo we can
//!     diagnose.
//!
//! Built-in library predicates (`Today`, `Now`, `Num`, ...) and built-in
//! functions/operators synthesized by desugaring (`IsNull` from negation,
//! `Constraint`, `MagicalEntangle`, ...) are never flagged.

use std::collections::{BTreeSet, HashMap, HashSet};
use std::sync::OnceLock;

use crate::compiler::dialects;
use crate::compiler::expr_translate::ExprTranslator;
use crate::errors::VerifyError;
use crate::parser::Json;

use super::reserved::reserved_predicate_names;

/// Undefined predicate reference error (one per offending name).
#[derive(Debug, Clone)]
pub struct UndefinedError {
    /// The undefined predicate name as written.
    pub predicate: String,
    /// Closest defined name, if one is near enough to be a likely typo.
    pub suggestion: Option<String>,
    /// Source text of the rule the reference appears in.
    pub rule: String,
    /// The name is called as a function (`F(x)` in a value), not referenced
    /// as a predicate.
    pub function: bool,
    /// The function is an aggregation operator (`n? Stddev= x`).
    pub aggregate: bool,
}

impl std::fmt::Display for UndefinedError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}", VerifyError::from(self.clone()))
    }
}

impl std::error::Error for UndefinedError {}

impl From<UndefinedError> for VerifyError {
    fn from(e: UndefinedError) -> Self {
        if e.function {
            return VerifyError::UndefinedFunction {
                function: e.predicate,
                suggestion: e.suggestion,
                rule: e.rule,
                aggregate: e.aggregate,
            };
        }
        VerifyError::UndefinedPredicate {
            predicate: e.predicate,
            suggestion: e.suggestion,
            rule: e.rule,
        }
    }
}

impl From<UndefinedError> for crate::errors::SynalogError {
    fn from(e: UndefinedError) -> Self {
        crate::errors::SynalogError::Verify(e.into())
    }
}

/// Names that must never be flagged: every dialect's built-in functions and
/// operators (`Substr`, `Range`, `IsNull`, `Constraint`, `MagicalEntangle`, …).
/// Unioned over all dialects like the reserved-name check, so a dialect-specific
/// built-in is never mistaken for a user predicate.
///
/// Public because embedders resolve references themselves: a host that stores
/// predicates outside a `.l` file (and so cannot rely on this check) still has
/// to tell a function call apart from a relational reference, and rebuilding
/// the list by hand guarantees it drifts.
pub fn builtin_function_names() -> &'static HashSet<String> {
    static BUILTINS: OnceLock<HashSet<String>> = OnceLock::new();
    BUILTINS.get_or_init(|| {
        let mut names = HashSet::new();
        for engine in dialects::SUPPORTED_ENGINES {
            if let Ok(dialect) = dialects::get(engine) {
                names.extend(ExprTranslator::basis_functions(dialect.as_ref()).iter().cloned());
            }
        }
        names
    })
}

/// True if `name` is written in the predicate convention (initial uppercase
/// ASCII letter). Lowercase names are raw database tables; operator names
/// (`>`, `==`, `++?`, `!`) and annotations (`@OrderBy`) are not predicates.
fn looks_like_predicate(name: &str) -> bool {
    name.chars().next().is_some_and(|c| c.is_ascii_uppercase())
}

/// Collect the names of all predicates defined in this program (every rule head,
/// including those merged in from imports).
pub(super) fn defined_predicates(rules: &[&Json]) -> HashSet<String> {
    let mut defined = HashSet::new();
    for rule in rules {
        let name = rule.as_object()["head"].as_object()["predicate_name"].as_str();
        if name == "@Make" {
            // `D := F(...)` defines D.
            defined.extend(super::assertions::made_predicate(rule));
        } else if !name.starts_with('@') {
            defined.insert(name.to_string());
        }
    }
    defined
}

/// Levenshtein edit distance between two strings, computed over characters.
fn levenshtein(a: &str, b: &str) -> usize {
    let a: Vec<char> = a.chars().collect();
    let b: Vec<char> = b.chars().collect();
    if a.is_empty() {
        return b.len();
    }
    if b.is_empty() {
        return a.len();
    }
    // Single-row DP: prev[j] is the distance for the previous `a` prefix.
    let mut prev: Vec<usize> = (0..=b.len()).collect();
    for (i, &ca) in a.iter().enumerate() {
        let mut diag = prev[0]; // prev[j-1] before it is overwritten
        prev[0] = i + 1;
        for (j, &cb) in b.iter().enumerate() {
            let cost = if ca == cb { 0 } else { 1 };
            let candidate = (prev[j] + 1).min(prev[j + 1] + 1).min(diag + cost);
            diag = prev[j + 1];
            prev[j + 1] = candidate;
        }
    }
    prev[b.len()]
}

/// Find the closest candidate to `name` within a length-scaled threshold.
/// Longer names tolerate more typos; very short names require an exact-ish match.
pub(super) fn closest_match<'a>(name: &str, candidates: &'a HashSet<String>) -> Option<&'a String> {
    let max_dist = (name.chars().count() / 3).max(1);
    let mut best: Option<(&String, usize)> = None;
    // An operator (`=`, `+`) is no name to propose.
    let candidates: Vec<&'a String> = candidates
        .iter()
        .filter(|c| c.starts_with(|ch: char| ch.is_alphabetic()))
        .collect();
    for cand in candidates.iter().copied() {
        let dist = levenshtein(name, cand);
        if dist == 0 || dist > max_dist {
            continue;
        }
        if best.is_none_or(|(_, b)| dist < b) {
            best = Some((cand, dist));
        }
    }
    // A shortened name ('Stddev' for 'StddevPop'): the shortest it begins.
    let lower = name.to_lowercase();
    best.map(|(c, _)| c).or_else(|| {
        candidates
            .into_iter()
            .filter(|c| name.chars().count() >= 4 && c.to_lowercase().starts_with(&lower) && *c != name)
            .min_by_key(|c| (c.chars().count(), (*c).clone()))
    })
}

/// Run the undefined-reference check over all rules.
pub fn check_undefined(rules: &[&Json]) -> Vec<UndefinedError> {
    let defined = defined_predicates(rules);
    let builtins = builtin_function_names();
    let reserved = reserved_predicate_names();

    // Candidates we are willing to suggest: predicates the user could reference
    // in predicate position — their own definitions and built-in library
    // predicates (`Today`, `Now`, `Num`, ...). Plain SQL functions are excluded;
    // suggesting `SUBSTR` for a relational typo would be noise.
    let mut pred_candidates = defined.clone();
    pred_candidates.extend(reserved.iter().cloned());
    // For a function call, suggest a documented function too.
    let mut fn_candidates = defined.clone();
    fn_candidates.extend(documented_functions().iter().map(|s| s.to_string()));
    // For an aggregation operator, suggest a documented aggregate.
    let mut aggregate_candidates = defined.clone();
    aggregate_candidates.extend(
        crate::errors::AGGREGATION_OPERATORS
            .iter()
            .map(|op| op.trim_end_matches('=').to_string())
            .filter(|name| looks_like_predicate(name)),
    );

    // The predicate-like references to settle, first occurrence only, in the
    // order they appear (a rule's body references before its value calls): each
    // is undefined unless the program, the built-ins or the reserved names
    // provide it. Which are missing is the Verus-proved
    // `synalog_verified::membership::absent`.
    let mut seen = HashSet::new();
    // (name, defining rule text, whether it was a value call, whether an
    // aggregation operator).
    let mut refs_to_check: Vec<(String, String, bool, bool)> = Vec::new();
    for rule in rules {
        let rule_txt = rule_text(rule);
        let head_is_annotation = rule.as_object()["head"].as_object()["predicate_name"]
            .as_str()
            .starts_with('@');

        // The body's references, and those of a combine in a non-annotation head.
        let mut refs = BTreeSet::new();
        if let Some(body) = rule.as_object().get("body") {
            collect_body_refs(body, &mut refs);
        }
        if !head_is_annotation {
            if let Some(record) = rule.as_object()["head"].as_object().get("record") {
                collect_expr_refs(record, &mut refs);
            }
        }
        for name in refs {
            if looks_like_predicate(&name) && seen.insert(name.clone()) {
                refs_to_check.push((name, rule_txt.clone(), false, false));
            }
        }

        // A function called in a value (`Left(s, 2)`) that nothing defines
        // compiles to a read of a table of that name: never what was meant.
        if head_is_annotation {
            continue;
        }
        let mut calls = BTreeSet::new();
        collect_named(rule, "call", &mut calls);
        let mut operators = BTreeSet::new();
        collect_aggregation_operators(rule, &mut operators);
        for name in calls {
            // A lowercase name is a table where rows are read, never in a value:
            // `upper(s)` is a mistyped function.
            let is_function = name.starts_with(|c: char| c.is_ascii_alphabetic());
            if is_function && seen.insert(name.clone()) {
                let aggregate = operators.contains(&name);
                refs_to_check.push((name, rule_txt.clone(), true, aggregate));
            }
        }
        // A predicate named as a value (`L == x`) that nothing defines is a
        // mistyped variable: it compiles to the string 'predicate_name:L'.
        let mut values = BTreeSet::new();
        collect_named(rule, "the_predicate", &mut values);
        for name in values {
            if looks_like_predicate(&name) && seen.insert(name.clone()) {
                refs_to_check.push((name, rule_txt.clone(), false, false));
            }
        }
    }

    // Intern names to u64 symbols: the allowed names (defined, built-in,
    // reserved) and the references to check share one id per name, so the
    // kernel's membership test matches string equality.
    let mut ids: HashMap<&str, u64> = HashMap::new();
    let mut next: u64 = 0;
    let mut allowed_ids: Vec<u64> = Vec::new();
    for name in defined.iter().chain(builtins.iter()).chain(reserved.iter()) {
        let id = match ids.get(name.as_str()) {
            Some(&id) => id,
            None => {
                let id = next;
                next += 1;
                ids.insert(name.as_str(), id);
                id
            }
        };
        allowed_ids.push(id);
    }
    let mut ref_ids: Vec<u64> = Vec::with_capacity(refs_to_check.len());
    let mut index_of: HashMap<u64, usize> = HashMap::new();
    for (idx, (name, _, _, _)) in refs_to_check.iter().enumerate() {
        let id = match ids.get(name.as_str()) {
            Some(&id) => id,
            None => {
                let id = next;
                next += 1;
                ids.insert(name.as_str(), id);
                id
            }
        };
        index_of.insert(id, idx);
        ref_ids.push(id);
    }

    let mut errors = Vec::new();
    for id in synalog_verified::membership::absent(&ref_ids, &allowed_ids) {
        let (name, rule_txt, is_function, is_aggregate) = &refs_to_check[index_of[&id]];
        let candidates = match (is_aggregate, is_function) {
            (true, _) => &aggregate_candidates,
            (false, true) => &fn_candidates,
            (false, false) => &pred_candidates,
        };
        // The same name in another case (`to_string`, `upper`), else the closest.
        let plain = name.replace('_', "");
        let suggestion = defined
            .iter()
            .chain(builtins.iter())
            .find(|c| *is_function && c.eq_ignore_ascii_case(&plain))
            .or_else(|| closest_match(name, candidates))
            .cloned();
        errors.push(UndefinedError {
            predicate: name.clone(),
            suggestion,
            rule: rule_txt.clone(),
            function: *is_function,
            aggregate: *is_aggregate,
        });
    }

    errors
}

/// Every table the program reads but does not define whose name is not a
/// table name (`` `(SELECT 1)` ``, `` `t; DROP TABLE t` ``): the compiler
/// refuses it, as it never writes such text into SQL.
pub fn check_table_names(rules: &[&Json]) -> Vec<super::SqlExprError> {
    let defined = defined_predicates(rules);
    let builtins = builtin_function_names();
    let reserved = reserved_predicate_names();
    let mut errors = Vec::new();
    let mut seen = HashSet::new();
    for rule in rules {
        let mut refs = BTreeSet::new();
        if let Some(body) = rule.as_object().get("body") {
            collect_body_refs(body, &mut refs);
        }
        if let Some(record) = rule.as_object()["head"].as_object().get("record") {
            collect_expr_refs(record, &mut refs);
        }
        for name in refs {
            if defined.contains(&name)
                || builtins.contains(&name)
                || reserved.contains(&name)
                || crate::compiler::universe::is_table_name(&name)
                || !seen.insert(name.clone())
            {
                continue;
            }
            let predicate = rule.as_object()["head"].as_object()["predicate_name"].as_str().to_string();
            errors.push(super::SqlExprError { predicate, table: Some(name) });
        }
    }
    errors
}

/// A database table read outside its declaration.
#[derive(Debug, Clone)]
pub struct TableReadError {
    /// The table as written (`orders`, `` `public.Order Items` ``).
    pub table: String,
    /// The predicate that declares it, when the program has one.
    pub declared_as: Option<String>,
    /// Source text of the rule that reads it.
    pub rule: String,
}

impl std::fmt::Display for TableReadError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{}", VerifyError::from(self.clone()))
    }
}

impl From<TableReadError> for VerifyError {
    fn from(e: TableReadError) -> Self {
        VerifyError::TableOutsideDeclaration { table: e.table, declared_as: e.declared_as, rule: e.rule }
    }
}

/// The database table a rule declares: the one its body is, alone
/// (`GroundTruth(npi:, scheme:) :- ground_truth(npi:, scheme:)`).
pub(super) fn declared_table(rule: &Json, is_table: &dyn Fn(&str) -> bool) -> Option<String> {
    let conjuncts = rule.as_object().get("body")?.as_object().get("conjunction")?.as_object().get("conjunct")?.as_array();
    let [only] = conjuncts.as_slice() else { return None };
    let name = only.as_object().get("predicate")?.as_object()["predicate_name"].as_str();
    is_table(name).then(|| name.to_string())
}

/// Whether a name is a database table's: see [`check_table_reads`].
pub(super) fn table_names(rules: &[&Json]) -> impl Fn(&str) -> bool {
    let defined = defined_predicates(rules);
    let builtins = builtin_function_names();
    let reserved = reserved_predicate_names();
    move |name| {
        !looks_like_predicate(name) && !defined.contains(name) && !builtins.contains(name) && !reserved.contains(name)
    }
}

/// Every database table read outside its declaration. A table is declared
/// once, by a rule whose body is that table alone, and the rest of the program
/// reads the predicate it declares: read anywhere else (`~excluded(npi:)`, a
/// join on `orders(...)`), it bypasses the predicate the program knows it by.
/// A table is a name the program does not define that is not a predicate's
/// (lowercase, or quoted: `` `public.Order Items` ``); a capitalized unknown
/// name is `check_undefined`'s.
pub fn check_table_reads(rules: &[&Json]) -> Vec<TableReadError> {
    let is_table = table_names(rules);
    let mut declared_as = HashMap::new();
    for rule in rules {
        if let Some(table) = declared_table(rule, &is_table) {
            let head = rule.as_object()["head"].as_object()["predicate_name"].as_str().to_string();
            declared_as.entry(table).or_insert(head);
        }
    }
    let mut errors = Vec::new();
    let mut seen = HashSet::new();
    for rule in rules {
        if declared_table(rule, &is_table).is_some() {
            continue;
        }
        let mut refs = BTreeSet::new();
        if let Some(body) = rule.as_object().get("body") {
            collect_body_refs(body, &mut refs);
        }
        if let Some(record) = rule.as_object()["head"].as_object().get("record") {
            collect_expr_refs(record, &mut refs);
        }
        for table in refs.into_iter().filter(|name| is_table(name)) {
            if seen.insert(table.clone()) {
                let declared_as = declared_as.get(&table).cloned();
                errors.push(TableReadError { table, declared_as, rule: rule_text(rule) });
            }
        }
    }
    errors
}

/// The functions the language reference documents, suggested for a misspelled
/// call.
fn documented_functions() -> &'static [&'static str] {
    &["Substr", "Length", "Upper", "Lower", "Split", "Join", "Like", "Format", "Size", "Element",
      "ArrayConcat", "Range", "ToInt64", "ToFloat64", "ToString", "IsNull", "Coalesce", "Round",
      "Abs", "Greatest", "Least", "Floor", "Ceil", "Sqrt", "Pow", "Exp", "Log", "Replace", "Trim",
      "Levenshtein", "JaroWinkler"]
}

/// The names anywhere in `json` under `key`: called as functions (`"call"`) or
/// written as values (`"the_predicate"`, `L` in `L == x`).
pub(crate) fn collect_named(json: &Json, key: &str, out: &mut BTreeSet<String>) {
    match json {
        Json::Object(o) => {
            if let Some(call) = o.get(key) {
                if let Some(name) = call.as_object().get("predicate_name").filter(|n| n.is_string()) {
                    out.insert(name.as_str().to_string());
                }
            }
            for v in o.values() {
                collect_named(v, key, out);
            }
        }
        Json::Array(items) => items.iter().for_each(|i| collect_named(i, key, out)),
        _ => {}
    }
}

/// The aggregation operators anywhere in `json`: the function an aggregation
/// calls (`Max` of `n? Max= x`, or of `(combine Max= x :- ...)`), not the
/// functions of its argument.
fn collect_aggregation_operators(json: &Json, out: &mut BTreeSet<String>) {
    match json {
        Json::Object(o) => {
            let operator = o
                .get("aggregation")
                .filter(|a| a.is_object())
                .and_then(|a| a.as_object().get("expression"))
                .and_then(|e| e.as_object().get("call"))
                .and_then(|c| c.as_object().get("predicate_name"))
                .filter(|n| n.is_string());
            if let Some(name) = operator {
                out.insert(name.as_str().to_string());
            }
            for v in o.values() {
                collect_aggregation_operators(v, out);
            }
        }
        Json::Array(items) => items.iter().for_each(|i| collect_aggregation_operators(i, out)),
        _ => {}
    }
}

/// Source text of a rule for error context.
pub(super) fn rule_text(rule: &Json) -> String {
    rule.as_object()
        .get("full_text")
        .map(|j| j.as_str().to_string())
        .unwrap_or_else(|| "<unknown>".to_string())
}

/// Collect predicate-reference names from a rule body. Mirrors the body walk in
/// `arity`/`recursion`: descends into conjunctions, disjunction branches, and
/// the bodies of aggregating `combine` subqueries. Function `call` names are
/// intentionally not collected.
pub(super) fn collect_body_refs(body: &Json, out: &mut BTreeSet<String>) {
    let obj = body.as_object();
    if let Some(conj) = obj.get("conjunction") {
        if let Some(conjuncts) = conj.as_object().get("conjunct") {
            for c in conjuncts.as_array() {
                collect_conjunct_refs(c, out);
            }
        }
    }
}

fn collect_conjunct_refs(conjunct: &Json, out: &mut BTreeSet<String>) {
    let obj = conjunct.as_object();

    if let Some(pred) = obj.get("predicate") {
        let name = pred.as_object()["predicate_name"].as_str();
        out.insert(name.to_string());
        // A negation `~P(...)` is `IsNull(combine ...)`: P is in the argument.
        collect_expr_refs(pred, out);
        return;
    }

    if let Some(disj) = obj.get("disjunction") {
        if let Some(branches) = disj.as_object().get("disjunct") {
            for branch in branches.as_array() {
                collect_body_refs(branch, out);
            }
        }
    }

    if let Some(unif) = obj.get("unification") {
        let u = unif.as_object();
        if let Some(rhs) = u.get("right_hand_side") {
            collect_expr_refs(rhs, out);
        }
        if let Some(lhs) = u.get("left_hand_side") {
            collect_expr_refs(lhs, out);
        }
    }
}

/// Descend into expressions only far enough to reach predicate references that
/// live inside aggregating `combine` subqueries. Plain `call` function names are
/// not collected (they are SQL passthroughs, not relational references).
pub(super) fn collect_expr_refs(expr: &Json, out: &mut BTreeSet<String>) {
    match expr {
        Json::Object(obj) => {
            if let Some(combine) = obj.get("combine") {
                if let Some(body) = combine.as_object().get("body") {
                    collect_body_refs(body, out);
                }
                return;
            }
            for (_, value) in obj.iter() {
                collect_expr_refs(value, out);
            }
        }
        Json::Array(items) => items.iter().for_each(|item| collect_expr_refs(item, out)),
        _ => {}
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::parser::parse_file;

    fn parse(code: &str) -> Json {
        parse_file(code, None, &[]).unwrap()
    }

    fn check(code: &str) -> Vec<UndefinedError> {
        let parsed = parse(code);
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        check_undefined(&rules)
    }

    #[test]
    fn test_an_unknown_aggregation_operator_lists_the_operators() {
        let errors = check("P(x: 1);\nQ(n? Stddev= x) distinct :- P(x:);");
        assert_eq!(errors.len(), 1, "{:?}", errors);
        assert!(errors[0].aggregate);
        let message = errors[0].to_string();
        assert!(message.starts_with("Undefined aggregation operator 'Stddev='"), "{message}");
        // A name the operator starts with is proposed.
        assert!(message.contains("did you mean 'StddevPop='?"), "{message}");
        assert!(message.contains("The aggregation operators are: +=, ++=, Count=,"), "{message}");
        // An argument's function is no operator.
        let errors = check("P(x: 1);\nQ(n? Max= Lenght(x)) distinct :- P(x:);");
        assert!(!errors[0].aggregate, "{:?}", errors);
        // A near name is proposed as an operator.
        let errors = check("P(x: 1);\nQ(n? Medain= x) distinct :- P(x:);");
        assert!(errors[0].to_string().contains("did you mean 'Median='?"), "{}", errors[0]);
    }

    #[test]
    fn test_the_listed_aggregation_operators_are_built_in() {
        for op in crate::errors::AGGREGATION_OPERATORS.iter().filter(|op| op.starts_with(|c: char| c.is_ascii_uppercase())) {
            let name = op.trim_end_matches('=');
            assert!(
                builtin_function_names().contains(name) || reserved_predicate_names().contains(name),
                "{name} is not a built-in"
            );
        }
    }

    #[test]
    fn test_functor_result_is_defined() {
        let errors = check(
            r#"
            Src(x: 0);
            Doubled(y: 2 * x) :- Src(x:);
            Base(x: 1);
            D := Doubled(Src: Base);
            T(y:) :- D(y:);
        "#,
        );
        assert!(errors.is_empty(), "{:?}", errors);
    }

    #[test]
    fn test_defined_reference_ok() {
        let errors = check(
            r#"
            Customer(id:, name:) :- customers(id:, name:);
            Greeting(id:, name:) :- Customer(id:, name:);
        "#,
        );
        assert!(errors.is_empty(), "{:?}", errors);
    }

    #[test]
    fn test_lowercase_table_not_flagged() {
        // The raw db table `customers` in the Tables section is not a predicate.
        let errors = check(r#"Customer(id:, name:) :- customers(id:, name:);"#);
        assert!(errors.is_empty(), "{:?}", errors);
    }

    fn table_reads(code: &str) -> Vec<String> {
        let parsed = parse(code);
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        check_table_reads(&rules).iter().map(|e| e.to_string()).collect()
    }

    #[test]
    fn test_tables_read_through_their_declaration_pass() {
        let errors = table_reads(
            r#"
            GroundTruth(npi:, scheme:) :- ground_truth(npi:, scheme:);
            OrderItems(id:) :- `public.Order Items`(Id: id);
            Listed(npi:) :- providers(npi:);
            Listed(npi:) :- archived_providers(npi:);
            Unlisted(npi:) :- Listed(npi:), ~GroundTruth(npi:), OrderItems(id: npi);
        "#,
        );
        assert!(errors.is_empty(), "{:?}", errors);
    }

    #[test]
    fn test_table_read_outside_its_declaration() {
        let errors = table_reads(
            r#"
            GroundTruth(npi:, scheme:) :- ground_truth(npi:, scheme:);
            Unlisted(npi:) :- providers(npi:), ~ground_truth(npi:), npi > 0;
        "#,
        );
        assert_eq!(errors.len(), 2, "{:?}", errors);
        assert!(errors[0].starts_with("'ground_truth' is a database table: read it through 'GroundTruth'"), "{}", errors[0]);
        assert!(errors[1].starts_with("'providers' is a database table: read it through a predicate that declares it"), "{}", errors[1]);
    }

    #[test]
    fn test_a_filtered_table_is_not_a_declaration() {
        let errors = table_reads(r#"Active(id:) :- `public.Customers`(id:, active:), active == true;"#);
        assert_eq!(errors.len(), 1, "{:?}", errors);
        assert!(errors[0].contains("`public.Customers`"), "{}", errors[0]);
    }

    #[test]
    fn test_undefined_with_suggestion() {
        let errors = check(
            r#"
            Customer(id:, name:) :- customers(id:, name:);
            Greeting(id:) :- Custmer(id:);
        "#,
        );
        assert_eq!(errors.len(), 1, "{:?}", errors);
        assert_eq!(errors[0].predicate, "Custmer");
        assert_eq!(errors[0].suggestion.as_deref(), Some("Customer"));
    }

    #[test]
    fn test_undefined_without_suggestion() {
        let errors = check(
            r#"
            Customer(id:, name:) :- customers(id:, name:);
            Greeting(id:) :- Zzzqxw(id:);
        "#,
        );
        assert_eq!(errors.len(), 1, "{:?}", errors);
        assert_eq!(errors[0].predicate, "Zzzqxw");
        assert_eq!(errors[0].suggestion, None);
    }

    #[test]
    fn test_a_capitalized_value_nothing_defines_is_undefined() {
        // `L` is a predicate name, not a variable: compiled, it is a string.
        let errors = check("S(a: 1);\nT(s:) :- S(a:), L == a * 2.0, s == L;");
        assert_eq!(errors.len(), 1, "{:?}", errors);
        assert_eq!(errors[0].predicate, "L");
        assert!(!errors[0].function);
    }

    #[test]
    fn test_builtin_not_flagged() {
        // Today/Now and built-in functions are not undefined.
        let errors = check(
            r#"
            Recent(id:, created_at:) :-
              orders(id:, created_at:),
              Today(date:),
              Substr(ToString(created_at), 1, 7) == Substr(date, 1, 7);
        "#,
        );
        assert!(errors.is_empty(), "{:?}", errors);
    }

    #[test]
    fn test_reference_inside_aggregate() {
        let errors = check(
            r#"
            Sale(id:, amount:) :- sales(id:, amount:);
            Total(total? += amount) distinct :- Saale(amount:);
        "#,
        );
        assert_eq!(errors.len(), 1, "{:?}", errors);
        assert_eq!(errors[0].predicate, "Saale");
        assert_eq!(errors[0].suggestion.as_deref(), Some("Sale"));
    }

    #[test]
    fn test_dedup_per_name() {
        let errors = check(
            r#"
            Customer(id:) :- customers(id:);
            A(id:) :- Custmer(id:);
            B(id:) :- Custmer(id:);
        "#,
        );
        assert_eq!(errors.len(), 1, "{:?}", errors);
    }

    #[test]
    fn test_reference_inside_negation() {
        let errors = check("Node(x:) :- x in [1];\nSink(x:) :- Node(x:), ~Edeg(a: x);");
        assert_eq!(errors.len(), 1);
        assert_eq!(errors[0].predicate, "Edeg");
    }

    #[test]
    fn test_an_operator_is_never_proposed_for_a_name() {
        let errors = check("A(x:) :- B(x:);");
        assert!(errors.iter().all(|e| e.suggestion.as_deref() != Some("=")), "{:?}", errors);
    }

    #[test]
    fn test_levenshtein() {
        assert_eq!(levenshtein("Customer", "Custmer"), 1);
        assert_eq!(levenshtein("Sale", "Saale"), 1);
        assert_eq!(levenshtein("abc", "abc"), 0);
        assert_eq!(levenshtein("", "abc"), 3);
        assert_eq!(levenshtein("kitten", "sitting"), 3);
    }

    /// The exported list is what embedders resolve references against, so the
    /// string-manipulation built-ins a rule reaches for must be in it.
    #[test]
    fn test_builtin_function_names_exported() {
        let builtins = builtin_function_names();
        for name in ["Substr", "ToString", "Like", "Upper", "Length", "IsNull"] {
            assert!(builtins.contains(name), "{name} missing from built-in functions");
        }
        // Predicates are a different namespace: they belong to the reserved
        // list, and mixing the two would let a program redefine `Today`.
        assert!(!builtins.contains("Customer"));
    }

    /// A call to a built-in is not a relational reference — the regression
    /// behind hosts reporting `Substr` as an unknown predicate.
    #[test]
    fn test_builtin_calls_are_not_references() {
        let errors = check(
            r#"
            Sale(id:, day:) :- sales(id:, created_at:), day == Substr(ToString(created_at), 1, 10);
            Invoice(id:) :- sales(id:, subject:), Like(subject, "Facture%") == true;
        "#,
        );
        assert!(errors.is_empty(), "{errors:?}");
    }
}
