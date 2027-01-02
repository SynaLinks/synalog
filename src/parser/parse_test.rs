// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

use crate::parser::json::Json;
use crate::parser::parse::*;
use crate::parser::span::SpanString;

// ====== Literal parsing ======

#[test]
fn test_parse_number() {
    let s = SpanString::new("42".to_string());
    let result = parse_number(&s).unwrap();
    assert_eq!(result.as_object()["number"], Json::Str("42".to_string()));
}

#[test]
fn test_parse_number_float() {
    let s = SpanString::new("3.14".to_string());
    let result = parse_number(&s).unwrap();
    assert_eq!(result.as_object()["number"], Json::Str("3.14".to_string()));
}

#[test]
fn test_parse_number_negative() {
    let s = SpanString::new("-7".to_string());
    let result = parse_number(&s).unwrap();
    assert_eq!(result.as_object()["number"], Json::Str("-7".to_string()));
}

#[test]
fn test_parse_string_double_quotes() {
    let s = SpanString::new("\"hello\"".to_string());
    let result = parse_string(&s).unwrap();
    assert!(result.as_object().contains_key("the_string"));
}

#[test]
fn test_parse_string_single_quotes() {
    let s = SpanString::new("'hello'".to_string());
    let result = parse_string(&s).unwrap();
    assert!(result.as_object().contains_key("the_string"));
}

#[test]
fn test_parse_string_triple_quotes() {
    let s = SpanString::new("\"\"\"multi\nline\"\"\"".to_string());
    let result = parse_string(&s).unwrap();
    assert!(result.as_object().contains_key("the_string"));
}

#[test]
fn test_parse_boolean_true() {
    let s = SpanString::new("true".to_string());
    let result = parse_boolean(&s).unwrap();
    assert_eq!(result.as_object()["the_bool"], Json::Str("true".to_string()));
}

#[test]
fn test_parse_boolean_false() {
    let s = SpanString::new("false".to_string());
    let result = parse_boolean(&s).unwrap();
    assert_eq!(result.as_object()["the_bool"], Json::Str("false".to_string()));
}

#[test]
fn test_parse_null() {
    let s = SpanString::new("null".to_string());
    let result = parse_null(&s).unwrap();
    assert_eq!(result.as_object()["the_null"], Json::Str("null".to_string()));
}

// ====== Variable parsing ======

#[test]
fn test_parse_variable() {
    let s = SpanString::new("my_var".to_string());
    let result = parse_variable(&s).unwrap().unwrap();
    assert_eq!(result.as_object()["var_name"], Json::Str("my_var".to_string()));
}

#[test]
fn test_parse_variable_rejects_uppercase() {
    let s = SpanString::new("MyVar".to_string());
    assert!(parse_variable(&s).unwrap().is_none());
}

#[test]
fn test_parse_variable_rejects_x_prefix() {
    let s = SpanString::new("x_internal".to_string());
    assert!(parse_variable(&s).is_err());
}

#[test]
fn test_parse_variable_underscore_start() {
    let s = SpanString::new("_private".to_string());
    let result = parse_variable(&s).unwrap().unwrap();
    assert_eq!(result.as_object()["var_name"], Json::Str("_private".to_string()));
}

// ====== Predicate literal parsing ======

#[test]
fn test_parse_predicate_literal() {
    let s = SpanString::new("MyPredicate".to_string());
    let result = parse_predicate_literal(&s).unwrap();
    assert_eq!(result.as_object()["predicate_name"], Json::Str("MyPredicate".to_string()));
}

#[test]
fn test_parse_predicate_literal_rejects_lowercase() {
    let s = SpanString::new("myPredicate".to_string());
    assert!(parse_predicate_literal(&s).is_none());
}

#[test]
fn test_parse_predicate_literal_nil() {
    let s = SpanString::new("nil".to_string());
    let result = parse_predicate_literal(&s).unwrap();
    assert_eq!(result.as_object()["predicate_name"], Json::Str("nil".to_string()));
}

// ====== Expression parsing ======

#[test]
fn test_parse_expression_number() {
    let s = SpanString::new("42".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("literal"));
    assert!(result.as_object().contains_key("expression_heritage"));
}

#[test]
fn test_parse_expression_variable() {
    let s = SpanString::new("my_var".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("variable"));
}

#[test]
fn test_parse_expression_string() {
    let s = SpanString::new("\"hello world\"".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("literal"));
}

#[test]
fn test_parse_expression_call() {
    let s = SpanString::new("Foo(x)".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("call"));
    let call = result.as_object()["call"].as_object();
    assert_eq!(call["predicate_name"], Json::Str("Foo".to_string()));
}

#[test]
fn test_parse_expression_infix_plus() {
    let s = SpanString::new("a + b".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("call"));
    let call = result.as_object()["call"].as_object();
    assert_eq!(call["predicate_name"], Json::Str("+".to_string()));
}

#[test]
fn test_parse_expression_unary_minus_of_a_call() {
    let s = SpanString::new("-Log(x)".to_string());
    let result = parse_expression(&s).unwrap();
    let call = result.as_object()["call"].as_object();
    assert_eq!(call["predicate_name"], Json::Str("-".to_string()));
    let operand = &call["record"].as_object()["field_value"].as_array()[0];
    let inner = operand.as_object()["value"].as_object()["expression"].as_object()["call"].as_object();
    assert_eq!(inner["predicate_name"], Json::Str("Log".to_string()));
}

#[test]
fn test_parse_expression_infix_multiply() {
    let s = SpanString::new("a * b".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("call"));
    let call = result.as_object()["call"].as_object();
    assert_eq!(call["predicate_name"], Json::Str("*".to_string()));
}

#[test]
fn test_parse_expression_list() {
    let s = SpanString::new("[1, 2, 3]".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("literal"));
    let lit = result.as_object()["literal"].as_object();
    assert!(lit.contains_key("the_list"));
}

#[test]
fn test_parse_expression_record() {
    let s = SpanString::new("{name: x, age: y}".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("record"));
}

#[test]
fn test_parse_expression_if_then_else() {
    let s = SpanString::new("if x > 0 then 1 else 0".to_string());
    let result = parse_expression(&s).unwrap();
    assert!(result.as_object().contains_key("implication"));
}

// ====== Call parsing ======

#[test]
fn test_parse_call_simple() {
    let s = SpanString::new("Foo(a, b)".to_string());
    let result = parse_call(&s, false).unwrap().unwrap();
    assert_eq!(result.as_object()["predicate_name"], Json::Str("Foo".to_string()));
    let fvs = result.as_object()["record"].as_object()["field_value"].as_array();
    assert_eq!(fvs.len(), 2);
}

#[test]
fn test_parse_call_named_args() {
    let s = SpanString::new("Foo(name: x, age: y)".to_string());
    let result = parse_call(&s, false).unwrap().unwrap();
    let fvs = result.as_object()["record"].as_object()["field_value"].as_array();
    assert_eq!(fvs.len(), 2);
    assert_eq!(fvs[0].as_object()["field"], Json::Str("name".to_string()));
    assert_eq!(fvs[1].as_object()["field"], Json::Str("age".to_string()));
}

#[test]
fn test_parse_call_imperative() {
    let s = SpanString::new("@Limit(T, 10)".to_string());
    let result = parse_call(&s, false).unwrap().unwrap();
    assert_eq!(result.as_object()["predicate_name"], Json::Str("@Limit".to_string()));
}

#[test]
fn test_parse_call_empty_args() {
    let s = SpanString::new("Foo()".to_string());
    let result = parse_call(&s, false).unwrap().unwrap();
    let fvs = result.as_object()["record"].as_object()["field_value"].as_array();
    assert!(fvs.is_empty());
}

#[test]
fn test_parse_call_shorthand_named() {
    let s = SpanString::new("Foo(name:, age:)".to_string());
    let result = parse_call(&s, false).unwrap().unwrap();
    let fvs = result.as_object()["record"].as_object()["field_value"].as_array();
    assert_eq!(fvs.len(), 2);
    assert_eq!(fvs[0].as_object()["field"], Json::Str("name".to_string()));
}

// ====== Proposition parsing ======

#[test]
fn test_parse_proposition_predicate() {
    let s = SpanString::new("Foo(x)".to_string());
    let result = parse_proposition(&s).unwrap();
    assert!(result.as_object().contains_key("predicate"));
}

#[test]
fn test_parse_proposition_conjunction() {
    let s = SpanString::new("Foo(x), Bar(y)".to_string());
    let result = parse_proposition(&s).unwrap();
    assert!(result.as_object().contains_key("conjunction"));
    let conj = result.as_object()["conjunction"].as_object()["conjunct"].as_array();
    assert_eq!(conj.len(), 2);
}

#[test]
fn test_parse_proposition_disjunction() {
    let s = SpanString::new("Foo(x) | Bar(y)".to_string());
    let result = parse_proposition(&s).unwrap();
    assert!(result.as_object().contains_key("disjunction"));
}

#[test]
fn test_parse_proposition_unification() {
    let s = SpanString::new("x == 42".to_string());
    let result = parse_proposition(&s).unwrap();
    assert!(result.as_object().contains_key("unification"));
}

#[test]
fn test_parse_proposition_negation() {
    let s = SpanString::new("~Foo(x)".to_string());
    let result = parse_proposition(&s).unwrap();
    assert!(result.as_object().contains_key("predicate"));
    let pred = result.as_object()["predicate"].as_object();
    assert_eq!(pred["predicate_name"], Json::Str("IsNull".to_string()));
}

#[test]
fn test_parse_proposition_inclusion() {
    let s = SpanString::new("x in [1, 2, 3]".to_string());
    let result = parse_proposition(&s).unwrap();
    assert!(result.as_object().contains_key("inclusion"));
}

#[test]
fn test_parse_proposition_infix_comparison() {
    let s = SpanString::new("x > 10".to_string());
    let result = parse_proposition(&s).unwrap();
    assert!(result.as_object().contains_key("predicate"));
    let pred = result.as_object()["predicate"].as_object();
    assert_eq!(pred["predicate_name"], Json::Str(">".to_string()));
}

// ====== Rule parsing ======

#[test]
fn test_parse_rule_fact() {
    let s = SpanString::new("Parent(name: \"Alice\")".to_string());
    let result = parse_rule(&s).unwrap();
    assert!(result.as_object().contains_key("head"));
    assert!(!result.as_object().contains_key("body"));
    assert_eq!(
        result.as_object()["head"].as_object()["predicate_name"],
        Json::Str("Parent".to_string())
    );
}

#[test]
fn test_parse_rule_with_body() {
    let s = SpanString::new("Grandparent(x, z) :- Parent(x, y), Parent(y, z)".to_string());
    let result = parse_rule(&s).unwrap();
    assert!(result.as_object().contains_key("head"));
    assert!(result.as_object().contains_key("body"));
}

#[test]
fn test_parse_rule_distinct() {
    let s = SpanString::new("Count(type:, n? += 1) distinct :- Item(type:)".to_string());
    let result = parse_rule(&s).unwrap();
    assert_eq!(result.as_object()["distinct_denoted"], Json::Bool(true));
}

#[test]
fn test_parse_rule_imperative() {
    let s = SpanString::new("@Limit(T, 10)".to_string());
    let result = parse_rule(&s).unwrap();
    assert_eq!(
        result.as_object()["head"].as_object()["predicate_name"],
        Json::Str("@Limit".to_string())
    );
}

#[test]
fn test_parse_rule_with_assignment() {
    let s = SpanString::new("Square(x) = x * x".to_string());
    let result = parse_rule(&s).unwrap();
    let fvs = result.as_object()["head"].as_object()["record"].as_object()["field_value"].as_array();
    assert!(fvs.len() >= 2);
    let last = fvs.last().unwrap().as_object();
    assert_eq!(last["field"], Json::Str("synalog_value".to_string()));
}

#[test]
fn test_parse_rule_full_text_preserved() {
    let s = SpanString::new("Foo(x) :- Bar(x)".to_string());
    let result = parse_rule(&s).unwrap();
    assert!(result.as_object().contains_key("full_text"));
}

// ====== ParseFile tests ======

#[test]
fn test_parse_file_empty() {
    let result = parse_file("", None, &[]).unwrap();
    assert!(result.as_object()["rule"].as_array().is_empty());
}

#[test]
fn test_parse_file_single_fact() {
    let result = parse_file("Person(name: \"Alice\");", None, &[]).unwrap();
    let rules = result.as_object()["rule"].as_array();
    assert_eq!(rules.len(), 1);
    assert_eq!(
        rules[0].as_object()["head"].as_object()["predicate_name"],
        Json::Str("Person".to_string())
    );
}

#[test]
fn test_parse_file_multiple_facts() {
    let program = r#"
        Person(name: "Alice", age: 30);
        Person(name: "Bob", age: 25);
    "#;
    let result = parse_file(program, None, &[]).unwrap();
    assert_eq!(result.as_object()["rule"].as_array().len(), 2);
}

#[test]
fn test_parse_file_rule_with_body() {
    let program = r#"
        Parent(parent: "Alice", child: "Bob");
        Parent(parent: "Bob", child: "Carol");
        Grandparent(grandparent:, grandchild:) :-
            Parent(parent: grandparent, child: middle),
            Parent(parent: middle, child: grandchild);
    "#;
    let result = parse_file(program, None, &[]).unwrap();
    let rules = result.as_object()["rule"].as_array();
    assert_eq!(rules.len(), 3);
    assert!(rules[2].as_object().contains_key("body"));
}

#[test]
fn test_parse_file_with_comments() {
    let program = r#"
        # This is a comment
        Person(name: "Alice"); # inline comment
        /* block comment */
        Person(name: "Bob");
    "#;
    let result = parse_file(program, None, &[]).unwrap();
    assert_eq!(result.as_object()["rule"].as_array().len(), 2);
}

#[test]
fn test_parse_file_imperative() {
    let program = r#"
        @Limit(Person, 10);
        Person(name: "Alice");
    "#;
    let result = parse_file(program, None, &[]).unwrap();
    let rules = result.as_object()["rule"].as_array();
    assert_eq!(rules.len(), 2);
    assert_eq!(
        rules[0].as_object()["head"].as_object()["predicate_name"],
        Json::Str("@Limit".to_string())
    );
}

#[test]
fn test_parse_file_aggregation() {
    let program = "Count(type:, n? += 1) distinct :- Item(type:);";
    let result = parse_file(program, None, &[]).unwrap();
    assert_eq!(result.as_object()["rule"].as_array().len(), 1);
}

#[test]
fn test_parse_file_disjunction_rewrite() {
    let program = "A(x) :- B(x) | C(x);";
    let result = parse_file(program, None, &[]).unwrap();
    // Disjunction should be rewritten into 2 rules
    assert_eq!(result.as_object()["rule"].as_array().len(), 2);
}

#[test]
fn test_parse_file_negation() {
    let program = "InterestingBird(x) :- Bird(x), CanSing(x), ~CanFly(x);";
    let result = parse_file(program, None, &[]).unwrap();
    assert_eq!(result.as_object()["rule"].as_array().len(), 1);
}

#[test]
fn test_parse_file_functor() {
    let program = "G := F(A: C, B: D);";
    let result = parse_file(program, None, &[]).unwrap();
    let rules = result.as_object()["rule"].as_array();
    assert_eq!(rules.len(), 1);
    assert_eq!(
        rules[0].as_object()["head"].as_object()["predicate_name"],
        Json::Str("@Make".to_string())
    );
}

#[test]
fn test_parse_file_record_literal() {
    let program = "Book(title: \"1984\", info: {author: \"Orwell\", year: 1949});";
    let result = parse_file(program, None, &[]).unwrap();
    assert_eq!(result.as_object()["rule"].as_array().len(), 1);
}

#[test]
fn test_parse_file_if_then_else() {
    let program = "Category(x) = if x > 100 then \"big\" else \"small\";";
    let result = parse_file(program, None, &[]).unwrap();
    assert_eq!(result.as_object()["rule"].as_array().len(), 1);
}

#[test]
fn test_parse_file_output_structure() {
    let result = parse_file("Foo(x: 1);", None, &[]).unwrap();
    let obj = result.as_object();
    assert!(obj.contains_key("rule"));
    assert!(obj.contains_key("imported_predicates"));
    assert!(obj.contains_key("predicates_prefix"));
    assert!(obj.contains_key("file_name"));
    assert_eq!(obj["file_name"], Json::Str("main".to_string()));
    assert_eq!(obj["predicates_prefix"], Json::Str(String::new()));
}

// ====== Error handling ======

#[test]
fn test_unmatched_paren_error() {
    assert!(parse_file("Foo(x;", None, &[]).is_err());
}

#[test]
fn test_too_many_colons_error() {
    assert!(parse_file("A(x) :- B(x) :- C(x);", None, &[]).is_err());
}

#[test]
fn test_positional_after_named_error() {
    let s = SpanString::new("Foo(name: x, y)".to_string());
    let message = parse_call(&s, false).unwrap_err().message;
    // The argument is named: the highlight is lost where errors are text.
    assert!(message.contains("Positional argument 'y'"), "{message}");
    assert!(message.contains("name it ('y:')"), "{message}");
    let s = SpanString::new("Foo(name: x, 1 + y)".to_string());
    let message = parse_call(&s, false).unwrap_err().message;
    assert!(message.contains("name it ('field: 1 + y')"), "{message}");
}

// ====== Front matter ======

#[test]
fn test_parse_file_with_front_matter() {
    let body = "Person(name: \"Alice\");\nAdult(name:) :- Person(name:);\n";
    let with = format!("---\ndescription: People\nkeywords: [people, demo]\n---\n{body}");
    let plain = parse_file(body, None, &[]).unwrap();
    let parsed = parse_file(&with, None, &[]).unwrap();
    let names = |j: &crate::parser::json::Json| -> Vec<String> {
        j.as_object()["rule"].as_array().iter()
            .map(|r| r.as_object()["head"].as_object()["predicate_name"].as_str().to_string())
            .collect()
    };
    assert_eq!(names(&parsed), names(&plain));
}

#[test]
fn test_parse_file_unclosed_front_matter_is_an_error() {
    let err = parse_file("---\ndescription: oops\nA(x: 1);\n", None, &[]).unwrap_err();
    assert!(err.message.contains("never closed"), "{}", err.message);
}

#[test]
fn test_imported_module_with_front_matter() {
    let root = std::env::temp_dir().join(format!("synalog_fm_{}", std::process::id()));
    std::fs::create_dir_all(root.join("concepts")).unwrap();
    std::fs::write(
        root.join("concepts").join("people.l"),
        "---\ndescription: Everyone we know\n---\nPerson(name: \"Alice\");\n",
    )
    .unwrap();
    let main = "---\nkeywords: [demo]\n---\nimport concepts.people.Person;\nKnown(name:) :- Person(name:);\n";
    let roots = vec![root.to_string_lossy().to_string()];
    let parsed = parse_file(main, None, &roots);
    std::fs::remove_dir_all(&root).ok();
    let parsed = parsed.unwrap();
    assert!(!parsed.as_object()["rule"].as_array().is_empty());
}

#[test]
fn test_parse_file_invalid_front_matter_yaml_is_an_error() {
    let err = parse_file("---\ndescription: ok\nkeywords: [a, b\n---\nA(x: 1);\n", None, &[]).unwrap_err();
    assert!(err.message.starts_with("Invalid front matter YAML:"), "{}", err.message);
}

#[test]
fn test_front_matter_name_must_be_defined_by_the_file() {
    // The named predicate, beside a helper: fine.
    let ok = "---\nname: Adult\n---\nPerson(name: \"Alice\", age: 40);\nAdult(name:) :- Person(name:, age:), age >= 18;\n";
    assert!(parse_file(ok, None, &[]).is_ok());
    // A name the file does not define is an error, naming what it defines.
    let err = parse_file("---\nname: Adults\n---\nPerson(name: \"Alice\");\nAdult(name:) :- Person(name:);\n", None, &[])
        .unwrap_err();
    assert!(err.message.contains("Front matter names 'Adults'"), "{}", err.message);
    assert!(err.message.contains("Adult, Person"), "{}", err.message);
    // No name: nothing to check.
    assert!(parse_file("---\ndescription: x\n---\nA(x: 1);\n", None, &[]).is_ok());
}

#[test]
fn test_front_matter_name_can_be_a_functor_result() {
    let src = "---\nname: Big\n---\nN(x:) :- x in [1, 200];\nSmall(x:) :- N(x:), x < 100;\n\
               Total(t? += x) distinct :- Small(x:);\nLarge(x:) :- N(x:), x >= 100;\nBig := Total(Small: Large);\n";
    assert!(parse_file(src, None, &[]).is_ok());
}

#[test]
fn test_front_matter_name_of_an_imported_module_is_checked_too() {
    let root = std::env::temp_dir().join(format!("synalog_fm_name_{}", std::process::id()));
    std::fs::create_dir_all(root.join("concepts")).unwrap();
    std::fs::write(root.join("concepts").join("people.l"), "---\nname: Persons\n---\nPerson(name: \"Alice\");\n").unwrap();
    let roots = vec![root.to_string_lossy().to_string()];
    let err = parse_file("import concepts.people.Person;\nKnown(name:) :- Person(name:);\n", None, &roots);
    std::fs::remove_dir_all(&root).ok();
    assert!(err.unwrap_err().message.contains("Front matter names 'Persons'"));
}

#[test]
fn test_keyword_inside_an_underscored_name_is_not_a_keyword() {
    // `distinct` and `in` split a rule only as whole words; `_` is part of a
    // word, so these names stay names.
    for source in [
        "Foo_distinct_ends(x:) distinct :- x in [1, 2];",
        "Foo_distinct_ends(x:) :- x in [1, 2];",
        "Is_in_stock(x:) :- x in [1, 2];",
        "A(x:) :- Is_in_stock(x:), stock_in == 1, stock_in == x;",
    ] {
        let parsed = parse_file(source, None, &[]);
        assert!(parsed.is_ok(), "{source}: {:?}", parsed.err().map(|e| e.message));
    }
    // The keyword itself still splits.
    let parsed = parse_file("Distinct(x:) distinct :- x in [1, 2];", None, &[]).unwrap();
    let rule = &parsed.as_object()["rule"].as_array()[0];
    assert!(rule.as_object().get("distinct_denoted").is_some());
}

#[test]
fn test_rename_in_statement_renames_whole_identifiers_only() {
    let (out, n) = super::rename_in_statement(
        "∀ x, Numbers x → NumbersBis x ∧ x ≠ \"Numbers\"",
        "Numbers",
        "Lib_Numbers",
    );
    assert_eq!(out, "∀ x, Lib_Numbers x → NumbersBis x ∧ x ≠ \"Numbers\"");
    assert_eq!(n, 1);
}


#[test]
fn test_a_function_value_may_compare() {
    // The value follows the head's first `=`: the `=` of `>=`, `<=`, `==` and
    // `!=` in the value belong to the value.
    for source in [
        "F(x) = if x >= 4 then 1 else 2;",
        "F(x) = if x <= 4 then 1 else 2;",
        "F(x) = if x == 4 then 1 else 2;",
        "F(x) = if x != 4 then 1 else 2;",
        "F(x) = x >= 4;",
        "C(n? += if x >= 4 then 1 else 0) distinct :- x in [3, 5];",
        "M(m? Max= if x != 4 then x else 0) distinct :- x in [3, 4];",
    ] {
        let parsed = parse_file(source, None, &[]);
        assert!(parsed.is_ok(), "{source}: {:?}", parsed.err().map(|e| e.message));
    }
    let parsed = parse_file("F(x) = x >= 4;", None, &[]).unwrap();
    let head = &parsed.as_object()["rule"].as_array()[0].as_object()["head"];
    let value = &head.as_object()["record"].as_object()["field_value"].as_array()[1];
    let call = &value.as_object()["value"].as_object()["expression"].as_object()["call"];
    assert_eq!(call.as_object()["predicate_name"].as_str(), ">=");
    // A comparison in a body is not a combine.
    let parsed = parse_file("V(x: 1);\nQ(x:) :- V(x:), x + 1 == 2, x + 1 >= 2;", None, &[]).unwrap();
    let body = &parsed.as_object()["rule"].as_array()[1].as_object()["body"];
    let conjuncts = body.as_object()["conjunction"].as_object()["conjunct"].as_array();
    assert!(conjuncts[1].as_object().contains_key("unification"), "{:?}", conjuncts[1]);
    assert!(conjuncts[2].as_object().contains_key("predicate"), "{:?}", conjuncts[2]);
    // Text after the head that is not a value is still an error.
    assert!(parse_file("F(x) junk;", None, &[]).is_err());
}

#[test]
fn test_a_combine_is_a_positional_argument() {
    // The colon of `:-` and of `x:` inside the combine is not a field's.
    for source in [
        "V(x: 1);\nQ(t: Coalesce((combine += x :- V(x:)), 0));",
        "V(x: 1);\nQ(t: Coalesce(0, (combine += x :- V(x:))));",
    ] {
        let parsed = parse_file(source, None, &[]);
        assert!(parsed.is_ok(), "{source}: {:?}", parsed.err().map(|e| e.message));
    }
    // A named field still is one.
    let parsed = parse_file("Q(a: 1, `b c`: 2);", None, &[]);
    assert!(parsed.is_ok(), "{:?}", parsed.err().map(|e| e.message));
}

#[test]
fn test_a_parse_error_says_what_to_write() {
    let message = |source: &str| {
        parse_file(&format!("S(a: 1);\n{source}"), None, &[]).unwrap_err().message
    };
    for (source, expected) in [
        ("T(s:) :- S(a:), s == a, s > 1 and s < 3;", "For 'and', write ','"),
        ("T(s:) :- S(a:), s == a, s < 1 or s > 3;", "For 'or', write '|'"),
        ("T(t:) :- S(a:), (t == 1; t == 2);", "write a disjunction with '|'"),
        ("T(s:) :- S(a:), sA == a, s == sA;", "write 'sa' for 'sA'"),
        ("T(x:) :- S(a: x:);", "Argument 'a: x:' has more than one colon"),
        ("T(x:) :- S(a:,);", "Empty argument: remove the extra comma."),
        ("T(s:) :- S(a:), s == a.B;", "Field 'B' must be lowercase: write 'b'."),
        ("T(n?) distinct :- S(a:);", "write 'n? += x', with one of +=, ++=, Count=, Min="),
        ("T(n? += a) :- S(a:);", "write 'distinct' after the head, 'T(...) distinct :- ...'"),
        ("T(X:) :- S(a:);", "Record fields may not start with capital letter: write 'x:'."),
        ("T(x:) :- S(a:) foo, x == a;", "Could not parse"),
        ("T(x:) :- S(a:), x == a; R(x_a:) :- S(a: x_a);", "rename 'x_a'"),
    ] {
        assert!(message(source).contains(expected), "{source}: {}", message(source));
    }
    // A number's dot is no subscript: `3.6 and` is reported for its `and`.
    let decimal = message("T(s:) :- S(a:), s == a, s > 3.6 and s < 7.6;");
    assert!(decimal.contains("For 'and', write ','"), "{decimal}");
}

#[test]
fn test_a_parse_error_starts_with_the_error_tag() {
    let err = parse_file("Bad(x) :- x ==;", None, &[]).unwrap_err().to_string();
    assert!(err.starts_with("[ Error ] Syntax: Could not parse expression of a value."), "{err}");
}

#[test]
fn test_a_parse_error_marks_the_offending_text() {
    let s = SpanString::new("T(s:) :- S(a:),\n  sA == a;".to_string());
    let shown = ParsingException::new("Bad.", s.slice(18, 20)).show_message();
    assert!(shown.contains("\n  sA == a;\n  ^^\n"), "{shown}");
}

#[test]
fn test_an_arrow_function_is_one_rule() {
    let rules = |source: &str| parse_file(source, None, &[]).unwrap().as_object()["rule"].as_array().len();
    assert_eq!(rules("Inc(x) --> x + 1;"), rules("Inc(x) = x + 1;"));
}
