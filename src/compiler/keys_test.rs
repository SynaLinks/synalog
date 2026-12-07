// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

use std::collections::{HashMap, HashSet};

use crate::compiler::universe::SynalogProgram;

fn program(source: &str) -> SynalogProgram {
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    SynalogProgram::new(&parsed, HashMap::new(), HashMap::new()).unwrap()
}

const PAYMENTS: &str = r#"
    @Engine("duckdb");
    @Key(Payments, "ref");
    Payments(ref:, amount:) :- payments(ref:, amount:);
"#;

fn sql(rules: &str, name: &str) -> String {
    program(&format!("{}{}", PAYMENTS, rules)).formatted_predicate_sql(name).unwrap()
}

fn keys(rules: &str, name: &str) -> Vec<Vec<String>> {
    program(&format!("{}{}", PAYMENTS, rules)).keys_of(name, &mut HashSet::new())
}

#[test]
fn a_distinct_rule_keeping_a_key_removes_no_duplicates() {
    let rules = "Payment(ref:, amount:) distinct :- Payments(ref:, amount:), amount > 0;";
    assert!(!sql(rules, "Payment").contains("GROUP BY"), "{}", sql(rules, "Payment"));
    assert_eq!(keys(rules, "Payment"), vec![vec!["ref".to_string()]]);
}

#[test]
fn a_renamed_key_column_is_still_the_key() {
    let rules = "Payment(id: r, amount:) distinct :- Payments(ref: r, amount:);";
    assert!(!sql(rules, "Payment").contains("GROUP BY"));
    assert_eq!(keys(rules, "Payment"), vec![vec!["id".to_string()]]);
}

#[test]
fn a_key_is_inherited_through_rules() {
    let rules = "Payment(ref:, amount:) distinct :- Payments(ref:, amount:);
                 Big(ref:) distinct :- Payment(ref:, amount:), amount > 100;";
    assert!(!sql(rules, "Big").contains("GROUP BY"), "{}", sql(rules, "Big"));
}

#[test]
fn duplicates_are_removed_where_a_key_does_not_hold() {
    for (rules, name) in [
        // the key column is left out
        ("Amount(amount:) distinct :- Payments(amount:);", "Amount"),
        // a join: one payment may meet several rows
        ("Pair(ref:, other:) distinct :- Payments(ref:), Payments(ref: other);", "Pair"),
        // an unnested list: a row per element
        ("Tag(ref:, t:) distinct :- Payments(ref:), t in [1, 2];", "Tag"),
        // no key declared
        ("Plain(ref:) distinct :- payments(ref:);", "Plain"),
    ] {
        assert!(sql(rules, name).contains("GROUP BY"), "{}: {}", name, sql(rules, name));
        assert!(keys(rules, name).is_empty(), "{}", name);
    }
}

#[test]
fn an_aggregation_keeps_its_group_by() {
    let rules = "Total(ref:, n? += 1) distinct :- Payments(ref:);";
    assert!(sql(rules, "Total").contains("GROUP BY"));
}

#[test]
fn a_recursion_infers_no_key() {
    let source = r#"
        @Engine("duckdb");
        Edge(a:, b:) :- edges(a:, b:);
        Reach(a:, b:) distinct :- Edge(a:, b:);
        Reach(a:, b:) distinct :- Reach(a:, b: c), Edge(a: c, b:);
    "#;
    assert!(program(source).keys_of("Reach", &mut HashSet::new()).is_empty());
}

/// The rules synalog writes for a recursion name their variables by number.
#[test]
fn rules_with_numbered_variables_compile() {
    let source = r#"
        @Engine("psql");
        Edge(1, 2);
        Edge(2, 3);
        DirectPath(a, b) :- Edge(a, b);
        @OrderBy(Test, "src", "dst");
        Test(src: a, dst: b) :- DirectPath(a, b);
    "#;
    program(source).formatted_predicate_sql("Test").unwrap();
}

#[test]
fn a_key_names_columns_the_predicate_has() {
    for (source, problem) in [
        ("@Key(T, \"nope\"); T(a:) :- t(a:);", "has no column 'nope'"),
        ("@Key(T); T(a:) :- t(a:);", "name the columns of the key"),
        ("@Key(T, \"a\", \"a\"); T(a:) :- t(a:);", "is named twice"),
    ] {
        let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
        let errors = crate::verifier::validate(&parsed);
        let text = format!("{:?}", errors);
        assert!(text.contains(problem), "{}: {}", source, text);
    }
}
