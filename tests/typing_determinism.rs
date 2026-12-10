//! Column types do not depend on hash order: a predicate whose rules give a
//! column a number and a null is typed as a number every time.
use std::collections::HashMap;

use synalog::compiler::universe::SynalogProgram;

#[test]
fn column_types_are_deterministic() {
    let src = "V(g: null, x: 1);\nV(g: null, x: 2);\nV(g: 1, x: 3);\nN(g:, n? += 1) distinct :- V(g:, x:);\n";
    for _ in 0..16 {
        let parsed = synalog::parser::parse_file(src, None, &[]).unwrap();
        let p = SynalogProgram::new_with_engine(&parsed, HashMap::new(), HashMap::new(), Some("psql")).unwrap();
        let v = &p.predicate_types["V"];
        assert_eq!(format!("{:?}", v["g"]), "Number");
        assert_eq!(format!("{:?}", v["x"]), "Number");
    }
}

/// A type error names what does not match, its types and its rule.
#[test]
fn a_type_error_says_what_does_not_match_and_where() {
    let message = |src: &str| {
        let parsed = synalog::parser::parse_file(src, None, &[]).unwrap();
        match SynalogProgram::new_with_engine(&parsed, HashMap::new(), HashMap::new(), Some("duckdb")) {
            Ok(_) => panic!("{src} compiled"),
            Err(e) => e.to_string(),
        }
    };
    let added = message("M(v: 1.0);\nS(x:) :- M(v:), x == v + \"a\";\n");
    assert!(added.contains("in: S(x:) :- M(v:), x == v + \"a\""), "{added}");
    assert!(added.starts_with("[ Error ] Compile: Type mismatch: cannot match number with string: "), "{added}");
    assert!(added.contains("convert one with 'Cast(value, \"TYPE\")'"), "{added}");
    assert!(!added.contains("at (0, 0)"), "{added}");
    let logged = message("M(v: \"a\");\nS(x:) :- M(v:), x == Log(v);\n");
    assert!(logged.contains("in: S(x:) :- M(v:), x == Log(v)"), "{logged}");
    // The same edge at every run: the one an error names does not hang on hash order.
    for _ in 0..16 {
        assert_eq!(message("M(v: \"a\");\nS(x:) :- M(v:), x == Log(v);\n"), logged);
    }
}
