// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

use std::collections::HashMap;

use super::*;
use crate::parser::parse_file;
use crate::verifier::{assertion_check, assertions_beside};

const ENGINES: &[&str] = &["duckdb", "sqlite", "psql", "mysql", "clickhouse", "trino", "presto", "databricks", "bigquery"];

/// Proofs against databases are in `tests/cli/test_proofs.py`.
fn proof(rules: &str, statement: &str, engine: &str) -> Proof {
    proof_with(rules, &[("P", statement)], engine)
}

/// Of the first statement, each of a predicate, the others beside it.
fn proof_with(rules: &str, statements: &[(&str, &str)], engine: &str) -> Proof {
    let asserts: String = statements.iter().enumerate().map(|(i, (p, s))| format!("@Assert({p}, s{i}: '{s}');\n")).collect();
    let source = format!("{rules}\n{asserts}");
    let parsed = parse_file(&source, None, &[]).unwrap();
    let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
    let goal = assertion_check(&rules, statements[0].0, "s0").unwrap();
    let beside: Vec<Beside> = assertions_beside(&rules, statements[0].0, "s0")
        .into_iter()
        .map(|(predicate, name, axiom)| Beside { translation: assertion_check(&rules, &predicate, &name).unwrap(), axiom })
        .collect();
    let checks: String = beside.iter().map(|b| &b.translation).chain([&goal]).map(|t| format!("{}\n", t.rules)).collect();
    let parsed = parse_file(&format!("{source}{checks}"), None, &[]).unwrap();
    let build = |parsed: &Json| SynalogProgram::new(parsed, HashMap::new(), HashMap::new(), engine).map_err(|e| e.to_string());
    prove(&parsed, &build, &goal, &beside, 10.0)
}

#[test]
fn a_proof_says_what_it_assumes() {
    for engine in ENGINES {
        let found = proof("P(x:) :- t(x:), x > 1;", "∀ x, P x → x > 0", engine);
        let said = if Dialect::of(engine).nan_apart { "t.x holds numbers, no floats" } else { "t.x holds numbers" };
        let assumed = Assumed { said: said.into(), kind: "number", columns: vec![("t".into(), "x".into())] };
        assert_eq!(found, Proof { proved: true, assuming: vec![assumed], ..Proof::default() });
    }
}

#[test]
fn a_null_is_not_equal_to_itself() {
    let found = proof("P(x:) :- t(x:);", "∀ x, P x → ∃ y, P y ∧ y = x", "duckdb");
    assert!(!found.proved);
    assert!(found.detail.unwrap().contains("x = null"));
}

#[test]
fn what_is_not_followed_is_not_proved() {
    for (rules, reason) in [
        ("P(x: a / 2) :- t(a:);", "'a / 2' is not followed"),
        // The first step has no row, or a null one: a formula does not tell.
        ("@Recursive(P, 3);\nP(x? Max= x) distinct :- t(x:);\nP(x? Max= x) distinct :- P(x:);", "'P' is recursive and aggregates all its rows"),
        ("P := R(T: U);\nU(x:) :- u(x:);\nT(x:) :- t(x:);\n@Recursive(R, 3);\nR(x:) :- T(x:);\nR(x: y) :- R(x:), t(x:, y:);", "'P' is made by a functor"),
        ("@Recursive(R, 3);\nR(x:) :- t(x:);\nR(x: y) :- R(x:), t(x:, y:);\n@Limit(P, 1);\nP(x:) :- R(x:);", "@Limit(P)"),
        ("@Limit(P, 1);\nP(x:) :- t(x:);", "@Limit(P)"),
        ("P(x:) :- t(x:, ..rest);", "name the columns it needs instead"),
        ("P(x:) :- t(s:), x in Split(s, \",\");", "the elements of a list it computes"),
        ("P(x:) :- x in [9007199254740993, 1.5];", "a list holds a whole number that a float does not keep"),
        ("P(x:) :- t(x:), x > 0.12345678901234567;", "has more digits than every engine keeps"),
        ("P(x: ToInt64(x)) :- t(x:), ToInt64(x) > 1e-25;", "has more digits than every engine keeps"),
    ] {
        for engine in ENGINES {
            let found = proof(rules, "∀ x, P x → x = x", engine);
            assert!(!found.proved);
            assert!(found.detail.as_ref().unwrap().contains(reason), "{:?}", found.detail);
        }
    }
    let one_column = proof("P(x:, y: 1) :- t(x:);\nP(x:) :- t(x:);", "∀ x y, P x y → x > 0", "duckdb");
    assert!(one_column.detail.unwrap().contains("the rules of 'P' do not all give 'y'"));
}

#[test]
fn a_counterexample_shows_its_values() {
    for (rules, statement, shown) in [
        ("P(x:) :- t(x:), x in [\"a\\nb\", \"c\"];", "∀ x, P x → x = \"c\"", r#"x = "a\\nb""#),
        ("P(x: a > 1) :- t(a:);", "∀ x, P x → x = true", "x = false"),
        ("P(x:) :- t(x:), x == 1.5;", "∀ x, P x → x = 2", "x = 1.5"),
        ("P(x: a + 1) :- t(a:), a == 6;", "∀ x, P x → x = 2", "x = 7"),
        ("P(x:) :- t(x:), x is null;", "∀ x, P x → ∃ y, P y ∧ y = x", "x = null"),
    ] {
        let detail = proof(rules, statement, "duckdb").detail.unwrap();
        assert!(detail.starts_with(&format!("the rules allow a counterexample, for example with {shown}:")), "{detail}");
    }
}

#[test]
fn a_counterexample_that_may_not_exist_says_so() {
    let of_aggregate = "P(x:) :- t(x:);\nM(m? Max= x) distinct :- P(x:);";
    for (rules, statement, partly) in [
        (of_aggregate, "∀ x m, P x → M m → x ≤ m", "of an aggregate, a proof knows"),
        ("P(x: ToInt64(a)) :- t(a:), a == 2;", "∀ x, P x → x = 2", "of 'ToInt64', a proof knows"),
    ] {
        let detail = proof(rules, statement, "duckdb").detail.unwrap();
        assert!(detail.contains("there may be none") && detail.contains(partly), "{detail}");
    }
}

#[test]
fn a_text_of_any_characters_is_followed() {
    let rules = "P(x:) :- t(x:), x in [\"a\0b\", \"c\"];";
    assert!(proof(rules, "∀ x, P x → x ≠ \"d\"", "duckdb").proved);
}

/// Of values only compared, so of any type: whether that type, and its
/// collation, are as the proof takes them, only the data tells.
#[test]
fn values_that_are_compared_are_assumed_to_compare_as_they_are() {
    let rules = "O(c:) :- t(c:);\nP(c:, n? Count= 1) distinct :- O(c:);";
    for engine in ENGINES {
        let found = proof(rules, "∀ c n, P c n → O c", engine);
        assert_eq!((found.proved, found.assuming.len()), (false, 0), "a null is in no O");
        let found = proof(&rules.replace("O(c:) :- t(c:)", "O(c:) :- t(c:), c is not null"), "∀ c n, P c n → O c", engine);
        assert!(found.proved && found.assuming[0].said.starts_with("t.c holds values without a collation"), "{found:?}");
        assert_eq!(found.assuming[0].kind, "value");
    }
}

#[test]
fn a_declared_type_is_not_assumed_again() {
    let declared = "T(x:) :- t(x:), x ~ Float;\nP(x:) :- T(x:), x > 1;";
    for engine in ENGINES {
        let found = proof(declared, "∀ x, P x → x > 0", engine);
        let assumed = Assumed { said: "t.x holds numbers".into(), kind: "number", columns: vec![("t".into(), "x".into())] };
        assert_eq!(found, Proof { proved: true, assuming: vec![assumed], ..Proof::default() });
    }
}

#[test]
fn a_required_column_has_no_null() {
    let rules = |declared: &str| format!("T(x:) :- t(x:), x ~ {declared};\nP(x:) :- T(x:);");
    let found = proof(&rules("Required(Int)"), "∀ x, P x → ∃ y, P y ∧ y = x", "duckdb");
    assert!(found.proved, "{:?}", found.detail);
    assert!(found.assuming.iter().any(|a| a.said == "t.x is never null" && a.kind == "required"));
    assert!(!proof(&rules("Int"), "∀ x, P x → ∃ y, P y ∧ y = x", "duckdb").proved);
}

const PAIRS: &str = "Edge(x:, y:) :- t(x:, y:), x < y;
@Recursive(P, 20);
P(x:, y:) distinct :- Edge(x:, y:);
P(x:, y: z) distinct :- P(x:, y:), Edge(x: y, y: z);";

#[test]
fn what_every_step_keeps_is_proved() {
    let ordered = ("P", "∀ x y, P x y → x < y");
    let acyclic = ("P", "∀ x, ¬ P x x");
    let wrong = ("P", "∀ x y, P x y → x > 3");
    let transitive = ("P", "∀ x y z, P x y → P y z → P x z");
    let apart = "@Recursive(P, 5);\nP(x:) distinct :- x in [0];\nP(x: y + 1) distinct :- Q(x: y);\nQ(x: y + 1) distinct :- P(x: y);";
    let greatest = "@Recursive(P, 5);\nP(x:, y:) distinct :- x in [1], y in [1];\nP(x:, y: y + 1) distinct :- P(x:, y:);
N(x:, m? Max= y) distinct :- P(x:, y:);";
    let total = format!("{PAIRS}\nN(x:, n? Count= y) distinct :- P(x:, y:);");
    for (rules, statements, proved) in [
        (PAIRS, vec![ordered], true),
        // A step may break it, unless every pair is ordered: proved along, and
        // what is not true beside them says nothing.
        (PAIRS, vec![acyclic], false),
        (PAIRS, vec![acyclic, ordered], true),
        (PAIRS, vec![acyclic, wrong, transitive, ordered], true),
        (PAIRS, vec![wrong, ordered], false),
        // A recursion cut short is not transitive.
        (PAIRS, vec![transitive, ordered], false),
        // Each predicate of a recursion needs what is said of the other.
        (apart, vec![("P", "∀ x, P x → x ≥ 0"), ("Q", "∀ x, Q x → x ≥ 0")], true),
        (apart, vec![("P", "∀ x, P x → x ≥ 0")], false),
        (apart, vec![("P", "∀ x, P x → x ≤ 3"), ("Q", "∀ x, Q x → x ≤ 3")], false),
        // There may be no first row.
        ("@Recursive(P, 5);\nP(x:) distinct :- t(x:);\nP(x: y + 1) distinct :- P(x: y);", vec![("P", "∃ x, P x")], false),
        // What is computed of a recursion changes at each step.
        (greatest, vec![("N", "∀ x m, N x m → m ≤ 1"), ("P", "∀ x y, P x y → x = 1"), ("P", "∃ x y, P x y")], false),
        (&total, vec![("N", "∀ x n, N x n → n > 0")], true),
        (&total, vec![("N", "∀ x n, N x n → n ≤ 1")], false),
        // A rule's result may be past 64 bits.
        ("@Recursive(P, 9);\nP(x:) distinct :- x in [1];\nP(x: y * 2) distinct :- P(x: y);",
            vec![("P", "∀ x, P x → x ≤ 9223372036854775807")], false),
    ] {
        for engine in ENGINES {
            let found = proof_with(rules, &statements, engine);
            assert_eq!(found.proved, proved, "{engine}: {statements:?} of\n{rules}\n{:?}", found.detail);
            assert!(found.given.is_empty() && !found.detail.unwrap_or_default().contains("before_"));
        }
    }
}

/// Z3 stopped in the middle of a polynomial used memory it had freed, which the
/// `z3-src` of Cargo.toml corrects. Steps, unlike seconds, stop it at the same
/// places on each run: without the correction, this crashes the tests.
#[test]
fn stopping_z3_anywhere_does_not_corrupt_memory() {
    let cubes = "
        (declare-fun f (Int) Int) (declare-fun g (Int) Int) (declare-fun h (Int) Int)
        (assert (exists ((x Int) (y Int) (z Int)) (let ((a (f x)) (b (g y)) (c (h z)))
            (and (< 0 a 999) (< 0 b 999) (< 0 c 999) (= (+ (* a a a) (* b b b)) (* c c c))))))";
    for steps in (2000..6000).step_by(20) {
        let solver = z3::Solver::new();
        let mut params = z3::Params::new();
        params.set_u32("rlimit", steps);
        solver.set_params(&params).unwrap();
        solver.load_smtlib2(cubes).unwrap();
        assert_eq!(solver.check(), z3::SatResult::Unknown, "{steps} steps are enough to answer: lower them");
    }
}
