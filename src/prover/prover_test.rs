// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

use std::collections::HashMap;

use super::*;
use crate::parser::parse_file;
use crate::verifier::assertion_check;

/// Proofs against databases are in `tests/cli/test_proofs.py`.
fn proof(rules: &str, statement: &str, engine: &str) -> Proof {
    let source = format!("{rules}\n@Assert(P, s: \"{statement}\");\n");
    let parsed = parse_file(&source, None, &[]).unwrap();
    let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
    let translation = assertion_check(&rules, "P", "s").unwrap();
    let parsed = parse_file(&format!("{source}{}\n", translation.rules), None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), engine).unwrap();
    prove(&parsed, &program, &translation, &[], 10.0)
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
        ("@Recursive(P, 3);\nP(x:) :- t(x:);\nP(x: y) :- P(x:), t(x:, y:);", "'P' is recursive"),
        ("@Limit(P, 1);\nP(x:) :- t(x:);", "@Limit(P)"),
    ] {
        let found = proof(rules, "∀ x, P x → x = x", "duckdb");
        assert!(!found.proved);
        assert!(found.detail.as_ref().unwrap().contains(reason), "{:?}", found.detail);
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
