// Modified from: logica/compiler/universe.py
// Original authors: Evgeny Skvortsov et al. (Logica Team, Google LLC)
// Original work: Copyright 2020 Google LLC, licensed under the Apache License, Version 2.0.
// Modifications: Copyright 2025-2026 Yoan Sallami (Synalinks Team), licensed under the Apache License, Version 2.0.

use std::collections::{HashMap, HashSet};
use crate::parser::Json;
use crate::compiler::CompileResult;
use crate::compiler::CompileError;
use crate::compiler::dialects::is_nested;
use crate::compiler::type_inference::Type;
use crate::compiler::universe::IterationDef;
use crate::compiler::home_schema;

/// Known annotating predicates (matches Python's ANNOTATING_PREDICATES).
const ANNOTATING_PREDICATES: &[&str] = &[
    "@Limit", "@OrderBy", "@Ground", "@Flag", "@DefineFlag",
    "@NoInject", "@Make", "@CompileAsTvf", "@With", "@NoWith",
    "@CompileAsUdf", "@ResetFlagValue",
    "@Recursive", "@Iteration", "@BareAggregation",
    "@Assert", "@Key", crate::clingo::DIRECTIVE,
];

/// Parsed annotations from a Synalog program.
#[derive(Clone)]
pub struct Annotations {
    /// Raw annotation values per predicate: predicate_name → { annotation_key → value }
    pub annotations: HashMap<String, HashMap<String, Json>>,
    /// Compiled flag values (defaults merged with user overrides).
    pub flag_values: HashMap<String, String>,
    /// The engine the program compiles for, given by the caller.
    pub engine: String,
    /// @CompileAsUdf predicate names.
    pub compile_as_udf: HashSet<String>,
    /// @CompileAsTvf entries: predicate_name → list of argument names.
    pub compile_as_tvf: HashMap<String, Vec<String>>,
    /// @BareAggregation entries: predicate_name → semigroup name.
    pub bare_aggregation: HashMap<String, String>,
    /// The options of a deprecated `@Engine` (motherduck, threads), which
    /// still apply until it is removed. Its `type_checking` never turned
    /// type checking off, so nothing reads it.
    pub engine_options: HashMap<String, Json>,
    /// The program's grounded tables are its session's own (a plan that
    /// Synalog runs): on PostgreSQL they are temporary tables, which no
    /// other session sees, and which need no schema to be created.
    pub session_tables: bool,
    /// A name unique to the run, which suffixes the tables Synalog names
    /// itself (a grounded predicate's, a recursion's steps') on an engine
    /// whose schema every session shares (Trino, Presto, Databricks,
    /// BigQuery): concurrent runs then compute into tables of their own.
    pub run_tag: Option<String>,
    /// The predicates the program's own `@Ground` grounds, not those the
    /// compiler grounds itself (a recursion's steps, a predicate read
    /// twice): their tables are built in place, under their names, and stay
    /// in synalog_home after a run (`published_table`).
    pub own_grounds: HashSet<String>,
    /// The program has recursive queries that end by themselves, past the
    /// steps MySQL allows: a recursion's, at its declared depth, or those of
    /// a function that recurses once per character, or pair of characters,
    /// of its texts (`Levenshtein`, `JaroWinkler`). Its session lets them run.
    pub deep_recursive_queries: bool,
}

#[derive(Debug, Clone)]
pub struct Ground {
    pub table_name: String,
    pub overwrite: bool,
    /// A table of the program's own `@Ground`, built in place under its
    /// name and staying in synalog_home after the run (`published_table`).
    pub stays: bool,
}

/// Extract a string value from a Synalog expression literal.
/// Handles the nested structure: {"literal": {"the_string": {"the_string": "value"}}}
fn extract_string_literal(expr: &Json) -> Option<String> {
    if !expr.is_object() {
        return None;
    }
    let o = expr.as_object();
    if let Some(lit) = o.get("literal") {
        if let Some(ts) = lit.as_object().get("the_string") {
            if ts.is_string() {
                return Some(ts.as_str().to_string());
            }
            if ts.is_object() {
                if let Some(inner) = ts.as_object().get("the_string") {
                    return Some(inner.as_str().to_string());
                }
            }
        }
    }
    None
}

/// The integer of a `@Limit` argument, if it is an integer literal.
pub fn limit_number(v: &Json) -> Option<i64> {
    if !v.is_object() {
        return None;
    }
    let lit = v.as_object().get("literal")?;
    let num = lit.as_object().get("the_number")?;
    if num.is_int() {
        Some(num.as_int())
    } else if num.is_object() {
        // Parser stores numbers as {"number": "10"}
        num.as_object().get("number").and_then(|s| s.as_str().parse::<i64>().ok())
    } else {
        None
    }
}

/// Why `item` is not an `@OrderBy` item, or `None` if it is one: a column,
/// optionally followed by `ASC` or `DESC` and `NULLS FIRST` or `NULLS LAST`
/// (any case), or a lone `ASC`/`DESC` qualifying the previous item.
pub fn order_by_item_error(item: &str) -> Option<String> {
    let words: Vec<&str> = item.split_whitespace().collect();
    let is = |word: &str, keyword: &str| word.eq_ignore_ascii_case(keyword);
    let is_column = |word: &str| {
        word.chars().next().is_some_and(|c| c.is_ascii_alphabetic() || c == '_')
            && word.chars().all(|c| c.is_ascii_alphanumeric() || c == '_')
    };
    let direction = |word: &str| is(word, "ASC") || is(word, "DESC");
    let nulls = |rest: &[&str]| rest.len() == 2 && is(rest[0], "NULLS") && (is(rest[1], "FIRST") || is(rest[1], "LAST"));
    let valid = match words.as_slice() {
        [word] => is_column(word),
        [column, rest @ ..] if is_column(column) && !direction(column) => match rest {
            [dir] => direction(dir),
            [dir, more @ ..] if direction(dir) => nulls(more),
            more => nulls(more),
        },
        _ => false,
    };
    if valid {
        None
    } else {
        Some(format!(
            "'{}' is not a column to order by: write a column name, optionally followed by ASC or DESC",
            item
        ))
    }
}

impl Annotations {
    /// Extract annotations from parsed rules.
    /// Follows Python's two-pass approach: first @DefineFlag/@ResetFlagValue, then the rest.
    pub fn extract(rules: &[(String, Json)], engine: &str) -> CompileResult<Self> {
        let mut flag_defaults: HashMap<String, String> = HashMap::new();
        let mut flag_resets: HashMap<String, String> = HashMap::new();
        let mut engine_options: HashMap<String, Json> = HashMap::new();

        // ── Pass 1: Extract @DefineFlag, @ResetFlagValue and @Engine's options ──

        for (_pred_name, rule) in rules {
            let ro = rule.as_object();
            if !ro.contains_key("head") { continue; }
            let head = ro["head"].as_object();
            let name = head["predicate_name"].as_str();
            if !name.starts_with('@') { continue; }

            // Validate annotation name
            if let Some(message) = unknown_directive(name) {
                let full_text = ro.get("full_text")
                    .map(|ft| ft.as_str().to_string())
                    .unwrap_or_default();
                return Err(CompileError::new(message, &full_text));
            }

            let ann_name = &name[1..];
            let fvs = Self::field_values(head);

            match ann_name {
                "Engine" => {
                    // Its name is read by `declared_engine`, for the caller.
                    engine_options.extend(fvs.iter().filter(|(k, _)| k != "0").cloned());
                }
                "DefineFlag" => {
                    let flag_name = fvs.iter()
                        .find(|(k, _)| k == "0")
                        .and_then(|(_, v)| extract_string_literal(v));
                    let default = fvs.iter()
                        .find(|(k, _)| k == "1")
                        .and_then(|(_, v)| extract_string_literal(v))
                        .unwrap_or_default();
                    if let Some(name) = flag_name {
                        flag_defaults.entry(name).or_insert(default);
                    }
                }
                "ResetFlagValue" => {
                    let flag_name = fvs.iter()
                        .find(|(k, _)| k == "0")
                        .and_then(|(_, v)| extract_string_literal(v));
                    let value = fvs.iter()
                        .find(|(k, _)| k == "1")
                        .and_then(|(_, v)| extract_string_literal(v))
                        .unwrap_or_default();
                    if let Some(name) = flag_name {
                        flag_resets.insert(name, value);
                    }
                }
                _ => {}
            }
        }

        // Build flag values: defaults, then programmatic resets, then user flags
        let mut flag_values = flag_defaults;
        for (k, v) in flag_resets {
            flag_values.insert(k, v);
        }

        // ── Pass 2: Extract all other annotations ──

        let mut per_predicate: HashMap<String, HashMap<String, Json>> = HashMap::new();
        let mut compile_as_udf: HashSet<String> = HashSet::new();
        let mut compile_as_tvf: HashMap<String, Vec<String>> = HashMap::new();
        let mut bare_aggregation: HashMap<String, String> = HashMap::new();

        for (_pred_name, rule) in rules {
            let ro = rule.as_object();
            if !ro.contains_key("head") { continue; }
            let head = ro["head"].as_object();
            let name = head["predicate_name"].as_str();
            if !name.starts_with('@') { continue; }
            let ann_name = &name[1..];

            let fvs = Self::field_values(head);

            match ann_name {
                "Engine" | "DefineFlag" | "ResetFlagValue" => {
                    // Already handled in pass 1
                }
                "OrderBy" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        // Each item lands verbatim in ORDER BY: anything but a
                        // column and its direction would be raw SQL.
                        for (key, item) in fvs.iter().filter(|(k, _)| k != "0") {
                            let text = Self::extract_predicate_name(item).or_else(|| extract_string_literal(item));
                            let problem = match &text {
                                Some(text) => order_by_item_error(text),
                                None => Some(format!("argument {} is not a column name", key)),
                            };
                            if let Some(problem) = problem {
                                let full_text = ro.get("full_text").map(|ft| ft.as_str().to_string()).unwrap_or_default();
                                return Err(CompileError::new(format!("@OrderBy({}): {}", target, problem), &full_text));
                            }
                        }
                        let entry = per_predicate.entry(target).or_default();
                        entry.insert("order_by".into(), Json::Array(
                            fvs.iter()
                                .filter(|(k, _)| k != "0")
                                .map(|(_, v)| v.clone())
                                .collect()
                        ));
                    }
                }
                "Key" => {
                    // A key per annotation: a predicate may have several.
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        let columns: Vec<Json> = fvs.iter().filter(|(k, _)| k != "0").map(|(_, v)| v.clone()).collect();
                        let entry = per_predicate.entry(target).or_default();
                        let keys = entry.entry("keys".to_string()).or_insert_with(|| Json::Array(Vec::new()));
                        if let Json::Array(keys) = keys {
                            keys.push(Json::Array(columns));
                        }
                    }
                }
                "Limit" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        if let Some((_, limit_val)) = fvs.iter().find(|(k, _)| k == "1") {
                            if limit_number(limit_val).is_none_or(|n| n < 0) {
                                let full_text = ro.get("full_text").map(|ft| ft.as_str().to_string()).unwrap_or_default();
                                return Err(CompileError::new(
                                    format!("@Limit({}): the limit must be a whole number of rows, 0 or more: write '@Limit({}, 10)'", target, target),
                                    &full_text,
                                ));
                            }
                            let entry = per_predicate.entry(target).or_default();
                            entry.insert("limit".into(), limit_val.clone());
                        }
                    }
                }
                "Ground" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        let table = if let Some((_, t)) = fvs.iter().find(|(k, _)| k == "1") {
                            Self::extract_predicate_name(t).unwrap_or_else(|| target.clone())
                        } else {
                            target.clone()
                        };
                        let entry = per_predicate.entry(target.clone()).or_default();
                        entry.insert("ground".into(), Json::Str(table));

                        if let Some((_, ow)) = fvs.iter().find(|(k, _)| k == "overwrite") {
                            entry.insert("ground_overwrite".into(), ow.clone());
                        }
                        // A program writes no file.
                        if fvs.iter().any(|(k, _)| k == "copy_to_file") {
                            return Err(CompileError::new(
                                "@Ground: copy_to_file is not supported: a program writes no file; remove it, and save the result of the run instead".to_string(),
                                "@Ground",
                            ));
                        }
                    }
                }
                "With" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        let entry = per_predicate.entry(target).or_default();
                        entry.insert("with".into(), Json::Bool(true));
                    }
                }
                "NoWith" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        let entry = per_predicate.entry(target).or_default();
                        entry.insert("with".into(), Json::Bool(false));
                    }
                }
                "NoInject" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        let entry = per_predicate.entry(target).or_default();
                        entry.insert("no_inject".into(), Json::Bool(true));
                    }
                }
                "CompileAsUdf" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        compile_as_udf.insert(target);
                    }
                }
                "CompileAsTvf" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        // Second arg is a list of argument predicate names
                        let mut args = Vec::new();
                        if let Some((_, list_val)) = fvs.iter().find(|(k, _)| k == "1") {
                            if list_val.is_array() {
                                for item in list_val.as_array() {
                                    if let Some(pname) = Self::extract_predicate_name(item) {
                                        args.push(pname);
                                    }
                                }
                            }
                        }
                        compile_as_tvf.insert(target, args);
                    }
                }
                "BareAggregation" => {
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        if let Some((_, sg_val)) = fvs.iter().find(|(k, _)| k == "semigroup") {
                            if let Some(sg_name) = Self::extract_predicate_name(sg_val) {
                                bare_aggregation.insert(target, sg_name);
                            }
                        }
                    }
                }
                "Iteration" => {
                    // @Iteration(name, predicates: [...], repetitions: N, stop_signal: Pred)
                    if let Some(target) = Self::predicate_name_from_field(&fvs, "0") {
                        let entry = per_predicate.entry(format!("@Iteration_{}", target)).or_default();
                        for (k, v) in &fvs {
                            if k != "0" {
                                entry.insert(k.clone(), v.clone());
                            }
                        }
                    }
                }
                // @Make, @Recursive are handled by functors.rs directly from raw rules
                // @Flag is just a marker
                // @Assert is read by the verifier and does not affect the SQL
                _ => {}
            }
        }

        Ok(Annotations {
            annotations: per_predicate,
            flag_values,
            engine: engine.to_string(),
            compile_as_udf,
            compile_as_tvf,
            bare_aggregation,
            engine_options,
            session_tables: false,
            run_tag: None,
            own_grounds: HashSet::new(),
            deep_recursive_queries: false,
        })
    }

    fn field_values(head: &crate::parser::JsonObject) -> Vec<(String, Json)> {
        let mut result = Vec::new();
        if let Some(record) = head.get("record") {
            if let Some(fvs) = record.as_object().get("field_value") {
                for fv in fvs.as_array() {
                    let field = &fv.as_object()["field"];
                    let value = &fv.as_object()["value"];
                    let field_str = if field.is_int() {
                        field.as_int().to_string()
                    } else {
                        field.as_str().to_string()
                    };
                    let val = if let Some(expr) = value.as_object().get("expression") {
                        expr.clone()
                    } else {
                        value.clone()
                    };
                    result.push((field_str, val));
                }
            }
        }
        result
    }

    fn extract_predicate_name(val: &Json) -> Option<String> {
        if val.is_object() {
            if let Some(var) = val.as_object().get("variable") {
                return Some(var.as_object()["var_name"].as_var_name());
            }
            if let Some(lit) = val.as_object().get("literal") {
                if let Some(pred) = lit.as_object().get("the_predicate") {
                    return Some(pred.as_object()["predicate_name"].as_str().to_string());
                }
            }
        }
        None
    }

    fn predicate_name_from_field(fvs: &[(String, Json)], field: &str) -> Option<String> {
        fvs.iter()
            .find(|(k, _)| k == field)
            .and_then(|(_, v)| Self::extract_predicate_name(v))
    }

    /// Get the target engine name.
    pub fn engine(&self) -> &str {
        &self.engine
    }

    /// Whether a deprecated `@Engine` asks for MotherDuck.
    pub fn is_motherduck(&self) -> bool {
        self.engine_options.get("motherduck").is_some_and(|v| !v.is_null())
    }

    /// The schema of the tables the program computes: synalog's own, on
    /// every engine (a plan's temporary tables on PostgreSQL). On Trino and
    /// Presto it is in a catalog of the same name: their access control
    /// makes a whole catalog read-only, so the customer's catalog, the
    /// session's, may be one synalog cannot write, and a table named without
    /// a catalog is refused rather than written there.
    pub fn dataset(&self) -> String {
        let home = home_schema();
        match self.engine.as_str() {
            "psql" if self.session_tables => "pg_temp".to_string(),
            "trino" | "presto" => format!("{home}.{home}"),
            _ => home.to_string(),
        }
    }

    /// The table a grounded predicate of the program's own `@Ground` is
    /// built in, and stays in after a run, as in Logica: named after the predicate, the table
    /// `@Ground` names, or the table of the grounded predicate it names, in
    /// synalog_home itself (on Trino and Presto in its catalog; on
    /// PostgreSQL never the session's `pg_temp`), with no run's tag. None
    /// for a predicate the program does not ground.
    pub fn published_table(&self, pred_name: &str) -> Option<String> {
        if !self.own_grounds.contains(pred_name) {
            return None;
        }
        let raw = self.annotations.get(pred_name)?.get("ground")?.as_str().to_string();
        let named = if raw == pred_name {
            raw
        } else {
            match self.annotations.get(&raw).and_then(|ann| ann.get("ground")) {
                Some(other) => other.as_str().to_string(),
                None => raw,
            }
        };
        let name = if crate::compiler::dialects::is_sql_keyword(&named) { format!("{named}_table") } else { named };
        let home = home_schema();
        Some(match self.engine.as_str() {
            "trino" | "presto" => format!("{home}.{home}.{name}"),
            _ => format!("{home}.{name}"),
        })
    }

    /// The databases to attach: SQLite keeps grounded tables in an
    /// in-memory database named as the home schema.
    pub fn attached_databases(&self) -> Vec<(String, String)> {
        let mut result: Vec<(String, String)> = Vec::new();
        if self.engine == "sqlite" && !self.grounded_predicates().is_empty() {
            result.push((home_schema().to_string(), ":memory:".to_string()));
        }
        result
    }

    /// The ATTACH DATABASE statements.
    pub fn attach_database_statements(&self) -> String {
        let dbs = self.attached_databases();
        if dbs.is_empty() {
            return String::new();
        }
        dbs.iter()
            .map(|(k, v)| {
                let path = crate::compiler::dialects::quoted(v, |s| synalog_verified::quote::doubled(s, '\''));
                format!("ATTACH DATABASE {} AS {};", path, k)
            })
            .collect::<Vec<_>>()
            .join("\n")
    }

    /// Generate the full preamble for the current engine.
    /// Matches Python's `Annotations.Preamble()`.
    pub fn preamble(&self) -> String {
        let mut preamble = String::new();
        let attach = self.attach_database_statements();
        if !attach.is_empty() {
            preamble.push_str(&attach);
            preamble.push_str("\n\n");
        }
        let home = home_schema();
        match self.engine.as_str() {
            "psql" => {
                // A plan's tables are temporary, and its schema and types
                // (synalog's, as everything a program creates) are created
                // when the session may: a read-only session runs every query
                // that writes no table. The schema is created only where it
                // is missing: `if not exists` needs the right to create one,
                // which a user given the schema has no need of.
                let create_schema = format!(
                    "if not exists (select 1 from pg_namespace where nspname = '{home}') \
                     then create schema {home}; end if; "
                );
                let (schema, in_block, tolerate) = if self.session_tables {
                    (
                        String::new(),
                        create_schema,
                        "EXCEPTION WHEN read_only_sql_transaction OR insufficient_privilege THEN NULL; ",
                    )
                } else {
                    (format!("DO $$ BEGIN {create_schema}END $$;\n"), String::new(), "")
                };
                preamble.push_str(&format!(
                    "-- Initializing PostgreSQL environment.\n\
                     set client_min_messages to warning;\n\
                     {schema}\
                     -- Empty synalog type: synalogrecord893574736;\n\
                     DO $$ BEGIN {in_block}if not exists (select 'I(am) :- I(think)' from pg_type \
                     where typname = 'synalogrecord893574736' and typnamespace = \
                     (select oid from pg_namespace where nspname = '{home}')) then \
                     create type {home}.synalogrecord893574736 as (nirvana numeric); \
                     end if; {tolerate}END $$;\n\n",
                ));
            }
            "duckdb" => {
                let home_attachment = format!("create schema if not exists {};\n", home);
                preamble.push_str("-- Initializing DuckDB environment.\n");
                preamble.push_str(&home_attachment);
                // In synalog's schema, as everything a program creates.
                preamble.push_str(&format!(
                    "-- Empty record, has to have a field by DuckDB syntax.\n\
                     drop type if exists {home}.synalogrecord893574736 cascade; \
                     create type {home}.synalogrecord893574736 as struct(nirvana numeric);\n"
                ));
                if self.is_motherduck() {
                    preamble.push('\n'); // Sequences not supported in MotherDuck
                } else {
                    preamble.push_str(&format!("create sequence if not exists {home}.eternal_logical_sequence;\n\n"));
                }
                if let Some(threads) = self.engine_options.get("threads") {
                    let count = extract_string_literal(threads)
                        .and_then(|s| s.parse::<i64>().ok())
                        .or_else(|| threads.is_int().then(|| threads.as_int()));
                    if let Some(count) = count {
                        preamble.push_str(&format!("set threads to {};\n", count));
                    }
                }
            }
            "clickhouse" => {
                // An outer join's missing side is null, as on every engine
                // (ClickHouse fills in each type's default otherwise), a
                // subquery may read the outer query's row (negation, combine),
                // an aggregate of no rows is null (SUM's is 0 otherwise), a
                // cast of a null is null (an error, or 0, otherwise), and a
                // null is a member of a set holding one (negation, compiled
                // as membership: `Dialect::negation_by_membership`). A list that
                // may be null is a Variant, which groups and sorts when allowed.
                preamble.push_str(
                    "-- Initializing ClickHouse environment.\n\
                     SET join_use_nulls = 1;\n\
                     SET allow_experimental_correlated_subqueries = 1;\n\
                     SET aggregate_functions_null_for_empty = 1;\n\
                     SET cast_keep_nullable = 1;\n\
                     SET allow_experimental_nullable_tuple_type = 1;\n\
                     SET transform_null_in = 1;\n\
                     SET allow_suspicious_types_in_group_by = 1;\n\
                     SET allow_suspicious_types_in_order_by = 1;\n",
                );
                // The database of the tables the program computes.
                if !self.grounded_predicates().is_empty() {
                    preamble.push_str(&format!("CREATE DATABASE IF NOT EXISTS {};\n", home));
                }
                preamble.push('\n');
            }
            "mysql" => {
                // Standard SQL: `"` quotes an identifier, `||` concatenates,
                // a backslash is a character in a string (the compiler writes
                // literals so). Texts compare by their characters, case
                // and trailing spaces included, as on every engine (a text
                // read out of JSON is cast to the collation: JSON's,
                // utf8mb4_bin, ignores trailing spaces); a condition is not pushed into a
                // derived table, which MySQL does by reprinting its literals
                // with backslash escapes (a quote, `'a''b'`, then ends the
                // literal); a list joined into text
                // (`Set`, `Sort`, `ArgMin`) is longer than 1 KiB, and so
                // are the texts it is sorted by.
                preamble.push_str(
                    "-- Initializing MySQL environment.\n\
                     SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';\n\
                     SET SESSION optimizer_switch = 'derived_condition_pushdown=off';\n\
                     SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;\n\
                     SET SESSION group_concat_max_len = 1073741824;\n\
                     SET SESSION max_sort_length = 8388608;\n",
                );
                // MySQL stops a recursion at 1000 steps by default.
                if self.deep_recursive_queries {
                    preamble.push_str("SET SESSION cte_max_recursion_depth = 4294967295;\n");
                }
                if !self.grounded_predicates().is_empty() {
                    preamble.push_str(&format!(
                        "CREATE DATABASE IF NOT EXISTS {} DEFAULT COLLATE utf8mb4_0900_bin;\n",
                        home
                    ));
                }
                preamble.push('\n');
            }
            _ => {}
        }
        preamble
    }

    /// Get ground table name for a predicate, if any.
    /// The table of a grounded predicate given no table: the predicate's
    /// name in the dataset, `_table` added to a name that is an SQL keyword
    /// (`synalog_home.Order` does not parse).
    fn default_table(&self, pred_name: &str) -> String {
        let name = if crate::compiler::dialects::is_sql_keyword(pred_name) {
            format!("{}_table", pred_name)
        } else {
            pred_name.to_string()
        };
        match self.shared_schema_tag() {
            Some(tag) => format!("{}.{}_{}", self.dataset(), name, tag),
            None => format!("{}.{}", self.dataset(), name),
        }
    }

    /// The run's tag, when the tables Synalog names itself are in a schema
    /// other sessions see: SQLite and DuckDB compute into an in-memory
    /// database of the session's, PostgreSQL into its temporary tables.
    fn shared_schema_tag(&self) -> Option<&str> {
        match self.engine.as_str() {
            // PostgreSQL's are the session's temporary tables.
            "psql" => None,
            _ if self.session_tables => self.run_tag.as_deref(),
            _ => None,
        }
    }

    pub fn ground(&self, pred_name: &str) -> Option<Ground> {
        let a = self.annotations.get(pred_name)?;
        let v = a.get("ground")?;
        let raw = v.as_str().to_string();

        // Named after the predicate, after the table another grounded
        // predicate named here is stored in, or as given: in Synalog's
        // dataset each time, so grounding never drops or replaces a table
        // elsewhere.
        let table_name = if raw == pred_name {
            self.default_table(&raw)
        } else {
            match self.annotations.get(&raw).and_then(|ann| ann.get("ground")) {
                Some(other) => self.default_table(other.as_str()),
                None => self.default_table(&raw),
            }
        };

        // Read overwrite flag (defaults to true)
        let overwrite = a.get("ground_overwrite")
            .and_then(|ow| {
                if let Json::Bool(b) = ow { Some(*b) }
                else { extract_string_literal(ow).map(|s| s != "false") }
            })
            .unwrap_or(true);

        // The program's own: built in place under its name, where it stays.
        let stays = self.own_grounds.contains(pred_name);
        let table_name = self.published_table(pred_name).unwrap_or(table_name);
        Some(Ground { table_name, overwrite, stays })
    }

    /// Get ORDER BY columns for a predicate, if any.
    /// The predicate's declared keys (`@Key`), each the columns no two of
    /// its rows share the values of, a NULL counting as equal to a NULL.
    pub fn keys(&self, pred_name: &str) -> Vec<Vec<String>> {
        let Some(keys) = self.annotations.get(pred_name).and_then(|a| a.get("keys")) else {
            return Vec::new();
        };
        keys.as_array()
            .iter()
            .map(|key| {
                key.as_array()
                    .iter()
                    .filter_map(|c| Self::extract_predicate_name(c).or_else(|| extract_string_literal(c)))
                    .collect::<Vec<_>>()
            })
            .filter(|key| !key.is_empty())
            .collect()
    }

    pub fn order_by(&self, pred_name: &str) -> Option<Vec<String>> {
        self.annotations
            .get(pred_name)
            .and_then(|a| a.get("order_by"))
            .map(|v| {
                v.as_array()
                    .iter()
                    .filter_map(|item| {
                        // Try predicate name first, then string literal
                        Self::extract_predicate_name(item)
                            .or_else(|| extract_string_literal(item))
                    })
                    .collect()
            })
    }

    /// Generate ORDER BY SQL clause for a predicate.
    /// Handles DESC syntax: @OrderBy(Pred, "col1", "DESC") → ORDER BY col1 DESC
    pub fn order_by_clause(&self, pred_name: &str) -> String {
        self.order_by_clause_of(pred_name, &|_| None, &|_| false)
    }

    /// `order_by_clause` of columns whose types `column_type` gives, and of
    /// which `holds_floats` tells those that may hold a NaN.
    pub fn order_by_clause_of(&self, pred_name: &str, column_type: &dyn Fn(&str) -> Option<Type>, holds_floats: &dyn Fn(&str) -> bool) -> String {
        match self.order_by(pred_name) {
            Some(order_by) if !order_by.is_empty() => {
                let mut parts = Vec::new();
                let len = order_by.len();
                // The column of each item is quoted like every column (a
                // keyword such as `order` must be); its direction follows.
                let dialect = crate::compiler::dialects::get(&self.engine).ok();
                let column = |item: &str| -> String {
                    let mut words = item.split_whitespace();
                    let name = words.next().unwrap_or_default();
                    let name = match &dialect {
                        Some(d) => crate::compiler::dialects::sql_column(name, d.as_ref()),
                        None => name.to_string(),
                    };
                    std::iter::once(name).chain(words.map(str::to_string)).collect::<Vec<_>>().join(" ")
                };
                // Nulls sort last, whatever the engine's default.
                let nulls_last = |item: String| -> String {
                    let lower = item.to_ascii_lowercase();
                    let descending = lower.split_whitespace().any(|w| w == "desc");
                    let first_by_default = dialect.as_ref().is_some_and(|d| d.nulls_first_by_default(descending));
                    let words: Vec<&str> = item.split_whitespace().collect();
                    let column = words.first().copied().unwrap_or_default();
                    let nulls = words.iter().position(|w| w.eq_ignore_ascii_case("nulls"));
                    if let (Some(at), Some(d)) = (nulls, dialect.as_ref().filter(|d| !d.has_nulls_order())) {
                        // An order of nulls the engine cannot write.
                        let first = words.get(at + 1).is_some_and(|w| w.eq_ignore_ascii_case("first"));
                        d.nulls_ordered(&words[..at].join(" "), column, first)
                    } else if first_by_default && nulls.is_none() {
                        dialect.as_ref().map_or_else(|| format!("{} NULLS LAST", item), |d| d.nulls_ordered(&item, column, false))
                    } else {
                        item
                    }
                };
                let sorted = |name: &str, item: String| -> String {
                    let words: Vec<String> = item.split_whitespace().map(str::to_ascii_lowercase).collect();
                    let (descending, first) = (words.iter().any(|w| w == "desc"), words.ends_with(&["nulls".into(), "first".into()]));
                    match dialect.as_ref().filter(|d| d.misplaces_nan(first) && holds_floats(name)) {
                        Some(d) => format!("{}, {}", d.nan_ordered(&crate::compiler::dialects::sql_column(name, d.as_ref()), descending, first), nulls_last(item)),
                        None => nulls_last(item),
                    }
                };
                for i in 0..len {
                    if order_by[i].eq_ignore_ascii_case("DESC") {
                        continue; // DESC is handled when processing the previous item
                    }
                    // A list or a record, by what it holds.
                    let mut words = order_by[i].split_whitespace().map(str::to_ascii_lowercase);
                    let name = order_by[i].split_whitespace().next().unwrap_or_default();
                    if let (Some(d), Some(ty)) = (&dialect, column_type(name).filter(is_nested)) {
                        let descending = words.any(|w| w == "desc") || order_by.get(i + 1).is_some_and(|w| w.eq_ignore_ascii_case("DESC"));
                        let nulls_first = order_by[i].to_ascii_lowercase().ends_with("nulls first");
                        let direction = |down: bool| if down { "DESC" } else { "ASC" };
                        let sql = crate::compiler::dialects::sql_column(name, d.as_ref());
                        parts.push(format!(
                            "{} {}, {} {}",
                            d.is_missing().replace("{0}", &sql), direction(nulls_first), d.comparable(&ty, &sql), direction(descending)
                        ));
                        continue;
                    }
                    if i + 1 < len && order_by[i + 1].eq_ignore_ascii_case("DESC") {
                        parts.push(sorted(name, format!("{} DESC", column(&order_by[i]))));
                    } else {
                        parts.push(sorted(name, column(&order_by[i])));
                    }
                }
                format!(" ORDER BY {}", parts.join(", "))
            }
            _ => String::new(),
        }
    }

    /// Get LIMIT for a predicate, if any.
    pub fn limit_of(&self, pred_name: &str) -> Option<i64> {
        self.annotations
            .get(pred_name)
            .and_then(|a| a.get("limit"))
            .and_then(limit_number)
    }

    /// Generate LIMIT SQL clause for a predicate.
    pub fn limit_clause(&self, pred_name: &str) -> String {
        match self.limit_of(pred_name) {
            Some(n) => format!(" LIMIT {}", n),
            None => String::new(),
        }
    }

    /// Whether predicate should use WITH (CTE).
    pub fn use_with(&self, pred_name: &str) -> bool {
        self.annotations
            .get(pred_name)
            .and_then(|a| a.get("with"))
            .map(|v| match v {
                Json::Bool(b) => *b,
                _ => true,
            })
            .unwrap_or(true)
    }

    /// Whether a predicate is explicitly marked @NoInject.
    pub fn no_inject(&self, pred_name: &str) -> bool {
        self.annotations
            .get(pred_name)
            .and_then(|a| a.get("no_inject"))
            .map(|v| match v { Json::Bool(b) => *b, _ => false })
            .unwrap_or(false)
    }

    /// Whether a predicate can be injected (inlined into callers).
    /// Like Python's OkInjection: false if OrderBy, Limit, Ground, NoInject, or ForceWith.
    pub fn ok_injection(&self, pred_name: &str) -> bool {
        if self.order_by(pred_name).is_some()
            || self.limit_of(pred_name).is_some()
            || self.ground(pred_name).is_some()
            || self.no_inject(pred_name)
            || self.force_with(pred_name)
        {
            return false;
        }
        true
    }

    /// Whether @With is explicitly set (not just the default).
    pub fn force_with(&self, pred_name: &str) -> bool {
        self.annotations
            .get(pred_name)
            .and_then(|a| a.get("with"))
            .map(|v| match v { Json::Bool(b) => *b, _ => false })
            .unwrap_or(false)
    }

    /// Get all raw rules for a given annotation name (e.g. "@Recursive", "@Make").
    /// Returns None if the annotation doesn't exist.
    pub fn get_annotation_rules(&self, _annotation: &str) -> Option<Vec<Json>> {
        // This method is called from functors, but the Annotations struct
        // doesn't store raw rules anymore. We need to provide this differently.
        // For now, return None - the caller should use alternative methods.
        None
    }

    /// Get iteration definitions from @Iteration annotations.
    /// Get iteration definitions from @Iteration annotations.
    /// Matches Python's Annotations.Iterations().
    pub fn iterations(&self) -> CompileResult<HashMap<String, IterationDef>> {
        let mut result = HashMap::new();
        let prefix = "@Iteration_";

        for (key, annot) in &self.annotations {
            if !key.starts_with(prefix) {
                continue;
            }
            let iteration_name = key[prefix.len()..].to_string();

            // The arguments are expressions: `predicates: [P, Q]` is a list
            // literal of predicate literals, `repetitions: 19` a number literal.
            let literal = |v: &Json| -> Option<Json> {
                let o = v.as_object();
                o.get("literal").cloned().or_else(|| o.get("expression").and_then(|e| e.as_object().get("literal").cloned()))
            };
            let predicates: Vec<String> = match annot.get("predicates") {
                Some(preds_json) => literal(preds_json)
                    .and_then(|l| l.as_object().get("the_list").cloned())
                    .and_then(|list| list.as_object().get("element").cloned())
                    .map(|elements| {
                        elements
                            .as_array()
                            .iter()
                            .filter_map(|e| {
                                let l = literal(e)?;
                                let p = l.as_object().get("the_predicate")?;
                                Some(p.as_object().get("predicate_name")?.as_str().to_string())
                            })
                            .collect()
                    })
                    .unwrap_or_default(),
                None => {
                    return Err(CompileError::new(
                        "Iteration must specify list of predicates: write '@Iteration(Name, predicates: [P, Q], repetitions: 10)'.".to_string(), &iteration_name));
                }
            };
            if predicates.is_empty() {
                return Err(CompileError::new(
                    "Iteration must specify list of predicates: write '@Iteration(Name, predicates: [P, Q], repetitions: 10)'.".to_string(), &iteration_name));
            }

            let repetitions = match annot.get("repetitions") {
                Some(rep) => limit_number(rep).ok_or_else(|| {
                    CompileError::new("Iteration repetitions must be a number: write '@Iteration(Name, predicates: [P, Q], repetitions: 10)'.".to_string(), &iteration_name)
                })?,
                None => {
                    return Err(CompileError::new(
                        "Iteration must specify number of repetitions: write '@Iteration(Name, predicates: [P, Q], repetitions: 10)'.".to_string(), &iteration_name));
                }
            };

            // Extract optional stop_signal
            let stop_signal = annot.get("stop_signal").and_then(extract_string_literal);

            // Semi-naive evaluation's accumulated table (see IterationDef).
            let accumulate = annot.get("accumulate").and_then(|v| {
                let l = literal(v)?;
                let p = l.as_object().get("the_predicate")?;
                Some(p.as_object().get("predicate_name")?.as_str().to_string())
            });

            result.insert(iteration_name, IterationDef {
                predicates,
                repetitions,
                stop_signal,
                accumulate,
            });
        }

        Ok(result)
    }

    /// Get the set of grounded predicates.
    pub fn grounded_predicates(&self) -> HashSet<String> {
        self.annotations
            .iter()
            .filter(|(_, v)| v.contains_key("ground"))
            .map(|(k, _)| k.clone())
            .collect()
    }
}

#[cfg(test)]
#[path = "annotations_test.rs"]
mod annotations_test;

/// Why `name` (an `@` predicate) is refused, when it is no directive:
/// `@Dataset` and `@AttachDatabase`, upstream's, are none, so a program
/// writes in `synalog_home` only and opens no other database.
pub fn unknown_directive(name: &str) -> Option<String> {
    // Deprecated, so accepted without being listed among the allowed.
    if name == DEPRECATED_ENGINE_DIRECTIVE {
        return None;
    }
    (!ANNOTATING_PREDICATES.contains(&name)).then(|| {
        format!(
            "Only {} and {} special predicates are allowed: '{}' is none of them; fix its name or remove it.",
            ANNOTATING_PREDICATES[..ANNOTATING_PREDICATES.len() - 1].join(", "),
            ANNOTATING_PREDICATES[ANNOTATING_PREDICATES.len() - 1],
            name
        )
    })
}


/// `@Engine`, which named a program's engine: deprecated, the caller passes
/// it. Until it is removed it still names the engine of a call given none.
pub const DEPRECATED_ENGINE_DIRECTIVE: &str = "@Engine";

/// The engine of a call given none.
pub const DEFAULT_ENGINE: &str = "duckdb";

/// What `check` says of a program that still has an `@Engine`.
pub const ENGINE_DIRECTIVE_DEPRECATION: &str =
    "@Engine is deprecated and will be removed in the next major release: pass the engine \
     to the call that compiles or runs the program (engine=..., --engine).";

/// The engine a deprecated `@Engine` of the parsed program names, if any.
pub fn declared_engine(parsed: &Json) -> Option<String> {
    parsed.as_object()["rule"].as_array().iter().find_map(|rule| {
        let head = rule.as_object().get("head")?.as_object();
        (head["predicate_name"].as_str() == DEPRECATED_ENGINE_DIRECTIVE)
            .then(|| Annotations::field_values(head))?
            .iter()
            .find(|(k, _)| k == "0")
            .and_then(|(_, v)| extract_string_literal(v))
    })
}

/// The engine a program compiles for: the caller's, else the one its
/// deprecated `@Engine` names, else duckdb.
pub fn engine_for(parsed: &Json, engine: Option<&str>) -> String {
    engine
        .map(str::to_string)
        .or_else(|| declared_engine(parsed))
        .unwrap_or_else(|| DEFAULT_ENGINE.to_string())
}
