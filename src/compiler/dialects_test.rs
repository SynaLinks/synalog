// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

use super::*;

// ── get() factory ──

#[test]
fn test_get_all_engines() {
    let engines = [
        "bigquery", "sqlite", "psql", "trino",
        "presto", "databricks", "duckdb", "clickhouse", "mysql",
    ];
    for engine in &engines {
        let d = get(engine).unwrap();
        assert_eq!(d.name(), *engine);
    }
}

#[test]
fn test_get_unknown_engine() {
    assert!(get("unknown_engine").is_err());
}

// ── library_program ──

#[test]
fn test_library_program_non_empty() {
    let engines = [
        "bigquery", "sqlite", "psql", "trino",
        "presto", "databricks", "duckdb", "clickhouse", "mysql",
    ];
    for engine in &engines {
        let d = get(engine).unwrap();
        let lib = d.library_program();
        assert!(!lib.is_empty(), "{} should have a library program", engine);
        assert!(
            lib.contains("->"),
            "{} library should define the arrow operator",
            engine
        );
    }
}

#[test]
fn test_library_program_parseable() {
    let engines = [
        "bigquery", "sqlite", "psql", "trino",
        "presto", "databricks", "duckdb", "clickhouse", "mysql",
    ];
    for engine in &engines {
        let d = get(engine).unwrap();
        let lib = d.library_program();
        let result = crate::parser::parse_file(lib, None, &[]);
        assert!(
            result.is_ok(),
            "{} library should parse without errors: {:?}",
            engine,
            result.err()
        );
    }
}

// ── decorate_combine_rule ──

#[test]
fn test_bigquery_no_decorate_combine() {
    let d = get("bigquery").unwrap();
    assert!(!d.decorate_combine_rule());
}

#[test]
fn test_sqlite_decorate_combine() {
    let d = get("sqlite").unwrap();
    assert!(d.decorate_combine_rule());
}

#[test]
fn test_trino_no_decorate_combine() {
    let d = get("trino").unwrap();
    assert!(!d.decorate_combine_rule());
}

#[test]
fn test_presto_no_decorate_combine() {
    let d = get("presto").unwrap();
    assert!(!d.decorate_combine_rule());
}

#[test]
fn test_databricks_no_decorate_combine() {
    let d = get("databricks").unwrap();
    assert!(!d.decorate_combine_rule());
}

#[test]
fn test_psql_decorate_combine() {
    // Default is true
    let d = get("psql").unwrap();
    assert!(d.decorate_combine_rule());
}

#[test]
fn test_duckdb_decorate_combine() {
    let d = get("duckdb").unwrap();
    assert!(d.decorate_combine_rule());
}

// ── is_postgresqlish ──

#[test]
fn test_duckdb_postgresqlish() {
    let d = get("duckdb").unwrap();
    assert!(d.is_postgresqlish());
}

#[test]
fn test_psql_postgresqlish() {
    let d = get("psql").unwrap();
    assert!(d.is_postgresqlish());
}

#[test]
fn test_bigquery_not_postgresqlish() {
    let d = get("bigquery").unwrap();
    assert!(!d.is_postgresqlish());
}

#[test]
fn test_sqlite_not_postgresqlish() {
    let d = get("sqlite").unwrap();
    assert!(!d.is_postgresqlish());
}

#[test]
fn test_trino_not_postgresqlish() {
    let d = get("trino").unwrap();
    assert!(!d.is_postgresqlish());
}

// ── cascading_deletion_word ──

#[test]
fn test_psql_cascading_deletion() {
    let d = get("psql").unwrap();
    assert_eq!(d.cascading_deletion_word(), " CASCADE");
}

#[test]
fn test_sqlite_no_cascading_deletion() {
    let d = get("sqlite").unwrap();
    assert_eq!(d.cascading_deletion_word(), "");
}

#[test]
fn test_bigquery_no_cascading_deletion() {
    let d = get("bigquery").unwrap();
    assert_eq!(d.cascading_deletion_word(), "");
}

// ── subscript ──

#[test]
fn test_sqlite_subscript_table() {
    let d = get("sqlite").unwrap();
    assert_eq!(d.subscript("t", "col", true), "t.col");
}

#[test]
fn test_sqlite_subscript_record() {
    let d = get("sqlite").unwrap();
    assert_eq!(d.subscript("r", "field", false), "JSON_EXTRACT(r, \"$.field\")");
}

#[test]
fn test_bigquery_subscript() {
    let d = get("bigquery").unwrap();
    assert_eq!(d.subscript("r", "field", true), "r.field");
    assert_eq!(d.subscript("r", "field", false), "r.field");
}

#[test]
fn test_psql_subscript() {
    let d = get("psql").unwrap();
    assert_eq!(d.subscript("r", "field", false), "(r).field");
}

#[test]
fn test_trino_subscript() {
    let d = get("trino").unwrap();
    assert_eq!(d.subscript("r", "field", false), "IF(r IS NULL, NULL, r.field)");
    assert_eq!(d.subscript("T.r", "field", false), "T.r.field");
}

#[test]
fn test_duckdb_subscript() {
    let d = get("duckdb").unwrap();
    assert_eq!(d.subscript("r", "field", true), "r.field");
    assert_eq!(d.subscript("r", "field", false), "r.field");
}

#[test]
fn test_presto_subscript() {
    let d = get("presto").unwrap();
    assert_eq!(d.subscript("r", "field", false), "r.field");
}

#[test]
fn test_databricks_subscript() {
    let d = get("databricks").unwrap();
    assert_eq!(d.subscript("r", "field", false), "r.field");
}

// ── group_by_spec ──

#[test]
fn test_group_by_specs() {
    assert_eq!(get("bigquery").unwrap().group_by_spec_by(), GroupBySpec::Name);
    assert_eq!(get("sqlite").unwrap().group_by_spec_by(), GroupBySpec::Expr);
    assert_eq!(get("trino").unwrap().group_by_spec_by(), GroupBySpec::Index);
    assert_eq!(get("presto").unwrap().group_by_spec_by(), GroupBySpec::Index);
    assert_eq!(get("databricks").unwrap().group_by_spec_by(), GroupBySpec::Index);
    assert_eq!(get("psql").unwrap().group_by_spec_by(), GroupBySpec::Expr);
    assert_eq!(get("duckdb").unwrap().group_by_spec_by(), GroupBySpec::Expr);
}

// ── record_literal ──

#[test]
fn test_record_literal_bigquery() {
    let d = get("bigquery").unwrap();
    let fields = [("a", "1", &Type::Number, None), ("b", "'x'", &Type::String, None)];
    assert_eq!(d.record_literal(&fields), "STRUCT(1 AS a, 'x' AS b)");
}

#[test]
fn test_record_literal_sqlite() {
    let d = get("sqlite").unwrap();
    let fields = [("a", "1", &Type::Number, None), ("b", "'x'", &Type::String, None)];
    assert_eq!(d.record_literal(&fields), "JSON_OBJECT('a', 1, 'b', 'x')");
}

#[test]
fn test_record_literal_duckdb() {
    let d = get("duckdb").unwrap();
    let fields = [("a", "1", &Type::Number, None), ("b", "'x'", &Type::String, None)];
    assert_eq!(d.record_literal(&fields), "{a: 1, b: 'x'}");
}

#[test]
fn test_record_literal_psql() {
    // PostgreSQL casts to a declared composite type (defined in the preamble);
    // values are ordered to match the type's canonical (sorted) field order.
    let d = get("psql").unwrap();
    let fields = [("a", "1", &Type::Number, None), ("b", "'x'", &Type::String, None)];
    let ty = Type::Record {
        fields: [("a".to_string(), Type::Number), ("b".to_string(), Type::String)]
            .into_iter()
            .collect(),
        is_opened: false,
    };
    assert_eq!(
        d.record_literal(&fields),
        format!("ROW(1, 'x')::{}", record_type_name(&ty))
    );
}

#[test]
fn test_record_literal_trino() {
    let d = get("trino").unwrap();
    let fields = [("a", "1", &Type::Number, None)];
    assert_eq!(d.record_literal(&fields), "CAST(ROW(1) AS ROW(a double))");
}

#[test]
fn test_record_literal_presto() {
    let d = get("presto").unwrap();
    let fields = [("a", "1", &Type::Number, None)];
    assert_eq!(d.record_literal(&fields), "CAST(ROW(1) AS ROW(a double))");
}

#[test]
fn test_record_literal_databricks() {
    let d = get("databricks").unwrap();
    let fields = [("a", "1", &Type::Number, None)];
    assert_eq!(d.record_literal(&fields), "STRUCT(1 AS a)");
}

#[test]
fn test_record_literal_trino_nested() {
    // Nested records recurse into ROW(...) types, fields canonically sorted.
    let d = get("trino").unwrap();
    let contact = Type::Record {
        fields: [("email".to_string(), Type::String), ("phone".to_string(), Type::String)]
            .into_iter()
            .collect(),
        is_opened: false,
    };
    let fields = [
        ("name", "'Alice'", &Type::String, None),
        ("contact", "CAST(ROW('e', 'p') AS ROW(email varchar, phone varchar))", &contact, None),
    ];
    assert_eq!(
        d.record_literal(&fields),
        "CAST(ROW(CAST(ROW('e', 'p') AS ROW(email varchar, phone varchar)), 'Alice') \
         AS ROW(contact ROW(email varchar, phone varchar), name varchar))"
    );
}

// ── unnest_phrase ──

#[test]
fn test_unnest_phrases() {
    assert_eq!(get("bigquery").unwrap().unnest_phrase(), "UNNEST({0}) as {1}");
    assert_eq!(get("sqlite").unwrap().unnest_phrase(), "JSON_EACH({0}) as {1}");
    assert_eq!(get("psql").unwrap().unnest_phrase(), "UNNEST({0}) as {1}");
    assert_eq!(get("trino").unwrap().unnest_phrase(), "UNNEST(TRANSFORM({0}, synalog_e -> ROW(synalog_e))) as pushkin({1})");
    assert_eq!(get("presto").unwrap().unnest_phrase(), "UNNEST(TRANSFORM({0}, synalog_e -> ROW(synalog_e))) as pushkin({1})");
    assert!(get("duckdb").unwrap().unnest_phrase().contains("unnest"));
    assert!(get("databricks").unwrap().unnest_phrase().contains("explode"));
}

// ── array_phrase ──

#[test]
fn test_array_phrases() {
    assert_eq!(get("bigquery").unwrap().array_phrase(), "ARRAY[%s]");
    assert_eq!(get("sqlite").unwrap().array_phrase(), "JSON_ARRAY(%s)");
    assert_eq!(get("psql").unwrap().array_phrase(), "ARRAY[%s]");
    assert_eq!(get("trino").unwrap().array_phrase(), "ARRAY[%s]");
    assert_eq!(get("presto").unwrap().array_phrase(), "ARRAY[%s]");
    assert_eq!(get("duckdb").unwrap().array_phrase(), "[%s]");
    assert_eq!(get("databricks").unwrap().array_phrase(), "ARRAY(%s)");
}

// ── predicate_literal ──

#[test]
fn test_predicate_literal_bigquery() {
    let d = get("bigquery").unwrap();
    assert_eq!(d.predicate_literal("Foo"), "STRUCT(\"Foo\" AS predicate_name)");
}

#[test]
fn test_predicate_literal_default() {
    // Default implementation wraps in single quotes
    let d = get("sqlite").unwrap();
    let result = d.predicate_literal("Foo");
    assert!(result.contains("Foo"), "Got: {}", result);
}

// ── str_literal ──

#[test]
fn test_str_literal_default() {
    let d = get("sqlite").unwrap();
    assert_eq!(d.str_literal("hello"), "'hello'");
}

#[test]
fn test_str_literal_escapes_quotes() {
    let d = get("duckdb").unwrap();
    // DuckDB uses standard `'...'` literals with `''` quote escaping (matches
    // upstream and every other engine; the old non-standard `E'...'` prefix was
    // removed — see DEVIATIONS.md).
    assert_eq!(d.str_literal("it's"), "'it''s'");
}

#[test]
fn test_str_literal_default_escapes() {
    let d = get("bigquery").unwrap();
    // BigQuery uses double-quoted string literals (matching Python's json.dumps).
    assert_eq!(d.str_literal("it's"), "\"it's\"");
}

// ── built_in_functions ──

#[test]
fn test_sqlite_built_in_functions() {
    let d = get("sqlite").unwrap();
    let f = d.built_in_functions();
    assert!(f.contains_key("Format"), "SQLite should have Format");
    assert!(f.contains_key("Least"), "SQLite should have Least");
    assert!(f.contains_key("Greatest"), "SQLite should have Greatest");
    assert!(f.contains_key("DateAddDay"), "SQLite should have DateAddDay");
}

#[test]
fn databricks_split_reads_its_separator_literally() {
    // Spark's SPLIT takes a regular expression; the separator is escaped.
    let d = get("databricks").unwrap();
    let f = d.built_in_functions();
    assert!(f["Split"].contains("REGEXP_REPLACE({1}"), "{}", f["Split"]);
}

#[test]
fn test_psql_built_in_functions() {
    let d = get("psql").unwrap();
    let f = d.built_in_functions();
    assert!(f.contains_key("Log"), "psql should have Log");
    assert!(f.contains_key("Split"), "psql should have Split");
    assert!(f.contains_key("AnyValue"), "psql should have AnyValue");
}

#[test]
fn test_duckdb_built_in_functions() {
    let d = get("duckdb").unwrap();
    let f = d.built_in_functions();
    assert!(f.contains_key("Log"), "duckdb should have Log");
    assert!(f.contains_key("Set"), "duckdb should have Set");
}

#[test]
fn test_bigquery_built_in_functions() {
    // BigQuery uses the base functions but Like and ILike, whose LIKE has no
    // ESCAPE clause (a backslash escapes already), Div, RegexpContains, and
    // Median, Quantile, Mode, the day arithmetic and the string distances, which
    // every engine writes its own way; Pow gives a float of numerics too; Set,
    // Sort and Unique put a NaN then a null last; the Synalog* ones are of its
    // library (ArgMin, Array...).
    let d = get("bigquery").unwrap();
    let f = d.built_in_functions();
    let mut keys = f.keys().collect::<Vec<_>>();
    keys.sort();
    assert_eq!(keys, vec![&"DateAddDay", &"DateDiffDay", &"Div", &"ILike", &"JaroWinkler", &"Levenshtein", &"Like", &"MagicalEntangle", &"Median", &"Mode", &"Pow", &"Quantile", &"RegexpContains", &"Set", &"Sort", &"SynalogAscending", &"SynalogDescending", &"SynalogHeld", &"SynalogItem", &"Unique"]);
    assert!(!f["Like"].contains("ESCAPE"));
    assert!(!f["ILike"].contains("ESCAPE"));
}

#[test]
fn like_escapes_with_a_backslash() {
    for engine in ["sqlite", "duckdb", "psql", "trino", "presto", "databricks"] {
        let d = get(engine).unwrap();
        let like = d.built_in_functions().get("Like").map(|s| s.to_string())
            .unwrap_or_else(|| crate::compiler::expr_translate::base_built_in_functions()["Like"].to_string());
        assert!(like.contains("ESCAPE"), "{engine}: {like}");
    }
}

// ── infix_operators ──

#[test]
fn test_sqlite_infix_operators() {
    let d = get("sqlite").unwrap();
    let ops = d.infix_operators();
    assert!(ops.contains_key("++"), "SQLite should override ++");
    assert!(ops.contains_key("%"), "SQLite should override %");
    assert!(ops.contains_key("in"), "SQLite should override in");
}

#[test]
fn test_bigquery_infix_operators() {
    let d = get("bigquery").unwrap();
    let ops = d.infix_operators();
    assert!(ops.contains_key("++"), "BigQuery should override ++");
}

#[test]
fn test_duckdb_infix_operators() {
    let d = get("duckdb").unwrap();
    let ops = d.infix_operators();
    assert!(ops.contains_key("in"), "DuckDB should override in");
    assert!(ops["in"].contains("list_contains"), "DuckDB 'in' should use list_contains");
}

#[test]
fn test_psql_infix_operators() {
    let d = get("psql").unwrap();
    let ops = d.infix_operators();
    assert!(ops.contains_key("in"), "psql should override in");
    assert!(ops["in"].contains("ANY"), "psql 'in' should use ANY()");
}

// ── Presto ──

#[test]
fn test_presto_built_in_functions() {
    let d = get("presto").unwrap();
    let f = d.built_in_functions();
    assert!(f.contains_key("Range"), "presto should have Range");
    assert!(f.contains_key("ToString"), "presto should have ToString");
    assert!(f.contains_key("AnyValue"), "presto should have AnyValue");
}

#[test]
fn test_presto_infix_operators() {
    let d = get("presto").unwrap();
    let ops = d.infix_operators();
    assert!(ops.contains_key("++"), "Presto should have ++");
    assert!(ops["++"].contains("CONCAT"), "Presto ++ should use CONCAT");
}

#[test]
fn test_presto_library_parseable() {
    let d = get("presto").unwrap();
    let lib = d.library_program();
    assert!(!lib.is_empty());
    let result = crate::parser::parse_file(lib, None, &[]);
    assert!(result.is_ok(), "Presto library should parse: {:?}", result.err());
}

#[test]
fn test_presto_not_postgresqlish() {
    let d = get("presto").unwrap();
    assert!(!d.is_postgresqlish());
}

#[test]
fn test_presto_cascading_deletion() {
    let d = get("presto").unwrap();
    assert_eq!(d.cascading_deletion_word(), "");
}

// ── Databricks ──

#[test]
fn test_databricks_built_in_functions() {
    let d = get("databricks").unwrap();
    let f = d.built_in_functions();
    assert!(f.contains_key("ToString"), "databricks should have ToString");
    assert!(f.contains_key("ToInt64"), "databricks should have ToInt64");
    assert!(f.contains_key("AnyValue"), "databricks should have AnyValue");
    assert!(f.contains_key("ILike"), "databricks should have ILike");
    assert!(f.contains_key("IsNull"), "databricks should have IsNull");
    // Spark/Databricks-specific overrides of the BigQuery defaults.
    assert_eq!(f.get("Range"), Some(&"FILTER(SEQUENCE(0, CAST({0} AS BIGINT)), x -> x < {0})"));
    assert_eq!(f.get("Size"), Some(&"ARRAY_SIZE(%s)"));
    assert_eq!(f.get("Element"), Some(&"(CASE WHEN {1} < 0 THEN NULL ELSE TRY_ELEMENT_AT({0}, CAST({1} AS INT) + 1) END)"));
    assert_eq!(f.get("Format"), Some(&"FORMAT_STRING(%s)"));
    assert_eq!(f.get("ArrayConcat"), Some(&"CONCAT({0}, {1})"));
    // `Length` (string length) is intentionally NOT overridden — it inherits
    // the default LENGTH; the old ARRAY_SIZE override was wrong for strings.
    assert!(!f.contains_key("Length"), "databricks must not override Length");
}

#[test]
fn test_databricks_infix_operators() {
    let d = get("databricks").unwrap();
    let ops = d.infix_operators();
    assert!(ops.contains_key("++"), "Databricks should have ++");
    assert!(ops.contains_key("in"), "Databricks should have in");
}

#[test]
fn test_databricks_library_parseable() {
    let d = get("databricks").unwrap();
    let lib = d.library_program();
    assert!(!lib.is_empty());
    let result = crate::parser::parse_file(lib, None, &[]);
    assert!(result.is_ok(), "Databricks library should parse: {:?}", result.err());
}

#[test]
fn test_databricks_not_postgresqlish() {
    let d = get("databricks").unwrap();
    assert!(!d.is_postgresqlish());
}

#[test]
fn test_databricks_cascading_deletion() {
    let d = get("databricks").unwrap();
    assert_eq!(d.cascading_deletion_word(), "");
}

// ── default trait method coverage ──

#[test]
fn test_default_predicate_literal() {
    // SQLite uses default predicate_literal
    let d = get("sqlite").unwrap();
    let result = d.predicate_literal("TestPred");
    assert!(result.contains("TestPred"), "Got: {}", result);
}

#[test]
fn test_default_str_literal_empty() {
    let d = get("sqlite").unwrap();
    assert_eq!(d.str_literal(""), "''");
}

#[test]
fn test_trino_cascading_deletion() {
    let d = get("trino").unwrap();
    assert_eq!(d.cascading_deletion_word(), "");
}

#[test]
fn test_duckdb_cascading_deletion() {
    let d = get("duckdb").unwrap();
    // DuckDB uses default (empty) cascading deletion
    assert_eq!(d.cascading_deletion_word(), "");
}

// ── regex_match_condition ──

#[test]
fn test_sqlite_regex_match_condition() {
    let d = get("sqlite").unwrap();
    assert_eq!(
        d.regex_match_condition("CAST(name AS TEXT)", "foo.*bar"),
        "CAST(name AS TEXT) REGEXP 'foo.*bar'"
    );
}

#[test]
fn test_psql_regex_match_condition() {
    let d = get("psql").unwrap();
    assert_eq!(
        d.regex_match_condition("CAST(name AS TEXT)", "foo.*bar"),
        "CAST(name AS TEXT) ~ 'foo.*bar'"
    );
}

#[test]
fn test_duckdb_regex_match_condition() {
    let d = get("duckdb").unwrap();
    assert_eq!(
        d.regex_match_condition("CAST(name AS TEXT)", "foo.*bar"),
        "regexp_matches(CAST(name AS TEXT), 'foo.*bar')"
    );
}

#[test]
fn test_bigquery_regex_match_condition() {
    // The pattern is the dialect's string literal: double-quoted here.
    let d = get("bigquery").unwrap();
    assert_eq!(
        d.regex_match_condition("CAST(name AS TEXT)", "foo.*bar"),
        "REGEXP_CONTAINS(CAST(name AS TEXT), \"foo.*bar\")"
    );
}

#[test]
fn test_trino_regex_match_condition() {
    let d = get("trino").unwrap();
    assert_eq!(
        d.regex_match_condition("CAST(name AS TEXT)", "foo.*bar"),
        "REGEXP_LIKE(CAST(name AS TEXT), 'foo.*bar')"
    );
}

#[test]
fn test_presto_regex_match_condition() {
    let d = get("presto").unwrap();
    assert_eq!(
        d.regex_match_condition("CAST(name AS TEXT)", "foo.*bar"),
        "REGEXP_LIKE(CAST(name AS TEXT), 'foo.*bar')"
    );
}

#[test]
fn test_databricks_regex_match_condition() {
    // The pattern is the dialect's string literal: double-quoted here.
    let d = get("databricks").unwrap();
    assert_eq!(
        d.regex_match_condition("CAST(name AS TEXT)", "foo.*bar"),
        "REGEXP_LIKE(CAST(name AS TEXT), \"foo.*bar\")"
    );
}

#[test]
fn test_regex_match_condition_escapes_single_quotes() {
    let engines = [
        "bigquery", "sqlite", "psql", "trino",
        "presto", "databricks", "duckdb", "clickhouse", "mysql",
    ];
    for engine in &engines {
        let d = get(engine).unwrap();
        // The pattern is written as the dialect's string literal.
        let result = d.regex_match_condition("col", "it's");
        assert!(
            result.contains(&d.str_literal("it's")),
            "{} should write the pattern as a literal, got: {}",
            engine,
            result
        );
    }
}

#[test]
fn nulls_sort_last_on_every_engine() {
    // Engines sorting nulls first in a direction get `NULLS LAST` there.
    for (engine, ascending_first, descending_first) in [
        ("sqlite", true, false),
        ("databricks", true, false),
        ("bigquery", true, false),
        ("psql", false, true),
        ("duckdb", false, false),
        ("trino", false, false),
        ("presto", false, false),
    ] {
        let d = crate::compiler::dialects::get(engine).unwrap();
        assert_eq!(d.nulls_first_by_default(false), ascending_first, "{engine} ascending");
        assert_eq!(d.nulls_first_by_default(true), descending_first, "{engine} descending");
    }
}

#[test]
fn a_string_literal_ends_where_any_statement_splitter_thinks() {
    // Whatever splits a script at semicolons outside quotes, knowing the
    // engine's backslash escapes or not, must find each literal's end at its
    // last character: otherwise text of the value would run as SQL.
    let payloads = [
        "'; DROP TABLE t; --", "\"; DROP TABLE t; --", "\\'; DROP TABLE t; --", "\\\"; DROP",
        "\\", "a\\", "''", "\"\"", "\\u0022; DROP", "$$; DROP $$", "`; DROP; `", "E'\\''",
    ];
    for engine in ["sqlite", "duckdb", "psql", "bigquery", "trino", "presto", "databricks"] {
        let d = get(engine).unwrap();
        for p in payloads {
            let lit = d.str_literal(p);
            let body = lit.strip_prefix('E').unwrap_or(&lit);
            let chars: Vec<char> = body.chars().collect();
            let quote = chars[0];
            // A naive scan: a doubled quote is one quote, a backslash is a character.
            let mut i = 1;
            let end = loop {
                if chars[i] == quote {
                    if i + 1 < chars.len() && chars[i + 1] == quote {
                        i += 2;
                        continue;
                    }
                    break i;
                }
                i += 1;
            };
            assert_eq!(end, chars.len() - 1, "{engine}: {p:?} written {lit}");
        }
    }
}

#[test]
fn test_sqlite_float_literals_read_exactly() {
    use crate::compiler::dialects::sqlite_float_literal;
    // Digits within 53 bits and a power of ten within 22: as written.
    assert_eq!(sqlite_float_literal("0.1"), "0.1");
    assert_eq!(sqlite_float_literal("342547.0843250365"), "342547.0843250365");
    assert_eq!(sqlite_float_literal("-2.5"), "-2.5");
    // More digits: the double's exact form.
    assert_eq!(sqlite_float_literal("4503599627370495.5"), "(CAST(9007199254740991 AS REAL) / 2)");
    assert_eq!(sqlite_float_literal("-4503599627370495.5"), "(-(CAST(9007199254740991 AS REAL) / 2))");
    assert_eq!(sqlite_float_literal("0.30000000000000004"), "(CAST(1351079888211149 AS REAL) / 4503599627370496)");
    // A power of ten beyond 22.
    let tiny = sqlite_float_literal("1.25e-30");
    assert!(tiny.contains("CAST(") && tiny.contains(" / 4611686018427387904)"), "{}", tiny);
    for text in ["4503599627370495.5", "0.30000000000000004", "1.25e-30", "1.5e40", "123456789012345.67"] {
        let expr = sqlite_float_literal(text);
        // The expression's value, computed as SQLite does: exact scalings.
        let value = eval_exact(&expr);
        assert_eq!(value, text.parse::<f64>().unwrap(), "{} -> {}", text, expr);
    }
}

#[cfg(test)]
fn eval_exact(expr: &str) -> f64 {
    let expr = expr.trim();
    if let Some(inner) = expr.strip_prefix("(-").and_then(|e| e.strip_suffix(')')) {
        return -eval_exact(inner);
    }
    if let Some(inner) = expr.strip_prefix("CAST(").and_then(|e| e.strip_suffix(" AS REAL)")) {
        return inner.parse::<u64>().unwrap() as f64;
    }
    if let Some(inner) = expr.strip_prefix('(').and_then(|e| e.strip_suffix(')')) {
        let at = inner.rfind([' ']).unwrap();
        let (left, factor) = (&inner[..at], inner[at + 1..].parse::<u64>().unwrap() as f64);
        let left = left.trim_end();
        let (left, op) = (&left[..left.len() - 2], &left[left.len() - 1..]);
        let l = eval_exact(left);
        return if op == "*" { l * factor } else { l / factor };
    }
    expr.parse().unwrap()
}

// ── ClickHouse ──

#[test]
fn clickhouse_literals_take_backslash_escapes() {
    let d = get("clickhouse").unwrap();
    assert_eq!(d.str_literal("it's"), "'it''s'");
    assert_eq!(d.str_literal("a\\b"), "'a\\\\b'");
}

#[test]
fn clickhouse_unnests_by_array_join_and_creates_memory_tables() {
    let d = get("clickhouse").unwrap();
    assert!(d.unnest_is_clause());
    assert!(d.unnest_phrase().starts_with("ARRAY JOIN"));
    assert_eq!(d.create_table_options(), " ENGINE = Memory");
    assert!(!get("trino").unwrap().unnest_is_clause());
    assert_eq!(get("trino").unwrap().create_table_options(), "");
}

#[test]
fn clickhouse_records_are_named_tuples() {
    let d = get("clickhouse").unwrap();
    let rec = d.record_literal(&[("b", "'x'", &Type::String, None), ("a", "1", &Type::Number, None)]);
    assert_eq!(rec, "CAST(tuple(1, 'x') AS Tuple(a Nullable(Float64), b Nullable(String)))");
    assert_eq!(d.subscript("r", "a", false), "tupleElement(r, 'a')");
    // An array has no null: a null list is an empty one of its elements' type.
    assert_eq!(
        d.typed_array("null", &Type::Number).as_deref(),
        Some("CAST(null AS Variant(Array(Nullable(Float64))))")
    );
}

#[test]
fn clickhouse_reads_a_correlated_count_of_nothing_as_zero() {
    assert!(get("clickhouse").unwrap().correlated_count_may_be_null());
    assert!(!get("duckdb").unwrap().correlated_count_may_be_null());
}

#[test]
fn mysql_orders_nulls_without_nulls_last() {
    let d = get("mysql").unwrap();
    assert!(!d.has_nulls_order());
    assert_eq!(d.nulls_ordered("k DESC", "k", false), "k IS NULL, k DESC");
    assert_eq!(d.nulls_ordered("k", "k", true), "k IS NOT NULL, k");
    // Every other engine writes standard SQL.
    assert_eq!(get("psql").unwrap().nulls_ordered("k", "k", false), "k NULLS LAST");
}

#[test]
fn mysql_casts_to_its_own_type_names() {
    let d = get("mysql").unwrap();
    assert_eq!(d.cast_type("INTEGER"), "SIGNED");
    assert_eq!(d.cast_type("text"), "CHAR");
    assert_eq!(d.cast_type("DECIMAL(10, 2)"), "DECIMAL(10, 2)");
    assert_eq!(get("trino").unwrap().cast_type("INTEGER"), "INTEGER");
}

#[test]
fn mysql_quotes_its_reserved_words() {
    let d = get("mysql").unwrap();
    assert_eq!(sql_column("rank", d.as_ref()), "\"rank\"");
    assert_eq!(sql_column("pages", d.as_ref()), "pages");
    assert_eq!(sql_column("rank", get("duckdb").unwrap().as_ref()), "rank");
}

#[test]
fn mysql_writes_a_decimal_literal_as_a_double() {
    let d = get("mysql").unwrap();
    assert_eq!(d.float_literal("1.5"), "1.5e0");
    assert_eq!(d.float_literal("2e10"), "2e10");
}

#[test]
fn every_engine_has_the_string_distances_naming_each_text_once() {
    // A text written once: nested calls would otherwise grow exponentially.
    for engine in SUPPORTED_ENGINES {
        let f = get(engine).unwrap().built_in_functions();
        for name in ["Levenshtein", "JaroWinkler"] {
            let template = f.get(name).unwrap_or_else(|| panic!("{engine} has no {name}"));
            assert_eq!(template.matches("{0}").count(), 1, "{engine} {name}");
            assert_eq!(template.matches("{1}").count(), 1, "{engine} {name}");
        }
    }
}

#[test]
fn test_a_line_break_stays_in_its_literal() {
    // BigQuery's "..." and Spark's '...' end at a line break written as it is.
    for engine in ["bigquery", "databricks"] {
        let literal = get(engine).unwrap().str_literal("a\nb\rc");
        assert_eq!(&literal[1..literal.len() - 1], r"a\nb\rc", "{engine}");
    }
}
