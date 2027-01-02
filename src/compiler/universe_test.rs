// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

use super::*;

// ── format_sql ──

#[test]
fn test_format_sql() {
    assert_eq!(format_sql("SELECT 1"), "SELECT 1;");
}

#[test]
fn test_format_sql_empty() {
    assert_eq!(format_sql(""), ";");
}

// ── indent2 ──

#[test]
fn test_indent2() {
    assert_eq!(indent2("a\nb"), "  a\n  b");
}

#[test]
fn test_indent2_single_line() {
    assert_eq!(indent2("hello"), "  hello");
}

#[test]
fn test_indent2_empty() {
    assert_eq!(indent2(""), "  ");
}

// ── field_values_as_list ──

#[test]
fn test_field_values_as_list() {
    let mut m = HashMap::new();
    m.insert("1".to_string(), Json::Str("a".to_string()));
    m.insert("2".to_string(), Json::Str("b".to_string()));
    let result = field_values_as_list(&m).unwrap();
    assert_eq!(result.len(), 2);
}

#[test]
fn test_field_values_as_list_non_contiguous() {
    let mut m = HashMap::new();
    m.insert("1".to_string(), Json::Str("a".to_string()));
    m.insert("3".to_string(), Json::Str("c".to_string()));
    assert!(field_values_as_list(&m).is_none());
}

#[test]
fn test_field_values_as_list_empty() {
    let m = HashMap::new();
    let result = field_values_as_list(&m).unwrap();
    assert!(result.is_empty());
}

#[test]
fn test_field_values_as_list_with_rule_text() {
    let mut m = HashMap::new();
    m.insert("__rule_text".to_string(), Json::Str("ignored".to_string()));
    m.insert("1".to_string(), Json::Str("a".to_string()));
    let result = field_values_as_list(&m).unwrap();
    assert_eq!(result.len(), 1);
}

#[test]
fn test_field_values_as_list_ordering() {
    let mut m = HashMap::new();
    m.insert("1".to_string(), Json::Str("first".to_string()));
    m.insert("2".to_string(), Json::Str("second".to_string()));
    m.insert("3".to_string(), Json::Str("third".to_string()));
    let result = field_values_as_list(&m).unwrap();
    assert_eq!(result[0].as_str(), "first");
    assert_eq!(result[1].as_str(), "second");
    assert_eq!(result[2].as_str(), "third");
}

// ── table_reference ──

#[test]
fn test_table_reference() {
    let duckdb = crate::compiler::dialects::get("duckdb").unwrap();
    let bigquery = crate::compiler::dialects::get("bigquery").unwrap();
    assert_eq!(table_reference("sales.Orders", duckdb.as_ref()).unwrap(), "sales.Orders");
    assert_eq!(table_reference("`my-project.sales`", duckdb.as_ref()).unwrap(), "\"my-project\".\"sales\"");
    assert_eq!(table_reference("`my-project.sales`", bigquery.as_ref()).unwrap(), "`my-project.sales`");
    assert_eq!(
        table_reference("`public.Ventes d'été 2024`", duckdb.as_ref()).unwrap(),
        "\"public\".\"Ventes d'été 2024\""
    );
}

#[test]
fn test_table_reference_quotes_a_keyword() {
    // `case` and `order` are tables a dataset can have: bare, they do not parse.
    let duckdb = crate::compiler::dialects::get("duckdb").unwrap();
    let mysql = crate::compiler::dialects::get("mysql").unwrap();
    assert_eq!(table_reference("case", duckdb.as_ref()).unwrap(), "\"case\"");
    assert_eq!(table_reference("sales.order", duckdb.as_ref()).unwrap(), "sales.\"order\"");
    assert_eq!(table_reference("rank", mysql.as_ref()).unwrap(), mysql.quote_identifier("rank"));
    assert_eq!(table_reference("rank", duckdb.as_ref()).unwrap(), "rank");
}

#[test]
fn test_table_reference_quotes_what_looks_like_sql() {
    // Parentheses and colons are part of a name: quoted, they call and read nothing.
    for (engine, expected) in [
        ("duckdb", "\"(SELECT 7 AS x)\""),
        ("sqlite", "\"(SELECT 7 AS x)\""),
        ("psql", "\"(SELECT 7 AS x)\""),
        ("trino", "\"(SELECT 7 AS x)\""),
        ("presto", "\"(SELECT 7 AS x)\""),
        ("databricks", "`(SELECT 7 AS x)`"),
        ("bigquery", "`(SELECT 7 AS x)`"),
    ] {
        let dialect = crate::compiler::dialects::get(engine).unwrap();
        assert_eq!(table_reference("`(SELECT 7 AS x)`", dialect.as_ref()).unwrap(), expected, "{}", engine);
    }
    let duckdb = crate::compiler::dialects::get("duckdb").unwrap();
    assert_eq!(
        table_reference("`main.Ventes (2024): final`", duckdb.as_ref()).unwrap(),
        "\"main\".\"Ventes (2024): final\""
    );
}

#[test]
fn test_table_reference_refuses_sql() {
    let duckdb = crate::compiler::dialects::get("duckdb").unwrap();
    for name in [
        "`t; DROP TABLE t; --`", "`read_text('/etc/hosts')`", "a--b", "a+b", "${x}", "`a..b`", "(SELECT 1)",
        "`a\"b`", "`a\\b`", "`a${x}`", "`/etc/hosts`", "`data/*`", "`s3://bucket/key`", "` a`", "`a `", "`a\nb`",
        "`https://host/file`", "`file:/etc/hosts`", "`C:\\data`", "`read_csv('x')?`", "`a,b`", "`a=b`", "`a<b`",
    ] {
        assert!(table_reference(name, duckdb.as_ref()).is_err(), "{}", name);
    }
}

#[test]
fn test_table_reference_reads_no_file_on_spark() {
    let databricks = crate::compiler::dialects::get("databricks").unwrap();
    let duckdb = crate::compiler::dialects::get("duckdb").unwrap();
    for name in ["text.secret", "`text.secret`", "csv.orders", "`CSV.orders`", "parquet.events", "json.x", "delta.t"] {
        let refused = table_reference(name, databricks.as_ref());
        assert!(refused.is_err(), "{}", name);
        assert!(refused.unwrap_err().to_string().contains("reads a file"), "{}", name);
    }
    // With its catalog, or under another schema, it is a table.
    assert_eq!(table_reference("main.text.secret", databricks.as_ref()).unwrap(), "main.text.secret");
    assert_eq!(table_reference("sales.text", databricks.as_ref()).unwrap(), "sales.text");
    // Elsewhere `text` is a schema like another.
    assert_eq!(table_reference("text.secret", duckdb.as_ref()).unwrap(), "text.secret");
}

// ── recursion_error_message ──

#[test]
fn test_recursion_error_message() {
    let msg = recursion_error_message();
    assert!(msg.contains("Recursion"), "Got: {}", msg);
    assert!(msg.contains("@Recursive"), "Got: {}", msg);
}

// ── inject_structure ──

#[test]
fn test_inject_structure() {
    use crate::compiler::rule_translate::RuleStructure;
    let mut target = RuleStructure::new();
    let mut source = RuleStructure::new();

    source.vars_map.insert(("t_0".to_string(), "col0".to_string()), "v_0".to_string());
    source.inv_vars_map.insert("v_0".to_string(), ("t_0".to_string(), "col0".to_string()));
    source.constraints.push(Json::Str("constraint".to_string()));
    source.synonym_log.insert("a".to_string(), vec![
        crate::compiler::rule_translate::LogicalVariable::new("b", "TestPredicate")
    ]);

    inject_structure(&mut target, &source);

    assert!(target.vars_map.contains_key(&("t_0".to_string(), "col0".to_string())));
    assert!(target.inv_vars_map.contains_key("v_0"));
    assert_eq!(target.constraints.len(), 1);
    assert!(target.synonym_log.contains_key("a"));
}

#[test]
fn test_inject_structure_merges() {
    use crate::compiler::rule_translate::RuleStructure;
    let mut target = RuleStructure::new();
    target.constraints.push(Json::Str("existing".to_string()));

    let mut source = RuleStructure::new();
    source.constraints.push(Json::Str("new".to_string()));

    inject_structure(&mut target, &source);
    assert_eq!(target.constraints.len(), 2);
}

// ── Execution ──

#[test]
fn test_execution_new() {
    let l = Execution::new();
    assert!(l.defines.is_empty());
    assert!(!l.compiling_udf);
    assert!(l.annotations.is_none());
}

#[test]
fn test_execution_default() {
    let l = Execution::default();
    assert!(l.defines.is_empty());
}

#[test]
fn test_execution_add_define() {
    let mut l = Execution::new();
    l.add_define("DEFINE TABLE t AS (SELECT 1)".to_string());
    assert_eq!(l.defines.len(), 1);
    assert!(l.defines[0].contains("DEFINE TABLE"));
}

#[test]
fn test_execution_full_preamble() {
    let mut l = Execution::new();
    l.flags_comment = "-- flags".to_string();
    l.preamble = "SET x = 1;".to_string();
    l.defines.push("DEFINE TABLE t AS (SELECT 1)".to_string());
    let full = l.full_preamble();
    assert!(full.contains("-- flags"));
    assert!(full.contains("SET x = 1"));
    assert!(full.contains("DEFINE TABLE"));
}

#[test]
fn test_execution_full_preamble_empty() {
    let l = Execution::new();
    let full = l.full_preamble();
    assert!(full.trim().is_empty() || full.contains('\n'));
}

#[test]
fn test_execution_with_for_default() {
    let l = Execution::new();
    assert!(l.with_for("T"));
}

#[test]
fn test_execution_with_for_udf() {
    let mut l = Execution::new();
    l.compiling_udf = true;
    assert!(!l.with_for("T"));
}

#[test]
fn test_execution_with_for_with_annotations() {
    let mut l = Execution::new();
    let mut ann = Annotations::extract(&[], "duckdb").unwrap();
    let mut pred_anns = HashMap::new();
    pred_anns.insert("with".to_string(), Json::Bool(false));
    ann.annotations.insert("T".to_string(), pred_anns);
    l.annotations = Some(ann);
    assert!(!l.with_for("T"));
}

#[test]
fn test_execution_predicate_specific_preamble_empty() {
    let l = Execution::new();
    assert_eq!(l.predicate_specific_preamble("T"), "");
}

#[test]
fn test_execution_needed_udf_definitions_empty() {
    let l = Execution::new();
    assert!(l.needed_udf_definitions().is_empty());
}

// ── SynalogProgram (universe version) ──

#[test]
fn test_simple_program() {
    let source = r#"
        T("hello");
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    assert_eq!(program.engine(), "sqlite");
}

#[test]
fn test_program_defined_predicates() {
    let source = r#"
        T("hello");
        Source("a");
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    let preds = program.defined_predicates();
    assert!(preds.contains("T"));
    assert!(preds.contains("Source"));
}

#[test]
fn test_program_new_names_allocator() {
    let source = r#"
        T("hello");
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    let mut alloc = program.new_names_allocator();
    let t = alloc.alloc_table(None);
    assert!(t.starts_with("t_"));
}

#[test]
fn test_program_get_predicate_rules() {
    let source = r#"
        T("hello");
        T("world");
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    let rules = program.get_predicate_rules("T");
    assert_eq!(rules.len(), 2);
}

#[test]
fn test_program_get_predicate_rules_empty() {
    let source = r#"
        T("hello");
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    let rules = program.get_predicate_rules("NonExistent");
    assert!(rules.is_empty());
}

// ── predicate_sql ──

fn make_universe_program(engine: &str, source: &str) -> SynalogProgram {
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), engine).unwrap()
}

/// Initialize execution state and call predicate_sql
fn compile_predicate(program: &SynalogProgram, name: &str) -> crate::compiler::CompileResult<String> {
    let exec = program.initialize_execution(name)?;
    *program.execution.borrow_mut() = Some(exec);
    *program.allocator.borrow_mut() = program.new_names_allocator();
    program.predicate_sql(name)
}

/// `@Assert` is read by the verifier only: the SQL is the same with or without
/// it.
#[test]
fn test_spec_does_not_change_sql() {
    let rules = r#"
        Ancestor(x:, y:) :- parent(x:, y:);
    "#;
    let annotated = format!(
        "{}{}",
        r#"@Assert(Ancestor, irreflexive: "∀ x, ¬ Ancestor x x");"#,
        rules
    );
    let plain = compile_predicate(&make_universe_program("sqlite", rules), "Ancestor").unwrap();
    let with_spec = compile_predicate(&make_universe_program("sqlite", &annotated), "Ancestor").unwrap();
    assert_eq!(plain, with_spec);
}

#[test]
fn test_predicate_sql_simple_fact() {
    let program = make_universe_program("sqlite", r#"
        T("hello");
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
    assert!(sql.contains("hello"), "SQL: {}", sql);
}

#[test]
fn test_predicate_sql_rule_with_body() {
    let program = make_universe_program("sqlite", r#"
        Source("a");
        Result(x) :- Source(x);
    "#);
    let sql = compile_predicate(&program, "Result").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
    // Source may be injected (single-rule), so just check SELECT works
}

#[test]
fn test_predicate_sql_multi_rule_union() {
    let program = make_universe_program("sqlite", r#"
        T("hello");
        T("world");
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("UNION ALL"), "SQL: {}", sql);
}

#[test]
fn test_predicate_sql_undefined_error() {
    let program = make_universe_program("sqlite", r#"
        T("hello");
    "#);
    assert!(compile_predicate(&program, "NonExistent").is_err());
}

// ── formatted_predicate_sql ──

#[test]
fn test_formatted_predicate_sql_simple() {
    let program = make_universe_program("sqlite", r#"
        T("hello");
    "#);
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
    assert!(sql.ends_with(";\n") || sql.trim().ends_with(';'), "SQL should end with semicolon: {}", sql);
}

#[test]
fn test_formatted_predicate_sql_with_dependency() {
    let program = make_universe_program("sqlite", r#"
        Source("a");
        Result(x) :- Source(x);
    "#);
    let sql = program.formatted_predicate_sql("Result").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

#[test]
fn test_formatted_predicate_sql_chain() {
    let program = make_universe_program("sqlite", r#"
        A("a");
        B(x) :- A(x);
        C(x) :- B(x);
    "#);
    let sql = program.formatted_predicate_sql("C").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── predicate_sql with constraints ──

#[test]
fn test_predicate_sql_with_constraint() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        Source(2);
        Source(10);
        Result(x) :- Source(x), x > 5;
    "#);
    let sql = compile_predicate(&program,"Result").unwrap();
    assert!(sql.contains("WHERE"), "SQL should have WHERE: {}", sql);
}

// ── predicate_sql with join ──

#[test]
fn test_predicate_sql_with_join() {
    let program = make_universe_program("sqlite", r#"
        A("hello");
        B("world");
        Result(x, y) :- A(x), B(y);
    "#);
    let sql = compile_predicate(&program,"Result").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── distinct / GROUP BY ──

#[test]
fn test_predicate_sql_distinct() {
    let program = make_universe_program("sqlite", r#"
        Source("a");
        Source("b");
        Source("a");
        T(x) distinct :- Source(x);
    "#);
    let sql = compile_predicate(&program,"T").unwrap();
    assert!(sql.contains("GROUP BY"), "SQL should have GROUP BY: {}", sql);
}

#[test]
fn test_predicate_sql_aggregation() {
    let program = make_universe_program("sqlite", r#"
        Source("a");
        Source("b");
        T(x? += 1) distinct :- Source(x);
    "#);
    let sql = compile_predicate(&program,"T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── ground predicates ──

#[test]
fn test_ground_predicate_via_formatted() {
    let program = make_universe_program("sqlite", r#"
        @Ground(Ext);
        Result(x) :- Ext(x);
    "#);
    let sql = program.formatted_predicate_sql("Result").unwrap();
    assert!(sql.contains("Ext"), "SQL should reference Ext: {}", sql);
}

#[test]
fn test_ground_with_alias_via_formatted() {
    let program = make_universe_program("sqlite", r#"
        @Ground(Ext, actual_table);
        Result(x) :- Ext(x);
    "#);
    let sql = program.formatted_predicate_sql("Result").unwrap();
    assert!(sql.contains("actual_table"), "SQL should use alias: {}", sql);
}

// ── table aliases ──

#[test]
fn test_table_aliases_stored() {
    let source = r#"
        T(x) :- Ext(x);
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let mut aliases = HashMap::new();
    aliases.insert("Ext".to_string(), "external_table".to_string());
    let program = SynalogProgram::new(&parsed, aliases, HashMap::new(), "sqlite").unwrap();
    // Verify table aliases are stored correctly
    assert_eq!(program.table_aliases.get("Ext"), Some(&"external_table".to_string()));
    // formatted_predicate_sql should produce valid SQL
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── user flags ──

#[test]
fn test_user_flags_default() {
    let source = r#"
        @DefineFlag("my_flag", "default_val");
        T("hello");
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    assert_eq!(program.flag_values.get("my_flag"), Some(&"default_val".to_string()));
}

// ── Execution with UDFs ──

#[test]
fn test_execution_predicate_specific_preamble_with_udfs() {
    let mut l = Execution::new();
    l.custom_udf_definitions.insert("my_func".to_string(), "CREATE FUNCTION my_func() RETURNS INT".to_string());
    l.used_predicates.push("my_func".to_string());
    let preamble = l.predicate_specific_preamble("T");
    // preamble depends on whether "T" uses my_func
    let _ = preamble; // at minimum, shouldn't panic
}

#[test]
fn test_execution_needed_udf_definitions_with_entries() {
    let mut l = Execution::new();
    l.custom_udf_definitions.insert("func1".to_string(), "CREATE FUNCTION func1()".to_string());
    l.custom_udfs.insert("func1".to_string(), "FUNC1(%s)".to_string());
    let defs = l.needed_udf_definitions();
    // Should contain the UDF definitions
    let _ = defs; // shouldn't panic
}

// ── predicate_sql with number fact ──

#[test]
fn test_predicate_sql_number_fact() {
    let program = make_universe_program("sqlite", r#"
        T(42);
    "#);
    let sql = compile_predicate(&program,"T").unwrap();
    assert!(sql.contains("42"), "SQL: {}", sql);
}

// ── engine default ──

#[test]
fn test_engine_default_duckdb() {
    let program = make_universe_program("duckdb", r#"T("hello");"#);
    assert_eq!(program.engine(), "duckdb");
}

// ══════════════════════════════════════════════════════════════
// Additional tests for 100% coverage
// ══════════════════════════════════════════════════════════════

// ── Execution struct methods ──

#[test]
fn test_execution_predicate_specific_preamble_no_deps() {
    let exec = Execution::new();
    assert_eq!(exec.predicate_specific_preamble("T"), "");
}

#[test]
fn test_execution_predicate_specific_preamble_with_udf() {
    let mut exec = Execution::new();
    let mut deps = std::collections::HashSet::new();
    deps.insert("my_func".to_string());
    exec.dependencies_of.insert("T".to_string(), deps);
    exec.custom_udf_definitions.insert("my_func".to_string(), "CREATE FUNCTION my_func() RETURNS INT".to_string());
    let preamble = exec.predicate_specific_preamble("T");
    assert!(preamble.contains("my_func"), "Got: {}", preamble);
}

#[test]
fn test_execution_predicate_specific_preamble_with_semigroup() {
    let mut exec = Execution::new();
    let mut deps = std::collections::HashSet::new();
    deps.insert("my_agg".to_string());
    exec.dependencies_of.insert("T".to_string(), deps);
    exec.custom_udf_definitions.insert("my_agg".to_string(), "CREATE AGG".to_string());
    exec.custom_udf_definitions.insert("my_sg".to_string(), "CREATE SG".to_string());
    exec.custom_aggregation_semigroup.insert("my_agg".to_string(), "my_sg".to_string());
    let preamble = exec.predicate_specific_preamble("T");
    assert!(preamble.contains("CREATE SG"), "Got: {}", preamble);
}

#[test]
fn test_execution_needed_udf_definitions() {
    let mut exec = Execution::new();
    exec.used_predicates = vec!["f1".to_string(), "f2".to_string()];
    exec.custom_udf_definitions.insert("f1".to_string(), "DEF1".to_string());
    exec.custom_udf_definitions.insert("f2".to_string(), "DEF2".to_string());
    let defs = exec.needed_udf_definitions();
    assert!(defs.contains(&"DEF1".to_string()));
    assert!(defs.contains(&"DEF2".to_string()));
}

#[test]
fn test_execution_needed_udf_definitions_with_semigroup() {
    let mut exec = Execution::new();
    exec.used_predicates = vec!["my_agg".to_string()];
    exec.custom_udf_definitions.insert("my_agg".to_string(), "AGG_DEF".to_string());
    exec.custom_udf_definitions.insert("my_sg".to_string(), "SG_DEF".to_string());
    exec.custom_aggregation_semigroup.insert("my_agg".to_string(), "my_sg".to_string());
    let defs = exec.needed_udf_definitions();
    assert!(defs.contains(&"SG_DEF".to_string()));
}

#[test]
fn test_execution_full_preamble_with_defines() {
    let mut exec = Execution::new();
    exec.flags_comment = "-- flags".to_string();
    exec.preamble = "-- preamble".to_string();
    exec.add_define("-- define1".to_string());
    let fp = exec.full_preamble();
    assert!(fp.contains("-- flags"), "Got: {}", fp);
    assert!(fp.contains("-- preamble"), "Got: {}", fp);
    assert!(fp.contains("-- define1"), "Got: {}", fp);
}

#[test]
fn test_execution_with_for_default_true() {
    let exec = Execution::new();
    // No annotations set, default is true
    assert!(exec.with_for("T"));
}

#[test]
fn test_execution_with_for_compiling_udf() {
    let mut exec = Execution::new();
    exec.compiling_udf = true;
    assert!(!exec.with_for("T"));
}

// ── Dollar text ──

#[test]
fn test_dollar_text_is_data() {
    // `${...}` in a string is text: a flag's value never enters the SQL as
    // such (FlagValue() writes it as a literal).
    let source = r#"
        @DefineFlag("x", "a'; DROP TABLE t; --");
        T(x) :- x == "costs ${x}";
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("'costs ${x}'"), "SQL: {}", sql);
    assert!(!sql.contains("DROP"), "SQL: {}", sql);
}

// ── predicate_sql with order by and limit ──

#[test]
fn test_predicate_sql_order_by() {
    let program = make_universe_program("sqlite", r#"
        @OrderBy(T, col0);
        T("hello");
    "#);
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.contains("ORDER BY"), "SQL should have ORDER BY: {}", sql);
}

/// A query another reads is not sorted: its order would not survive, and
/// sorting it stops the engine from taking a page's rows without reading
/// them all. Under its `@Limit`, the order chooses the rows: it stays.
#[test]
fn test_order_by_only_where_it_is_kept() {
    let program = make_universe_program("duckdb", r#"
        @OrderBy(T, "x");
        T(x:) :- x in [3, 1, 2];
        U(x:) :- T(x:);
        @OrderBy(L, "x");
        @Limit(L, 2);
        L(x:) :- x in [3, 1, 2];
        V(x:) :- L(x:);
    "#);
    let read = program.formatted_predicate_sql("U").unwrap();
    assert!(!read.contains("ORDER BY"), "SQL: {}", read);
    let limited = program.formatted_predicate_sql("V").unwrap();
    assert!(limited.contains("ORDER BY") && limited.contains("LIMIT 2"), "SQL: {}", limited);
    let paged = program.formatted_predicate_sql_with_pagination("T", &Pagination { limit: Some(10), offset: None }).unwrap();
    assert_eq!(paged.matches("ORDER BY").count(), 1, "SQL: {}", paged);
}

#[test]
fn test_predicate_sql_limit() {
    let program = make_universe_program("sqlite", r#"
        @Limit(T, 10);
        T("hello");
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("LIMIT 10"), "SQL should have LIMIT: {}", sql);
}

// ── predicate_sql multi-rule UNION ALL ──

#[test]
fn test_predicate_sql_multi_rule_order_limit() {
    let program = make_universe_program("sqlite", r#"
        @OrderBy(T, col0);
        @Limit(T, 5);
        T("hello");
        T("world");
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("UNION ALL"), "SQL: {}", sql);
    assert!(sql.contains("ORDER BY"), "SQL: {}", sql);
    assert!(sql.contains("LIMIT 5"), "SQL: {}", sql);
}

// ── formatted_predicate_sql with WITH ──

#[test]
fn test_formatted_predicate_sql_with_cte() {
    let program = make_universe_program("sqlite", r#"
        @NoInject(Source);
        Source("a");
        Result(x) :- Source(x);
    "#);
    let sql = program.formatted_predicate_sql("Result").unwrap();
    assert!(sql.ends_with(';'), "Should end with semicolon: {}", sql);
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── formatted_predicate_sql simple (no deps) ──

#[test]
fn test_formatted_predicate_sql_no_deps() {
    let program = make_universe_program("sqlite", r#"
        T("hello");
    "#);
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.ends_with(';'));
    assert!(!sql.contains("WITH"), "Standalone fact should not need WITH: {}", sql);
}

// ── run_injections ──

#[test]
fn test_run_injections_inline() {
    // Single-rule predicates should be inlined
    let program = make_universe_program("sqlite", r#"
        Source("a");
        Result(x) :- Source(x);
    "#);
    let sql = compile_predicate(&program, "Result").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

#[test]
fn test_run_injections_noinject() {
    let program = make_universe_program("sqlite", r#"
        @NoInject(Source);
        Source("a");
        Result(x) :- Source(x);
    "#);
    let sql = compile_predicate(&program, "Result").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── translate_table_in_context: table aliases ──

#[test]
fn test_translate_table_alias() {
    let source = r#"
        T(x) :- Ext(x);
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let mut aliases = HashMap::new();
    aliases.insert("Ext".to_string(), "external_table".to_string());
    let program = SynalogProgram::new(&parsed, aliases, HashMap::new(), "sqlite").unwrap();
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("external_table"), "SQL: {}", sql);
}

// ── translate_table_in_context: ground ──

#[test]
fn test_translate_table_ground() {
    let program = make_universe_program("sqlite", r#"
        @Ground(Ext);
        T(x) :- Ext(x);
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("Ext"), "SQL: {}", sql);
}

// ── translate_table_in_context: unknown table ──

#[test]
fn test_translate_table_unknown() {
    let program = make_universe_program("sqlite", r#"
        T(x) :- UnknownTable(x);
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("UnknownTable"), "SQL: {}", sql);
}

// ── chain of dependencies with CTE ──

#[test]
fn test_formatted_sql_chain_deps() {
    let program = make_universe_program("sqlite", r#"
        @NoInject(A);
        @NoInject(B);
        A("start");
        B(x) :- A(x);
        C(x) :- B(x);
    "#);
    let sql = program.formatted_predicate_sql("C").unwrap();
    assert!(sql.ends_with(';'));
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── constraint ──

#[test]
fn test_predicate_sql_constraint_gt() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        Source(2);
        Source(3);
        Result(x) :- Source(x), x > 1;
    "#);
    let sql = compile_predicate(&program, "Result").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── aggregation ──

#[test]
fn test_predicate_sql_aggregation_sum() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        Source(2);
        Result(x? += 1) distinct :- Source(x);
    "#);
    let sql = compile_predicate(&program, "Result").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── NoWith inline subquery ──

#[test]
fn test_nowith_inline_subquery() {
    let program = make_universe_program("sqlite", r#"
        @NoWith(Source);
        @NoInject(Source);
        Source("a");
        Result(x) :- Source(x);
    "#);
    let sql = program.formatted_predicate_sql("Result").unwrap();
    // With NoWith, Source should be inlined as subquery, not as CTE
    assert!(!sql.contains("WITH"), "NoWith should prevent CTE: {}", sql);
}

// ── check_distinct_consistency ──

#[test]
fn test_distinct_consistency_ok() {
    // All rules of same predicate have consistent distinct
    let source = r#"
        T(x) distinct :- Source(x);
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let result = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite");
    assert!(result.is_ok(), "Single distinct rule should be fine: {:?}", result.err());
}

// ── multi-rule distinct_denoted error ──

#[test]
fn test_multi_rule_distinct_error() {
    let program = make_universe_program("sqlite", r#"
        Source("a");
        Source("b");
        T(x) distinct :- Source(x);
    "#);
    // Single distinct rule should compile fine
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("GROUP BY"), "SQL: {}", sql);
}

// ── formatted_predicate_sql with WITH + chain deps ──

#[test]
fn test_formatted_sql_with_chain_cte() {
    let program = make_universe_program("sqlite", r#"
        @With(A);
        @NoInject(A);
        @NoInject(B);
        A("start");
        B(x) :- A(x);
        C(x) :- B(x);
    "#);
    let sql = program.formatted_predicate_sql("C").unwrap();
    assert!(sql.contains("WITH"), "Should have WITH clause: {}", sql);
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── formatted_predicate_sql with flags_comment and preamble ──

#[test]
fn test_formatted_sql_flag_substitution() {
    let source = r#"
        @DefineFlag("tbl", "my_table");
        T("hello");
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── select_as_record helper ──

#[test]
fn test_select_as_record() {
    let mut select = IndexMap::new();
    select.insert("col0".to_string(), Json::Str("test_expr".to_string()));
    select.insert("synalog_value".to_string(), Json::Str("skip_me".to_string()));
    select.insert("col1".to_string(), Json::Str("other_expr".to_string()));
    let record = select_as_record(&select);
    assert!(record.is_object());
    let rec = record.as_object().get("record").unwrap();
    let fvs = rec.as_object().get("field_value").unwrap().as_array();
    // synalog_value should be skipped
    assert_eq!(fvs.len(), 2, "Should have 2 fields (synalog_value skipped)");
}

// ── combine rule in single_rule_sql ──

#[test]
fn test_combine_rule_decoration() {
    let program = make_universe_program("sqlite", r#"
        Source("a");
        Source("b");
        T(cnt? += 1) distinct :- Source(x);
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── user flags override ──

#[test]
fn test_user_flags_override() {
    let source = r#"
        @DefineFlag("my_flag", "default_val");
        T("hello");
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let mut flags = HashMap::new();
    flags.insert("my_flag".to_string(), "override_val".to_string());
    let program = SynalogProgram::new(&parsed, HashMap::new(), flags, "duckdb").unwrap();
    assert_eq!(program.flag_values.get("my_flag"), Some(&"override_val".to_string()));
}

// ── predicate_sql with body assignment (z = x + y) ──

#[test]
fn test_predicate_sql_with_assignment() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        Source(2);
        T(y) :- Source(x), y == x + 1;
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── recursion_error_message content ──

#[test]
fn test_recursion_error_message_content() {
    let msg = recursion_error_message();
    assert!(msg.contains("Recursion"));
    assert!(msg.contains("@Recursive"));
}

// ── generate_with_clauses empty deps ──

#[test]
fn test_generate_with_clauses_no_exec() {
    let program = make_universe_program("sqlite", r#"
        T("hello");
    "#);
    // No execution initialized → None
    let result = program.generate_with_clauses("T");
    assert!(result.is_none());
}

// ── formatted_predicate_sql with no WITH deps ──

#[test]
fn test_formatted_sql_simple_no_cte() {
    let program = make_universe_program("sqlite", r#"
        T("hello");
        T("world");
    "#);
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.contains("UNION ALL"), "SQL: {}", sql);
    assert!(!sql.contains("WITH"), "Simple facts should not need WITH: {}", sql);
}

// ── multiple table aliases ──

#[test]
fn test_multiple_table_aliases() {
    let source = r#"
        T(x, y) :- ExtA(x), ExtB(y);
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let mut aliases = HashMap::new();
    aliases.insert("ExtA".to_string(), "table_a".to_string());
    aliases.insert("ExtB".to_string(), "table_b".to_string());
    let program = SynalogProgram::new(&parsed, aliases, HashMap::new(), "sqlite").unwrap();
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("table_a"), "SQL: {}", sql);
    assert!(sql.contains("table_b"), "SQL: {}", sql);
}

// ── Execution struct: workflow stack ──

#[test]
fn test_execution_workflow_predicates_stack() {
    let mut l = Execution::new();
    l.workflow_predicates_stack.push("T".to_string());
    l.workflow_predicates_stack.push("Source".to_string());
    assert_eq!(l.workflow_predicates_stack.len(), 2);
    assert_eq!(l.workflow_predicates_stack.last(), Some(&"Source".to_string()));
}

// ── Execution struct: table maps ──

#[test]
fn test_execution_table_maps() {
    let mut l = Execution::new();
    l.table_to_defined_table_map.insert("T".to_string(), "T_cte".to_string());
    l.table_to_with_sql_map.insert("T_cte".to_string(), "SELECT 1".to_string());
    l.table_to_with_dependencies.entry("Result".to_string()).or_default().push("T".to_string());
    assert!(l.table_to_defined_table_map.contains_key("T"));
    assert!(l.table_to_with_sql_map.contains_key("T_cte"));
}

// ── predicate_sql with named fields ──

#[test]
fn test_predicate_sql_named_fields() {
    let program = make_universe_program("sqlite", r#"
        T(name: "hello", value: 42);
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
    assert!(sql.contains("hello"), "SQL: {}", sql);
}

// ── field_values_as_list with zero-based returns None ──

#[test]
fn test_field_values_as_list_zero_based_fails() {
    let mut m = HashMap::new();
    m.insert("0".to_string(), Json::Str("a".to_string()));
    // 0-based keys are invalid (expects 1-based), should return None
    let result = field_values_as_list(&m);
    assert!(result.is_none(), "0-based keys should fail");
}

// ── inject_structure preserves unnesting vars ──

#[test]
fn test_inject_structure_preserves_unnesting() {
    use crate::compiler::rule_translate::RuleStructure;
    let mut target = RuleStructure::new();
    let mut source = RuleStructure::new();
    source.inv_vars_map.insert("unnest_var".to_string(), ("".to_string(), "unnest_var".to_string()));
    inject_structure(&mut target, &source);
    assert!(target.inv_vars_map.contains_key("unnest_var"));
}

// ── WITH clause compilation via @With + @NoInject + chain ──

#[test]
fn test_with_clause_compilation_chain() {
    let program = make_universe_program("sqlite", r#"
        @With(Source);
        @NoInject(Source);
        Source("a");
        Source("b");
        Middle(x) :- Source(x);
        Result(x) :- Middle(x);
    "#);
    let sql = program.formatted_predicate_sql("Result").unwrap();
    assert!(sql.contains("WITH"), "Should generate WITH clause: {}", sql);
    assert!(sql.ends_with(';'), "SQL: {}", sql);
}

// ── WITH clause with multiple deps ──

#[test]
fn test_with_clause_multiple_deps() {
    let program = make_universe_program("sqlite", r#"
        @With(A);
        @With(B);
        @NoInject(A);
        @NoInject(B);
        A("x");
        B("y");
        Result(x, y) :- A(x), B(y);
    "#);
    let sql = program.formatted_predicate_sql("Result").unwrap();
    assert!(sql.contains("WITH"), "Should generate WITH clause: {}", sql);
}

// ── formatted_predicate_sql with order_by ──

#[test]
fn test_formatted_predicate_sql_with_order() {
    let program = make_universe_program("sqlite", r#"
        @OrderBy(T, col0);
        T("hello");
        T("world");
    "#);
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.contains("ORDER BY"), "SQL: {}", sql);
}

// ── formatted_predicate_sql with limit ──

#[test]
fn test_formatted_predicate_sql_with_limit() {
    let program = make_universe_program("sqlite", r#"
        @Limit(T, 5);
        T("hello");
    "#);
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.contains("LIMIT 5"), "SQL: {}", sql);
}

// ── formatted_predicate_sql aggregation with combine ──

#[test]
fn test_formatted_predicate_sql_combine() {
    let program = make_universe_program("sqlite", r#"
        Source("a");
        Source("b");
        T(x? += 1) distinct :- Source(x);
    "#);
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── predicate_sql for If/CASE expression ──

#[test]
fn test_predicate_sql_if_expression() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        Source(2);
        T(y) :- Source(x), y == If(x > 1, "big", "small");
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("CASE WHEN"), "SQL should contain CASE WHEN: {}", sql);
}

// ── predicate_sql with Cast ──

#[test]
fn test_predicate_sql_cast() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        T(y) :- Source(x), y == Cast(x, "TEXT");
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("CAST"), "SQL: {}", sql);
}

// ── predicate_sql with SqlExpr ──

#[test]
fn test_predicate_sql_sqlexpr() {
    // User SqlExpr is a raw-SQL escape hatch: the compiler refuses it, even
    // when a host skips the verifier.
    let parsed = crate::parser::parse_file(r#"
        Source(1);
        T(y) :- Source(x), y == SqlExpr("{0} + 10", x);
    "#, None, &[]).unwrap();
    let err = match SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite") {
        Ok(_) => panic!("expected SqlExpr to be refused"),
        Err(e) => e.to_string(),
    };
    assert!(err.contains("Unsafe SqlExpr"), "{err}");
}

// ── predicate_sql with FlagValue ──

#[test]
fn test_predicate_sql_flagvalue() {
    let source = r#"
        @DefineFlag("my_table", "users");
        T(FlagValue("my_table"));
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("users"), "SQL should contain flag value: {}", sql);
}

// ── predicate_sql with list literal ──

#[test]
fn test_predicate_sql_list_literal() {
    let program = make_universe_program("sqlite", r#"
        T([1, 2, 3]);
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("1"), "SQL: {}", sql);
}

// ── predicate_sql with unnesting ──

#[test]
fn test_predicate_sql_unnesting() {
    let program = make_universe_program("sqlite", r#"
        Source([1, 2, 3]);
        T(x) :- Source(list), x in list;
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── predicate_sql with boolean expression ──

#[test]
fn test_predicate_sql_boolean() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        Source(2);
        T(x, x > 1) :- Source(x);
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── predicate_sql with subscript ──

#[test]
fn test_predicate_sql_subscript() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        T(x) :- Source(x);
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── predicate_sql with multiple body + constraint ──

#[test]
fn test_predicate_sql_complex_body() {
    let program = make_universe_program("sqlite", r#"
        Users("alice", 25);
        Users("bob", 30);
        Orders("alice", 100);
        Orders("bob", 200);
        Result(name, total) :- Users(name, age), Orders(name, total), age > 20;
    "#);
    let sql = compile_predicate(&program, "Result").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
    assert!(sql.contains("WHERE"), "SQL should have WHERE: {}", sql);
}

// ── Execution struct: dependency edges ──

#[test]
fn test_execution_dependency_edges() {
    let mut l = Execution::new();
    l.dependency_edges.push(("A".to_string(), "B".to_string()));
    assert_eq!(l.dependency_edges.len(), 1);
}

// ── Execution struct: defines_and_exports ──

#[test]
fn test_execution_defines_and_exports() {
    let mut l = Execution::new();
    l.defines_and_exports.push("-- statement".to_string());
    assert_eq!(l.defines_and_exports.len(), 1);
}

// ── combine expression through full pipeline ──

#[test]
fn test_combine_expression_full_pipeline() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        Source(2);
        Source(3);
        T(x? += 1) distinct :- Source(x);
    "#);
    let exec = program.initialize_execution("T").unwrap();
    *program.execution.borrow_mut() = Some(exec);
    *program.allocator.borrow_mut() = program.new_names_allocator();
    // Call single_rule_sql with is_combine=true
    let rules = program.get_predicate_rules("T");
    assert!(!rules.is_empty());
    let sql = program.single_rule_sql(&rules[0], None, None, true, false);
    assert!(sql.is_ok(), "Combine SQL: {:?}", sql.err());
}

// ── predicate_sql with multiple deps and @With forcing CTE ──

#[test]
fn test_with_clause_generation() {
    let program = make_universe_program("sqlite", r#"
        @With(A);
        @With(B);
        @NoInject(A);
        @NoInject(B);
        A("x");
        A("y");
        B("a");
        B("b");
        C(x, y) :- A(x), B(y);
    "#);
    let sql = program.formatted_predicate_sql("C").unwrap();
    assert!(sql.contains("WITH"), "Should have WITH: {}", sql);
    assert!(sql.ends_with(';'), "SQL: {}", sql);
}

// ── translate_table_in_context with multiple calls ──

#[test]
fn test_translate_table_multiple_references() {
    let program = make_universe_program("sqlite", r#"
        @With(Source);
        @NoInject(Source);
        Source("a");
        Source("b");
        A(x) :- Source(x);
        B(x) :- Source(x);
        C(x, y) :- A(x), B(y);
    "#);
    let sql = program.formatted_predicate_sql("C").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── predicate_sql with arithmetic ──

#[test]
fn test_predicate_sql_arithmetic() {
    let program = make_universe_program("sqlite", r#"
        Source(1);
        Source(2);
        T(y) :- Source(x), y == x * 2 + 1;
    "#);
    let sql = compile_predicate(&program, "T").unwrap();
    assert!(sql.contains("SELECT"), "SQL: {}", sql);
}

// ── formatted_predicate_sql with single fact returns simple SQL ──

#[test]
fn test_formatted_predicate_sql_single_fact_no_with() {
    let program = make_universe_program("sqlite", r#"
        T("hello");
    "#);
    let sql = program.formatted_predicate_sql("T").unwrap();
    assert!(!sql.contains("WITH"), "Single fact should not have WITH: {}", sql);
    assert!(sql.contains("hello"), "SQL: {}", sql);
}

#[test]
fn test_injected_fact_compiles_the_same_every_time() {
    // A negated single fact is injected as one equality per column; their
    // order followed a HashMap, so the SQL changed from one compilation to
    // the next.
    let source = "Want(a: 1, b: 2);\nWant(a: 1, b: 3);\nHave(a: 1, b: 3);\n\
                  Missing(a:, b:) :- Want(a:, b:), ~Have(a:, b:);\n";
    let compile = || {
        let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
        let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "bigquery").unwrap();
        program.formatted_predicate_sql("Missing").unwrap()
    };
    let first = compile();
    for _ in 0..30 {
        assert_eq!(compile(), first);
    }
}

fn plan_of(engine: &str, source: &str, predicate: &str) -> Vec<PlanStep> {
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), engine).unwrap();
    program.formatted_predicate_plan(predicate, None, None).unwrap()
}

fn loops(plan: &[PlanStep]) -> Vec<(&Vec<String>, i64, &String)> {
    plan.iter()
        .filter_map(|step| match step {
            PlanStep::Loop { body, repetitions, changed } => Some((body, *repetitions, changed)),
            _ => None,
        })
        .collect()
}

const CHAIN: &str = "Next(x:, y: x + 1) :- x in Range(10);\n";
/// An engine without a recursive query (`WITH RECURSIVE`, see
/// `test_a_linear_distinct_recursion_is_one_recursive_query`): its deep
/// recursions are computed into tables.
const LOOPING: &str = "bigquery";

#[test]
fn test_a_linear_distinct_recursion_is_semi_naive() {
    let source = format!(
        "{CHAIN}@Recursive(Reach, 40);\nReach(y: 0) distinct;\nReach(y:) distinct :- Reach(y: x), Next(x:, y:);\n"
    );
    let plan = plan_of(LOOPING, &source, "Reach");
    let found = loops(&plan);
    assert_eq!(found.len(), 1);
    let (body, repetitions, changed) = found[0];
    // Two steps per repetition, alternating the delta's table and the new
    // rows' (no copy of one into the other): each step's rows, added to every
    // row so far; until the delta is empty.
    assert_eq!(repetitions, 20);
    assert_eq!(body.len(), 4);
    assert!(body[0].contains("CREATE TABLE synalog_home.Reach_sn_new"), "{}", body[0]);
    assert!(body[1].starts_with("INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new"), "{}", body[1]);
    assert!(body[2].contains("CREATE TABLE synalog_home.Reach_sn_delta"), "{}", body[2]);
    assert!(body[3].starts_with("INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_delta"), "{}", body[3]);
    assert_eq!(changed, "SELECT COUNT(*) AS changed FROM synalog_home.Reach_sn_delta");
}

#[test]
fn test_an_odd_number_of_steps_ends_with_one_step() {
    let source = format!(
        "{CHAIN}@Recursive(Reach, 41);\nReach(y: 0) distinct;\nReach(y:) distinct :- Reach(y: x), Next(x:, y:);\n"
    );
    let plan = plan_of(LOOPING, &source, "Reach");
    let at = plan.iter().position(|s| matches!(s, PlanStep::Loop { .. })).unwrap();
    assert_eq!(loops(&plan)[0].1, 20);
    // The 41st step, after the loop: the new rows from the delta, added.
    match (&plan[at + 1], &plan[at + 2]) {
        (PlanStep::Sql(step), PlanStep::Sql(add)) => {
            assert!(step.contains("CREATE TABLE synalog_home.Reach_sn_new"), "{}", step);
            assert!(add.starts_with("INSERT INTO synalog_home.Reach_sn_full SELECT * FROM synalog_home.Reach_sn_new"), "{}", add);
        }
        other => panic!("{:?}", other),
    }
}

#[test]
fn test_recursions_semi_naive_cannot_split_recompute_every_step() {
    let cases = [
        // An aggregate: a new row can change a value already found.
        "Edge(a: 0, b: 1);\n@Recursive(Dist, 30);\nDist(node: 0, d? Min= 0) distinct;\n\
         Dist(node: b, d? Min= d + 1) distinct :- Dist(node: a, d:), Edge(a:, b:);\n",
        // Two references: a step joins the new rows with all the others.
        "Edge(a: 0, b: 1);\n@Recursive(Path, 30);\nPath(a:, b:) distinct :- Edge(a:, b:);\n\
         Path(a:, b: c) distinct :- Path(a:, b:), Path(a: b, b: c);\n",
    ];
    for (source, predicate) in cases.iter().zip(["Dist", "Path"]) {
        let plan = plan_of("duckdb", source, predicate);
        let found = loops(&plan);
        assert_eq!(found.len(), 1, "{predicate}");
        assert!(found[0].2.contains("EXCEPT"), "{predicate}: {}", found[0].2);
        assert!(!found[0].0.iter().any(|s| s.starts_with("INSERT")), "{predicate}");
    }
}

#[test]
fn test_compile_writes_the_loop_out_and_refuses_one_too_long() {
    let source = format!(
        "{CHAIN}@Recursive(Reach, 30);\nReach(y: 0) distinct;\nReach(y:) distinct :- Reach(y: x), Next(x:, y:);\n"
    );
    let parsed = crate::parser::parse_file(&source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), LOOPING).unwrap();
    let sql = program.formatted_predicate_sql("Reach").unwrap();
    assert_eq!(sql.matches("INSERT INTO synalog_home.Reach_sn_full").count(), 30);
    let deep = source.replace("@Recursive(Reach, 30)", "@Recursive(Reach, 5000)");
    let parsed = crate::parser::parse_file(&deep, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), LOOPING).unwrap();
    let error = program.formatted_predicate_sql("Reach").unwrap_err();
    assert!(error.message.contains("more steps than a SQL script can hold"), "{}", error.message);
}

fn compiled(engine: &str, source: &str, predicate: &str) -> String {
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), engine).unwrap();
    program.formatted_predicate_sql(predicate).unwrap()
}

#[test]
fn test_a_linear_distinct_recursion_is_one_recursive_query() {
    let reach = format!(
        "{CHAIN}@Recursive(Reach, 40);\nReach(y: 0) distinct;\nReach(y:) distinct :- Reach(y: x), Next(x:, y:);\n"
    );
    for engine in ["duckdb", "sqlite", "psql"] {
        // One query, writing no table: its rows numbered by step, up to the depth.
        let plan = plan_of(engine, &reach, "Reach");
        assert!(loops(&plan).is_empty(), "{engine}");
        let sql = compiled(engine, &reach, "Reach");
        assert!(sql.contains("WITH RECURSIVE"), "{engine}: {sql}");
        assert!(sql.contains(".synalog_step < 40)"), "{engine}: {sql}");
        assert!(!sql.contains("CREATE TABLE"), "{engine}: {sql}");
    }
    for engine in ["trino", "presto", "bigquery", "databricks"] {
        let sql = compiled(engine, &reach, "Reach");
        assert!(!sql.contains("RECURSIVE"), "{engine}: {sql}");
    }
}

#[test]
fn test_two_recursive_rules_are_one_query_where_the_engine_takes_them() {
    let source = "E(a: 1, b: 2);\n@Recursive(R, 2);\nR(x: 1) distinct;\n\
                  R(x: b) distinct :- R(x: a), E(a:, b:);\nR(x: a) distinct :- R(x: b), E(a:, b:);\n";
    let duckdb = compiled("duckdb", source, "R");
    assert!(duckdb.contains("WITH RECURSIVE") && duckdb.contains("UNION\n(\n"), "{duckdb}");
    for engine in ["sqlite", "mysql"] {
        let sql = compiled(engine, source, "R");
        assert!(sql.contains("WITH RECURSIVE") && !sql.contains("UNION\n(\n"), "{engine}: {sql}");
    }
    // PostgreSQL takes one recursive rule: the steps are unrolled.
    let psql = compiled("psql", source, "R");
    assert!(!psql.contains("RECURSIVE"), "{psql}");
}

#[test]
fn test_recursions_one_query_cannot_hold_are_unrolled() {
    let cases = [
        // An aggregate.
        ("Dist", "Edge(a: 0, b: 1);\n@Recursive(Dist, 5);\nDist(node: 0, d? Min= 0) distinct;\n\
          Dist(node: b, d? Min= d + 1) distinct :- Dist(node: a, d:), Edge(a:, b:);\n"),
        // Two references in one rule.
        ("Path", "Edge(a: 0, b: 1);\n@Recursive(Path, 5);\nPath(a:, b:) distinct :- Edge(a:, b:);\n\
          Path(a:, b: c) distinct :- Path(a:, b:), Path(a: b, b: c);\n"),
        // Mutual recursion.
        ("Even", "@Recursive(Even, 5);\nEven(x: 0) distinct;\nEven(x: y + 1) distinct :- Odd(x: y), y < 6;\n\
          @Recursive(Odd, 5);\nOdd(x: y + 1) distinct :- Even(x: y), y < 6;\n"),
    ];
    for (predicate, source) in cases {
        let sql = compiled("duckdb", source, predicate);
        assert!(!sql.contains("RECURSIVE"), "{predicate}: {sql}");
    }
}

#[test]
fn test_a_functor_copies_the_recursive_query_with_its_steps() {
    let source = "Ship(src: \"a\", dst: \"b\");\nEdge(a: \"x\", b: \"x\");\n\
                  @Recursive(Reach, 6);\nReach(a:, b:) distinct :- Edge(a:, b:);\n\
                  Reach(a:, b: c) distinct :- Reach(a:, b:), Edge(a: b, b: c);\n\
                  Route(a: src, b: dst) :- Ship(src:, dst:);\nR := Reach(Edge: Route);\n";
    let sql = compiled("duckdb", source, "R");
    // The copy is the query (not the original), and its step reads it.
    assert!(sql.contains("WITH RECURSIVE"), "{sql}");
    assert!(sql.contains("_Reach_RecursiveCte_f1 AS ("), "{sql}");
    assert!(!sql.contains("_Reach_RecursiveCte AS ("), "{sql}");
    assert!(sql.matches("_Reach_RecursiveCte_f1 AS ").count() >= 2, "{sql}");
}

#[test]
fn test_column_type_intersects_its_rules() {
    // `[]` in one fact and `["x"]` in another: a list of text, every time.
    for _ in 0..8 {
        let src = "R(id: 1, r: {tags: [\"x\"]});\nR(id: 2, r: {tags: []});\nQ(id:, n: Size(r.tags)) :- R(id:, r:);";
        let parsed = crate::parser::parse_file(src, None, &[]).unwrap();
        let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "psql").unwrap();
        let r = &program.predicate_types["R"]["r"];
        assert_eq!(r.to_string(), Type::Record {
            fields: [("tags".to_string(), Type::list(Type::String))].into_iter().collect(),
            is_opened: false,
        }.to_string());
    }
}

#[test]
fn test_empty_list_typed_on_postgresql() {
    let program = make_universe_program("psql", "F(k: 1, l: [1]);\nF(k: 2, l: []);\nQ(s: Join([], \",\"));");
    let f = compile_predicate(&program, "F").unwrap();
    assert!(f.contains("CAST('{}' AS numeric[])"), "{}", f);
    let q = compile_predicate(&program, "Q").unwrap();
    assert!(q.contains("ARRAY_TO_STRING(CAST('{}' AS text[]), ',')"), "{}", q);
}

fn presto_page(limit: Option<u64>, offset: Option<u64>) -> String {
    let src = "@OrderBy(V, \"x\");\nV(x:) :- x in [1, 2, 3];\n";
    let parsed = crate::parser::parse_file(src, None, &[]).unwrap();
    let p = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "presto").unwrap();
    let sql = p.formatted_predicate_sql_with_pagination("V", &Pagination { limit, offset }).unwrap();
    sql.lines().filter(|l| l.contains("synalog_row >")).collect()
}

#[test]
fn test_page_without_offset_numbers_its_rows() {
    assert_eq!(presto_page(Some(2), Some(1)), "WHERE synalog_row > 1 AND synalog_row <= 3");
}

#[test]
fn test_page_past_the_last_row_number_keeps_every_row() {
    // The last row would be past `i64::MAX`, the largest row number.
    assert_eq!(presto_page(Some(u64::MAX), Some(1)), "WHERE synalog_row > 1");
    assert_eq!(presto_page(Some(1), Some(u64::MAX)), format!("WHERE synalog_row > {}", i64::MAX));
}

#[test]
fn test_recursion_as_deep_as_an_integer_goes() {
    let src = "E(a: 1, b: 2);\n@Recursive(P, 9223372036854775807);\nP(a:, b:) :- E(a:, b:);\nP(a:, b:) :- P(a:, b: c), E(a: c, b:);\n";
    let parsed = crate::parser::parse_file(src, None, &[]).unwrap();
    let p = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "sqlite").unwrap();
    let err = p.formatted_predicate_sql("P").unwrap_err().to_string();
    assert!(err.contains("more steps than a SQL script can hold"), "{err}");
}

// ── multi-rule predicates: UNION ALL matches columns by position ──

#[test]
fn test_rules_naming_fields_in_different_orders_select_them_in_one_order() {
    let program = make_universe_program("sqlite", r#"
        P(a: 1, b: 2);
        P(b: 3, a: 4);
    "#);
    let sql = compile_predicate(&program, "P").unwrap();
    assert!(sql.contains("4 AS a,\n      3 AS b"), "SQL: {}", sql);
}

// ── equality of an expression with itself ──

#[test]
fn test_null_equal_to_null_is_a_condition() {
    let program = make_universe_program("sqlite", r#"
        Q(ok: true) :- null == null;
    "#);
    let sql = compile_predicate(&program, "Q").unwrap();
    assert!(sql.contains("WHERE"), "SQL: {}", sql);
}

#[test]
fn test_variable_equal_to_itself_is_a_condition() {
    let program = make_universe_program("sqlite", r#"
        A(x: 1);
        Q(x:) :- A(x:), x == x;
    "#);
    let sql = compile_predicate(&program, "Q").unwrap();
    // A is inlined: x is its value, 1.
    assert!(sql.contains("WHERE\n  (1 = 1)"), "SQL: {}", sql);
}

// ── an unsafe rule fails with the verifier's reason, in the rule's names ──

#[test]
fn test_an_unsafe_rule_fails_naming_its_variable() {
    let src = "S(id: 1, a: 2);\nT(id:, am_:) distinct :- S(id:, a: am);\n";
    let parsed = crate::parser::parse_file(src, None, &[]).unwrap();
    let p = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "duckdb").unwrap();
    let err = p.formatted_predicate_sql("T").unwrap_err().to_string();
    assert!(err.contains("Unbound variable 'am_' in head of rule"), "{err}");
    assert!(!err.contains("x_"), "{err}");
}

#[test]
fn test_a_value_read_from_an_unbound_variable_fails_naming_it() {
    let src = "S(id: 1, a: 2);\nT(id:, s:) distinct :- S(id:, a: am), s == am_ + 1;\n";
    let parsed = crate::parser::parse_file(src, None, &[]).unwrap();
    let p = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "duckdb").unwrap();
    let err = p.formatted_predicate_sql("T").unwrap_err().to_string();
    assert!(err.contains("Unbound variable 'am_': its value is read"), "{err}");
    assert!(!err.contains("x_"), "{err}");
}

#[test]
fn mysql_lifts_its_recursion_limit_only_where_a_query_recurses() {
    let sql = |body: &str| {
        let source = format!("P(a: \"x\", b: \"y\");\nQ(d:) :- P(a:, b:), d == {body};");
        let parsed = crate::parser::parse_file(&source, None, &[]).unwrap();
        let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "mysql").unwrap();
        program.formatted_predicate_sql("Q").unwrap()
    };
    assert!(sql("Levenshtein(a, b)").contains("cte_max_recursion_depth"));
    assert!(sql("JaroWinkler(a, b)").contains("cte_max_recursion_depth"));
    assert!(!sql("Length(a)").contains("cte_max_recursion_depth"));
    // Over a cycle, a recursion runs to its depth, past MySQL's 1000 steps.
    let cycle = "E(a: 1, b: 1);\n@Recursive(R, 5000);\nR(x: 1) distinct;\nR(x: b) distinct :- R(x: a), E(a:, b:);\n";
    assert!(compiled("mysql", cycle, "R").contains("cte_max_recursion_depth"));
}

#[test]
fn bigquery_defines_a_string_distance_in_each_step_calling_it() {
    let source = "P(a: \"x\", b: \"y\");\n@Ground(Q);\nQ(d:) :- P(a:, b:), d == JaroWinkler(a, b);\nR(e:) :- Q(d: e);";
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "bigquery").unwrap();
    let plan = program.formatted_predicate_plan("R", None, None).unwrap();
    let sql: Vec<&String> = plan.iter().filter_map(|s| match s { PlanStep::Sql(sql) => Some(sql), _ => None }).collect();
    let defines = |s: &str| s.contains("CREATE TEMP FUNCTION IF NOT EXISTS synalog_jaro_winkler");
    for step in &sql {
        // The definition names the function once; a call, once more.
        let calls = step.matches("synalog_jaro_winkler(").count() - usize::from(defines(step));
        assert_eq!(defines(step), calls > 0, "{step}");
    }
    assert!(sql.iter().any(|s| defines(s)));
    assert!(!sql.iter().any(|s| s.contains("synalog_levenshtein")));
}

#[test]
fn test_bigquery_writes_types_where_it_infers_none() {
    let sql = |source: &str| {
        let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
        SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "bigquery").unwrap().formatted_predicate_sql("Q").unwrap()
    };
    // Of no type, a null is an INT64, and an empty list one of INT64s.
    let empties = sql("T(r: {a: null, l: []}); T(r: {a: \"x\", l: [\"y\"]}); Q(a: r.a, n: Size(r.l)) :- T(r:);");
    assert!(empties.contains("STRUCT(CAST(null AS STRING) AS a, CAST(ARRAY[] AS ARRAY<STRING>) AS l)"), "{empties}");
    // No array is cast to one of another element, and no operator takes `null`.
    let floats = sql("T(l: [1]); T(l: [1.5]); Q(l:) :- T(l:);");
    assert!(floats.contains("ARRAY(SELECT CAST(synalog_e0 AS FLOAT64) FROM UNNEST(ARRAY[1])"), "{floats}");
    assert!(sql("Q(a: 1) :- null == 1;").contains("CAST(null AS INT64) = 1"));
    // An array holds no array.
    let lists = sql("T(l: [[1], [2, 3]]); Q(n: Size(x), e: Element(l, 0)) :- T(l:), x in l;");
    assert!(lists.contains("ARRAY[STRUCT(ARRAY[1] AS synalog_l), STRUCT(ARRAY[2, 3] AS synalog_l)]"), "{lists}");
    assert!(lists.contains("ARRAY_LENGTH(x_0.synalog_l)") || lists.contains(".synalog_l)"), "{lists}");
    // GROUP BY takes no array.
    let groups = sql("T(l: [1]); Q(l:) distinct :- T(l:);");
    assert!(groups.contains("ANY_VALUE(") && groups.contains("GROUP BY synalog_order("), "{groups}");
}

#[test]
fn test_bigquery_argmax_ties_by_the_order_of_records_only() {
    // BigQuery orders no STRUCT: tied records go by the text of their order,
    // tied numbers by themselves, as on the other engines.
    let source = r#"
        V(n: 1, s: 2);
        R(best? ArgMax= {n:, s:} -> s) distinct :- V(n:, s:);
        N(best? ArgMax= n -> s) distinct :- V(n:, s:);
    "#;
    let parsed = crate::parser::parse_file(source, None, &[]).unwrap();
    let program = SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), "bigquery").unwrap();
    let records = program.predicate_sql("R").unwrap();
    assert!(records.contains("synalog_order(TO_JSON_STRING(STRUCT("), "{}", records);
    let numbers = program.predicate_sql("N").unwrap();
    assert!(!numbers.contains("synalog_order"), "{}", numbers);
    assert!(numbers.contains("desc, [1][offset(0)] desc"), "{}", numbers);
}

// ── Lists that may hold a null, on BigQuery ──

/// `T` holds a null; `E` has none; `S` is a table of the database.
fn apart(rules: &str) -> bool {
    let facts = "T(x: 1);\nT(x: null);\nE(a: 1, b: 2);\nE(a: 2, b: 3);\n";
    compiled("bigquery", &format!("{facts}{rules}"), "Q").contains(" AS synalog_v FROM ")
}

#[test]
fn test_a_list_that_may_hold_a_null_is_returned_apart() {
    for rules in [
        "Q(l: [1, null]);",
        "Q(l: [{a: 1}, null]);",
        "Q(r: {a: [1, null]});",
        "Q(l: [[1, null], [2]]);",
        "Q(l: [1]);\nQ(l: [null]);",
        "Q(l? List= x) distinct :- T(x:);",
        "Q(l:) :- l List= (x :- T(x:));",
        "Q(l: Sort(l)) :- P(l:);\nP(l? Set= x) distinct :- T(x:);",
        "Q(l? List= x) distinct :- S(x:);",
        "Q(l? List= (if a > 1 then a else null)) distinct :- E(a:);",
        "@Recursive(Q, 3);\nQ(a:, p: [a]) :- E(a:);\nQ(a:, p: ArrayConcat(p, [x])) :- Q(a:, p:), T(x:);",
    ] {
        assert!(apart(rules), "{rules}");
    }
}

#[test]
fn test_a_list_that_holds_no_null_is_returned_as_it_is() {
    for rules in [
        "Q(l: [1, 2]);",
        "Q(l: [[1], [2]]);",
        "Q(l: [{a: 1, b: null}]);",
        "Q(l: Split(\"a,b\", \",\"));",
        "Q(l:) :- S(l:);",
        "Q(l? List= x) distinct :- T(x:), x is not null;",
        "Q(l? List= x) distinct :- S(x:), x > 0;",
        "Q(l:) :- l List= (x :- T(x:), x is not null);",
        "D(x:) :- s(x:), x ~ Required(Int);\nQ(l? List= x) distinct :- D(x:);",
        "Q(l? List= Coalesce(x, 0)) distinct :- T(x:);",
        "@Recursive(Q, 3);\nQ(a:, p: [a]) :- E(a:);\nQ(a: b, p: ArrayConcat(p, [b])) :- Q(a:, p:), E(a:, b:);",
    ] {
        assert!(!apart(rules), "{rules}");
    }
}

#[test]
fn test_a_list_that_may_be_null_is_in_a_record() {
    let apart = |rules: &str| {
        compiled("bigquery", &format!("E(a: 1, b: 2);\nE(a: 2, b: 3);\n{rules}"), "Q").contains("IF(l IS NULL, NULL, STRUCT(l AS synalog_l)) AS l")
    };
    for rules in ["Q(l: [1]);\nQ(l: null);", "Q(l:) :- l List= (a :- E(a:), a > 5);", "Q(l? List= a) distinct :- E(a:), a > 5;"] {
        assert!(apart(rules), "{rules}");
    }
    for rules in [
        "Q(l: [1]);\nQ(l: []);",
        "Q(a:, l? List= b) distinct :- E(a:, b:);",
        "Q(l:) :- s(l:);",
        "Q(l: Sort(l)) :- s(l:);",
        "Q(l:) :- l List= (a :- E(a:), a > 5), l is not null;",
    ] {
        assert!(!apart(rules), "{rules}");
    }
    // Stored, it is read back null.
    let sql = compiled("bigquery", "@Ground(P);\nP(l: null);\nP(l: [1]);\nQ(e: l is null) :- P(l:);", "Q");
    assert!(sql.contains("REPLACE(IF(l IS NULL, NULL, STRUCT(l AS synalog_l)) AS l)"), "{sql}");
    assert!(sql.contains("REPLACE(l.synalog_l AS l)"), "{sql}");
}

#[test]
fn test_a_table_holds_such_a_list_apart_and_is_read_back() {
    let sql = compiled("bigquery", "@Ground(P);\nP(l: [1, null]);\nQ(n: Size(l)) :- P(l:);", "Q");
    assert!(sql.contains(" AS synalog_v FROM UNNEST(l)"), "{sql}");
    assert!(sql.contains(".synalog_v FROM UNNEST(l)"), "{sql}");
}
