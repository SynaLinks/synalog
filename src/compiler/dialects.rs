// Modified from: logica/compiler/dialects.py
// Original authors: Evgeny Skvortsov et al. (Logica Team, Google LLC)
// Original work: Copyright 2020 Google LLC, licensed under the Apache License, Version 2.0.
// Modifications: Copyright 2025-2026 Yoan Sallami (Synalinks Team), licensed under the Apache License, Version 2.0.

//! SQL dialects — port of Python's `compiler/dialects.py`.
//!
//! Each dialect defines built-in function templates, infix operator overrides,
//! subscript access, a Synalog standard library program string, and various SQL
//! formatting helpers.

// NOTE: Python's DecorateCombineRule(rule, var) free function is implemented in
// rule_translate::decorate_combine_rule(). The boolean flag on the Dialect trait
// controls whether it's called from universe.rs during combine processing.

use super::nulls::Nulls;
use super::numbers::{Number, Numbers};
use std::collections::HashMap;
use std::collections::hash_map::DefaultHasher;
use std::hash::{Hash, Hasher};
use crate::compiler::CompileError;
use crate::compiler::type_inference::Type;

/// `s` quoted by one of `synalog_verified::quote`'s quotings, which Verus
/// proves the engine reads back as `s`, the literal ending at its closing
/// quote whatever SQL follows.
pub(crate) fn quoted(s: &str, quote: impl Fn(&Vec<char>) -> Vec<char>) -> String {
    quote(&s.chars().collect()).into_iter().collect()
}

/// `template` with each of `holes` replaced by the value of the same index, in
/// one pass: a value may hold a program's text, `'{1}'`, which is no hole.
/// Proved by `synalog_verified::template`.
pub(crate) fn fill<S: AsRef<str>>(template: &str, holes: &[impl AsRef<str>], values: &[S]) -> String {
    let chars = |s: &str| s.chars().collect::<Vec<char>>();
    synalog_verified::template::fill(
        &chars(template),
        &holes.iter().map(|h| chars(h.as_ref())).collect(),
        &values.iter().map(|v| chars(v.as_ref())).collect(),
    ).into_iter().collect()
}

/// A double-quoted string literal for engines whose literals take backslash
/// escapes (Spark, BigQuery). A quote of the value is written `\u0022`, never
/// `\"`: the literal then holds no quote but its own two, so whatever splits a
/// script into statements at semicolons outside quotes, knowing these escapes
/// or not, never ends it early (`"\"; DROP TABLE t; --"` would end at the
/// escaped quote for one that does not, and run `DROP TABLE t`). With
/// `dollar`, a dollar is `\u0024` (Spark substitutes `${var}` first).
fn backslash_escaped_literal(s: &str, dollar: bool) -> String {
    quoted(s, |s| synalog_verified::quote::backslashed(s, '"', true, dollar))
}

/// Deterministic composite-type name for a record shape.
///
/// Used by PostgreSQL, which (unlike trino/presto's inline `CAST(ROW … AS ROW(…))`)
/// can only expose *named* record fields through a declared composite type. The
/// name is content-addressed from the record's canonical shape (`Type`'s Display
/// sorts fields), so the `ROW(…)::name` literal and the `CREATE TYPE name …`
/// preamble agree without any shared state. Prefixed `synalogrecord` so the
/// golden-test normalizer strips the generated DDL like the existing placeholder.
///
/// The name hashes the type's columns as declared (`psql_record_columns`), not
/// only its shape: a declaration is created once per database (`if not
/// exists`), so a type declared differently must have another name. It is in
/// synalog's schema, where a program writes everything it creates.
pub fn record_type_name(ty: &Type) -> String {
    let mut hasher = DefaultHasher::new();
    psql_record_columns(ty).hash(&mut hasher);
    format!("{}.synalogrecord{}", crate::compiler::home_schema(), hasher.finish())
}

/// The columns of a record's PostgreSQL composite type, in canonical (sorted)
/// order, the order of the values of its `ROW(…)`: `"f" type, …`. A field of
/// a record has that record's composite type, a list of records an array of
/// it.
pub fn psql_record_columns(ty: &Type) -> String {
    fn column_type(t: &Type) -> String {
        match t {
            Type::Record { .. } => record_type_name(t),
            Type::List(inner) if matches!(**inner, Type::List(_)) => "jsonb[]".to_string(),
            Type::List(inner) => format!("{}[]", column_type(inner)),
            Type::Number => "numeric".to_string(),
            Type::Bool => "boolean".to_string(),
            _ => "text".to_string(),
        }
    }
    let Type::Record { fields, .. } = ty else { return String::new() };
    let mut items: Vec<(&String, &Type)> = fields.iter().collect();
    items.sort_by(|a, b| a.0.cmp(b.0));
    items.iter()
        // Quoted, so a reserved word (`left`) is a field; a lowercase name
        // folds as an unquoted field access does.
        .map(|(k, t)| format!("{} {}", quoted(k, |s| synalog_verified::quote::doubled(s, '"')), column_type(t)))
        .collect::<Vec<_>>()
        .join(", ")
}

// ---------------------------------------------------------------------------
// GroupBySpec + Dialect trait
// ---------------------------------------------------------------------------

/// What writes a number, spaces around it or not, to MySQL and PostgreSQL.
const NUMBER_PATTERN: &str = "^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$";

/// What a type `TryCast` names holds, for the engines that must test a value
/// before they cast it.
pub enum CastType {
    /// The least and the greatest.
    Int(i64, i64),
    Float,
    /// Digits in all, and those after the point.
    Decimal(u32, u32),
    Text,
    /// A date, or a date and a time.
    Time,
    Other,
}

impl CastType {
    pub fn of(sql_type: &str) -> Self {
        let upper = sql_type.trim().to_ascii_uppercase();
        let (name, inside) = upper.split_once('(').unwrap_or((&upper, ""));
        match name.trim() {
            "BIGINT" | "INT64" | "INT8" | "LONG" | "SIGNED" => Self::Int(i64::MIN, i64::MAX),
            "INT" | "INTEGER" | "INT4" | "INT32" => Self::Int(i32::MIN.into(), i32::MAX.into()),
            "SMALLINT" | "INT2" | "INT16" => Self::Int(i16::MIN.into(), i16::MAX.into()),
            "TINYINT" => Self::Int(i8::MIN.into(), i8::MAX.into()),
            "DOUBLE" | "DOUBLE PRECISION" | "FLOAT" | "REAL" | "FLOAT64" | "FLOAT32" | "FLOAT8" | "FLOAT4" => Self::Float,
            "DECIMAL" | "NUMERIC" if !inside.is_empty() => {
                let mut sizes = inside.trim_end_matches(')').split(',').map(|n| n.trim().parse().unwrap_or(0));
                Self::Decimal(sizes.next().unwrap_or(0), sizes.next().unwrap_or(0))
            }
            "TEXT" | "VARCHAR" | "CHAR" | "STRING" => Self::Text,
            "DATE" | "DATE32" | "DATETIME" | "DATETIME64" | "TIMESTAMP" => Self::Time,
            _ => Self::Other,
        }
    }
}

/// `{0}`, a float or a fraction, where -0.0 is 0.0, of the same type
/// (`{0} + 0.0` makes a double of a decimal).
pub const ONE_ZERO: &str = "if({0} = 0, abs({0}), {0})";

/// `sql`, of type `ty`, as the part of a JSON key on Trino and Presto, where
/// -0.0 is 0.0: a DISTINCT keeps one of the two, whose text is not the other's.
fn json_key(dialect: &dyn Dialect, ty: &Type, sql: &str) -> String {
    match ty {
        Type::Number => ONE_ZERO.replace("{0}", sql),
        Type::List(inner) if holds_number(inner) => {
            let element = format!("synalog_j{}", sql.matches("synalog_j").count());
            format!("TRANSFORM({sql}, {element} -> {})", json_key(dialect, inner, &element))
        }
        Type::Record { .. } if holds_number(ty) => {
            let values: Vec<String> = fields_in_order(ty).iter()
                .map(|(f, t)| format!("CAST({} AS JSON)", json_key(dialect, t, &dialect.subscript(sql, f, false))))
                .collect();
            format!("IF({sql} IS NULL, NULL, CAST(ARRAY[{}] AS JSON))", values.join(", "))
        }
        _ => sql.to_string(),
    }
}

fn holds_number(ty: &Type) -> bool {
    match ty {
        Type::Number => true,
        Type::List(inner) => holds_number(inner),
        Type::Record { fields, .. } => fields.values().any(holds_number),
        _ => false,
    }
}

/// `comparable` of the engines with lambdas: a row of whether the value is
/// null, and of the value. Trino and Presto compare no row nor list that holds
/// a null; Spark and ClickHouse take it for the least.
fn comparable_row(dialect: &dyn Dialect, ty: &Type, sql: &str) -> String {
    let clickhouse = dialect.name() == "clickhouse";
    let row = match dialect.name() {
        "clickhouse" => "tuple",
        "databricks" => "STRUCT",
        _ => "ROW",
    };
    let or = |default: &str| format!("{row}({sql} IS NULL, COALESCE({sql}, {default}))");
    match ty {
        Type::Number if clickhouse => {
            format!("tuple({sql} IS NULL, ifNull({sql} <> {sql}, 0), ifNull(if({sql} <> {sql}, NULL, {sql}), 0))")
        }
        Type::Number if dialect.nan_apart() => {
            format!("{row}({sql} IS NULL, COALESCE({sql} <> {sql}, false), CASE WHEN {sql} = {sql} THEN {sql} ELSE 0 END)")
        }
        Type::Number => or("0"),
        Type::String => or("''"),
        Type::Bool => or("false"),
        // Whole: it may hold fields the program does not name.
        Type::Record { is_opened: true, .. } => sql.to_string(),
        Type::Record { .. } => {
            let values: Vec<String> = fields_in_order(ty).iter()
                .map(|(f, t)| dialect.comparable(t, &dialect.subscript(sql, f, false)))
                .collect();
            format!("{row}({sql} IS NULL, {})", values.join(", "))
        }
        Type::List(inner) => {
            let element = format!("synalog_l{}", sql.matches("synalog_l").count());
            let value = dialect.comparable(inner, &element);
            if clickhouse {
                return format!("tuple(isNull({sql}), arrayMap({element} -> {value}, {}))", dialect.list_or_empty(sql));
            }
            format!("{row}({sql} IS NULL, TRANSFORM(COALESCE({sql}, {}), {element} -> {value}))", dialect.empty_array_literal())
        }
        _ => sql.to_string(),
    }
}

/// The fields of a record by name, the order its values are written in.
fn fields_in_order(ty: &Type) -> Vec<(&String, &Type)> {
    let Type::Record { fields, .. } = ty else { return Vec::new() };
    let mut fields: Vec<_> = fields.iter().collect();
    fields.sort_by(|a, b| a.0.cmp(b.0));
    fields
}

/// Whether a record or a list holds a list.
fn holds_list(ty: &Type) -> bool {
    match ty {
        Type::List(inner) => matches!(**inner, Type::List(_)) || holds_list(inner),
        Type::Record { fields, .. } => fields.values().any(|t| matches!(t, Type::List(_)) || holds_list(t)),
        _ => false,
    }
}

/// `list` on ClickHouse, null when the aggregate has no rows.
fn null_of_no_rows(list: &str) -> String {
    format!("if(count() = 0, NULL, {list})")
}

/// `of_nested` of the engines whose lists are sorted with a lambda.
fn sorted_by_comparable(dialect: &dyn Dialect, function: &str, ty: &Type) -> Option<String> {
    let list = match function {
        "Sort" => "{0}",
        "Unique" => "ARRAY_DISTINCT({0})",
        "Set" if dialect.name() == "databricks" => "ARRAY_DISTINCT(TRANSFORM(COLLECT_LIST(STRUCT({0} AS v)), s -> s.v))",
        "Set" => "ARRAY_AGG(DISTINCT {0})",
        "Max" | "Min" => {
            return Some(format!("(MAX_BY({{0}}, {}) FILTER (WHERE {{0}} IS NOT NULL))", dialect.comparable(ty, "{0}"))
                .replace("MAX_BY", if function == "Max" { "MAX_BY" } else { "MIN_BY" }));
        }
        _ => return None,
    };
    let (x, y) = (dialect.comparable(ty, "synalog_x"), dialect.comparable(ty, "synalog_y"));
    let sorted = format!("ARRAY_SORT({list}, (synalog_x, synalog_y) -> IF(synalog_x IS NULL AND synalog_y IS NULL, 0, IF({x} < {y}, -1, IF({x} > {y}, 1, 0))))");
    Some(if function == "Set" { format!("(CASE WHEN COUNT(*) = 0 THEN NULL ELSE {sorted} END)") } else { sorted })
}

/// A field of a record: its name, the SQL of its value, its type and, where
/// it is known, which numbers it holds.
pub type Field<'a> = (&'a str, &'a str, &'a Type, Option<&'a Numbers>);

/// Whether every field of the records of a type is known, and every type in it:
/// a stored record is known by the fields a program reads, and may hold others.
pub(crate) fn fully_known(ty: &Type) -> bool {
    match ty {
        Type::Any | Type::Atomic => false,
        Type::List(inner) => fully_known(inner),
        Type::Record { fields, is_opened } => !is_opened && fields.values().all(fully_known),
        _ => true,
    }
}

/// `equal_nested` of values not fully known: as values, whole, which no join hashes.
const EQUAL_AS_VALUES: &str = "IF({0} IS NULL OR {1} IS NULL, NULL, {0} IS NOT DISTINCT FROM {1})";

/// `in_floats` of a list on ClickHouse, null if it is.
const LIST_IN_FLOATS: &str = "if(isNull({0}), NULL, CAST({0} AS Array(Nullable(Float64))))";

/// Whether a type is a list or a record.
pub(crate) fn is_nested(ty: &Type) -> bool {
    matches!(ty, Type::List(_) | Type::Record { .. })
}

/// Whether a value is a record, or a list of them.
pub(crate) fn holds_record(ty: &Type) -> bool {
    matches!(ty, Type::Record { .. }) || matches!(ty, Type::List(inner) if holds_record(inner))
}

/// Map an inferred `Type` to its PostgreSQL type name (logica's `PsqlType`).
/// None when the type is not known: no cast is better than a wrong one
/// (`CAST('ant' AS numeric)` fails).
pub(crate) fn type_to_psql(t: &Type) -> Option<String> {
    match t {
        Type::Number => Some("numeric".to_string()),
        Type::String => Some("text".to_string()),
        Type::Bool => Some("bool".to_string()),
        Type::List(element) if matches!(**element, Type::List(_)) => Some("jsonb[]".to_string()),
        Type::List(element) => type_to_psql(element).map(|e| format!("{}[]", e)),
        _ => None,
    }
}

/// How GROUP BY references columns.
#[derive(Debug, Clone, Copy, PartialEq)]
pub enum GroupBySpec {
    Name,
    Index,
    Expr,
}

/// Abstraction over SQL dialect differences.
/// SQL keywords no engine accepts as a bare identifier (the union of the
/// reserved words of the engines Synalog compiles to that a predicate or a
/// column name can plausibly collide with).
const SQL_KEYWORDS: &[&str] = &[
    "ALL", "ALTER", "AND", "ANY", "ARRAY", "AS", "ASC", "AT", "BETWEEN", "BOTH", "BY", "CASE", "CAST",
    "CHECK", "COLLATE", "COLUMN", "CONSTRAINT", "CREATE", "CROSS", "CURRENT_DATE", "CURRENT_TIME",
    "CURRENT_TIMESTAMP", "CURRENT_USER", "DEFAULT", "DELETE", "DESC", "DISTINCT", "DO", "DROP",
    "ELSE", "END", "EXCEPT", "EXISTS", "FALSE", "FETCH", "FOR", "FOREIGN", "FROM", "FULL", "GRANT",
    "GROUP", "GROUPING", "HAVING", "IN", "INNER", "INSERT", "INTERSECT", "INTERVAL", "INTO", "IS",
    "JOIN", "LATERAL", "LEADING", "LEFT", "LIKE", "LIMIT", "NATURAL", "NOT", "NULL", "OFFSET", "ON",
    "ONLY", "OR", "ORDER", "OUTER", "OVER", "PARTITION", "PRIMARY", "QUALIFY", "RANGE", "REFERENCES",
    "RIGHT", "ROW", "ROWS", "SELECT", "SESSION_USER", "SET", "SOME", "TABLE", "THEN", "TO",
    "TRAILING", "TRUE", "UNION", "UNIQUE", "UNNEST", "UPDATE", "USER", "USING", "VALUES", "WHEN",
    "WHERE", "WINDOW", "WITH",
    // Trino's and Presto's own.
    "CUBE", "CURRENT_CATALOG", "CURRENT_PATH", "CURRENT_ROLE", "CURRENT_SCHEMA", "DEALLOCATE",
    "DESCRIBE", "ESCAPE", "EXECUTE", "EXTRACT", "JSON_ARRAY", "JSON_EXISTS", "JSON_OBJECT",
    "JSON_QUERY", "JSON_TABLE", "JSON_VALUE", "LISTAGG", "LOCALTIME", "LOCALTIMESTAMP", "NORMALIZE",
    "PREPARE", "RECURSIVE", "ROLLUP", "SKIP", "TRIM", "UESCAPE",
    // PostgreSQL's own.
    "ANALYSE", "ANALYZE", "ASYMMETRIC", "DEFERRABLE", "INITIALLY", "PLACING", "RETURNING",
    "SYMMETRIC", "VARIADIC",
    // Statements: where a name is expected, `writes_only_in_home` reads them as such.
    "COPY", "DETACH", "REVOKE", "TRUNCATE",
];

/// SQLite's reserved words beyond `SQL_KEYWORDS`, lowercase.
pub const SQLITE_RESERVED: &[&str] =
    &["add", "autoincrement", "commit", "index", "isnull", "nothing", "notnull", "transaction"];

/// BigQuery's reserved words beyond `SQL_KEYWORDS`, lowercase:
/// https://cloud.google.com/bigquery/docs/reference/standard-sql/lexical#reserved_keywords
pub const BIGQUERY_RESERVED: &[&str] = &[
    "assert_rows_modified", "contains", "current", "define", "enum", "exclude", "following", "groups",
    "hash", "if", "ignore", "lookup", "merge", "new", "no", "nulls", "of", "preceding", "proto",
    "respect", "rollup", "struct", "tablesample", "treat", "unbounded", "within",
];

/// MySQL 8.4's reserved words (lowercase), which a name must be quoted to be:
/// `rank`, `out`, `key`.
pub const MYSQL_RESERVED: &[&str] = &[
    "accessible", "add", "all", "alter", "analyze", "and", "as", "asc", "asensitive", "before",
    "between", "bigint", "binary", "blob", "both", "by", "call", "cascade", "case", "change",
    "char", "character", "check", "collate", "column", "condition", "constraint", "continue",
    "convert", "create", "cross", "cube", "cume_dist", "current_date", "current_time",
    "current_timestamp", "current_user", "cursor", "database", "databases", "day_hour",
    "day_microsecond", "day_minute", "day_second", "dec", "decimal", "declare", "default",
    "delayed", "delete", "dense_rank", "desc", "describe", "deterministic", "distinct",
    "distinctrow", "div", "double", "drop", "dual", "each", "else", "elseif", "empty", "enclosed",
    "escaped", "except", "exists", "exit", "explain", "false", "fetch", "first_value", "float",
    "float4", "float8", "for", "force", "foreign", "from", "fulltext", "function", "generated",
    "get", "grant", "group", "grouping", "groups", "having", "high_priority", "hour_microsecond",
    "hour_minute", "hour_second", "if", "ignore", "in", "index", "infile", "inner", "inout",
    "insensitive", "insert", "int", "int1", "int2", "int3", "int4", "int8", "integer", "intersect",
    "interval", "into", "io_after_gtids", "io_before_gtids", "is", "iterate", "join", "json_table",
    "key", "keys", "kill", "lag", "last_value", "lateral", "lead", "leading", "leave", "left",
    "like", "limit", "linear", "lines", "load", "localtime", "localtimestamp", "lock", "long",
    "longblob", "longtext", "loop", "low_priority", "master_bind", "master_ssl_verify_server_cert",
    "match", "maxvalue", "mediumblob", "mediumint", "mediumtext", "middleint",
    "minute_microsecond", "minute_second", "mod", "modifies", "natural", "not",
    "no_write_to_binlog", "nth_value", "ntile", "null", "numeric", "of", "on", "optimize",
    "optimizer_costs", "option", "optionally", "or", "order", "out", "outer", "outfile", "over",
    "partition", "percent_rank", "precision", "primary", "procedure", "purge", "range", "rank",
    "read", "reads", "read_write", "real", "recursive", "references", "regexp", "release",
    "rename", "repeat", "replace", "require", "resignal", "restrict", "return", "revoke", "right",
    "rlike", "row", "rows", "row_number", "schema", "schemas", "second_microsecond", "select",
    "sensitive", "separator", "set", "show", "signal", "smallint", "spatial", "specific", "sql",
    "sqlexception", "sqlstate", "sqlwarning", "sql_big_result", "sql_calc_found_rows",
    "sql_small_result", "ssl", "starting", "stored", "straight_join", "system", "table",
    "terminated", "then", "tinyblob", "tinyint", "tinytext", "to", "trailing", "trigger", "true",
    "undo", "union", "unique", "unlock", "unsigned", "update", "usage", "use", "using", "utc_date",
    "utc_time", "utc_timestamp", "values", "varbinary", "varchar", "varcharacter", "varying",
    "virtual", "when", "where", "while", "window", "with", "write", "xor", "year_month",
    "zerofill", "tablesample",
];

pub fn is_sql_keyword(name: &str) -> bool {
    SQL_KEYWORDS.iter().any(|k| k.eq_ignore_ascii_case(name))
}

/// A column name as SQL reads it: as is when it is a plain lowercase
/// identifier, quoted by the dialect when it is a keyword (`order`), holds
/// other characters or an uppercase letter (`createdAt`), which an engine
/// that folds unquoted names would otherwise not find. A field written in
/// backticks (`` `Order Note` ``) names the column between them.
pub fn sql_column(field: &str, dialect: &dyn Dialect) -> String {
    let field = field.strip_prefix('`').and_then(|f| f.strip_suffix('`')).unwrap_or(field);
    let plain = field.chars().next().is_some_and(|c| c.is_ascii_lowercase() || c == '_')
        && field.chars().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '_');
    if plain && !is_sql_keyword(field) && !dialect.reserves(field) {
        field.to_string()
    } else {
        dialect.quote_identifier(field)
    }
}

pub trait Dialect {
    fn name(&self) -> &'static str;

    /// Additional built-in functions: Synalog name → SQL template.
    /// Templates use `%s` for single-arg or `{0}`, `{1}` for multi-arg.
    fn built_in_functions(&self) -> HashMap<&'static str, &'static str>;

    /// Whether `Format(fmt, args…)` must be lowered to a string-concatenation
    /// chain because the engine has no printf-style function: PrestoDB 0.293
    /// registers neither `FORMAT` nor `printf`, PostgreSQL's `format` takes
    /// only `%s`, and Trino's needs an argument. Every other engine emits its
    /// native formatting function.
    fn format_uses_concat(&self) -> bool {
        false
    }

    /// The names `Format` lowered to a concatenation (`format_uses_concat`)
    /// writes: an integer's type, a text's, and the length of a text in
    /// characters.
    fn format_types(&self) -> (&'static str, &'static str, &'static str) {
        ("BIGINT", "VARCHAR", "LENGTH")
    }

    /// The type a `Cast` to `name` (a type name, checked plain) casts to: the
    /// name itself, or the engine's name for a standard type its CAST does
    /// not take (MySQL casts to `SIGNED`, not `INTEGER`).
    fn cast_type<'n>(&self, name: &'n str) -> std::borrow::Cow<'n, str> {
        std::borrow::Cow::Borrowed(name)
    }

    /// Whether the engine sorts nulls first in this direction by default.
    /// Synalog sorts them last in both directions, which most engines do;
    /// `ORDER BY` says so where an engine would not.
    fn nulls_first_by_default(&self, _descending: bool) -> bool {
        false
    }

    /// `left == right` of two values either of which may be null, `{0}` and
    /// `{1}`, a value of type `ty` when it is known: a null equals a null, as
    /// a Datalog constant equals itself (null keys join), and nothing else.
    fn equal_values(&self, _ty: &Type) -> &'static str {
        "{0} IS NOT DISTINCT FROM {1}"
    }

    /// The same of two lists or records, where the engine compares none: of
    /// their keys.
    fn same_nested(&self, _ty: &Type) -> Option<String> {
        None
    }

    /// `left != right` of two values either of which may be null: the
    /// negation of `equal_values`.
    fn distinct_values(&self, _ty: &Type) -> &'static str {
        "{0} IS DISTINCT FROM {1}"
    }

    /// `ToInt64` of a whole number written out, `{0}`: nothing to round.
    fn int64_of_literal(&self) -> Option<&'static str> {
        None
    }

    /// `ToInt64` (`ToFloat64` if `float`) of a text `{0}`: the number it
    /// writes, spaces around it or not, a fraction rounded half away from zero;
    /// an error of any other text, which some engines make 0 or null.
    fn number_of_text(&self, float: bool) -> String;

    /// Whether a value no type is known of may be a text too: SQLite types
    /// values, not columns.
    fn types_values(&self) -> bool {
        false
    }

    /// `sql`, a column holding unsigned integers, itself or in its lists and
    /// records, read as `sql_type`, the same with signed ones: an error past
    /// 2^63, not another number.
    fn signed(&self, sql: &str, _sql_type: &str) -> String {
        sql.to_string()
    }

    /// `TryCast({0}, "...")` to what `to` holds, `sql_type` here: null where `{0}` is no such value. A number
    /// is read as `number_of_text` reads it, whatever the type of `{0}`.
    fn try_cast(&self, _to: CastType, sql_type: &str) -> String {
        format!("TRY_CAST({{0}} AS {sql_type})")
    }

    /// `ToString` of a number, the same text on every engine: a whole number
    /// without a decimal point (`5`), every digit below 10^18; any other
    /// number with at most 15 significant digits (what a double holds
    /// reliably) in plain decimal, trailing zeros trimmed (`0.1 + 0.2` is
    /// `0.3`), at most 15 decimals; the engine's own form from 10^38. Large
    /// numbers round in DECIMAL, where engines agree. The value is named
    /// once (a lambda's or a one-row subquery's `synalog_v`): written out at
    /// each use, nested conversions would grow exponentially. A template of
    /// `{0}`.
    fn number_to_string(&self) -> Option<&'static str> {
        None
    }

    /// An expression `{body}` of a value `{0}` named `synalog_v` once, so
    /// the value, an expression maybe, is written and computed once.
    fn bind_value(&self) -> &'static str {
        "(SELECT {body} FROM (SELECT {0} AS synalog_v) AS synalog_n)"
    }

    /// Whether a NaN is not equal to itself here, nor greater than a number,
    /// as it is on the other engines.
    fn nan_apart(&self) -> bool {
        false
    }

    /// `{0} op {1}` where a NaN is the greatest number and equal to itself,
    /// `a` and `b` telling which side may be one; None where SQL's operator
    /// says so.
    fn compared_with_nan(&self, op: &str, a: bool, b: bool) -> Option<&'static str> {
        if !self.nan_apart() {
            return None;
        }
        match op {
            // Two equalities, each side of its own values: a join hashes them.
            "==" if a && b => Some(
                "/* NaN */ (CASE WHEN {0} <> {0} THEN 1 WHEN {0} = {0} THEN 0 END) = (CASE WHEN {1} <> {1} THEN 1 WHEN {1} = {1} THEN 0 END) \
                 AND (CASE WHEN {0} <> {0} OR {0} = 0 THEN 0e0 ELSE {0} END) = (CASE WHEN {1} <> {1} OR {1} = 0 THEN 0e0 ELSE {1} END)",
            ),
            "!=" if a && b => Some("({0} <> {1} AND /* NaN */ ({0} = {0} OR {1} = {1}))"),
            ">" if a => Some("({0} > {1} OR /* NaN */ ({0} <> {0} AND {1} = {1}))"),
            "<" if b => Some("({0} < {1} OR /* NaN */ ({1} <> {1} AND {0} = {0}))"),
            // The last condition is null when the other side is.
            ">=" if a => Some("({0} >= {1} OR /* NaN */ ({0} <> {0} AND ({1} = {1} OR {1} <> {1})))"),
            "<=" if b => Some("({0} <= {1} OR /* NaN */ ({1} <> {1} AND ({0} = {0} OR {0} <> {0})))"),
            _ => None,
        }
    }

    /// The whole number `{0}` beside a float that may be a NaN, where the
    /// engine cannot compare the two as they are.
    fn whole_beside_nan(&self) -> Option<&'static str> {
        None
    }

    /// Every column of `table` but these, in a SELECT; None where the engine
    /// has no form for it.
    fn all_but(&self, _table: &str, _columns: &[String]) -> Option<String> {
        None
    }

    /// Whether `function` tells -0.0 from 0.0 here, which are equal: its
    /// values are then written as [`ONE_ZERO`]. `GROUP BY` is one too, and
    /// `==`, whose join hashes them.
    fn zeros_apart(&self, _function: &str) -> bool {
        false
    }

    /// The list `{0}` of floats with [`ONE_ZERO`], where `zeros_apart`.
    fn list_with_one_zero(&self) -> String {
        format!("transform({{0}}, synalog_v -> {})", ONE_ZERO.replace("{0}", "synalog_v"))
    }

    /// Whether `{0}` is in the list `{1}`, a NaN being equal to itself;
    /// None where the engine's own operator says so.
    fn in_with_nan(&self) -> Option<&'static str> {
        None
    }

    /// `Div` of whole numbers, exact: through a float, one past 2^53 loses
    /// digits. Toward zero, and null by zero.
    fn whole_division(&self) -> &'static str {
        "({0}) / NULLIF({1}, 0)"
    }

    /// The template of a built-in whose first argument holds floats, where
    /// the engine's own function does not take a NaN as the others do: it is
    /// the greatest number, and what is computed of one is one.
    fn of_floats(&self, _function: &str) -> Option<&'static str> {
        None
    }

    /// The template of a product or a sum of decimals, none of them a float,
    /// where a result of too many digits is wrong, not an error as on the
    /// other engines.
    fn of_decimals(&self, _function: &str) -> Option<&'static str> {
        None
    }

    /// Whether whole numbers past 64 bits are wrong here, not an error as on
    /// the other engines: the compiler then writes `checked_arithmetic`.
    fn checks_overflow(&self) -> bool {
        false
    }

    /// `exact`, a calculation, or an error ([`OVERFLOW`]) when one of its
    /// `steps` is past 64 bits.
    fn checked_arithmetic(&self, exact: &str, _steps: &[Step]) -> String {
        exact.to_string()
    }

    /// `body`, where each name stands for its value.
    fn bind_values(&self, _named: &[(&str, &str)], body: &str) -> String {
        body.to_string()
    }

    /// The least and greatest of booleans, where MIN and MAX take none
    /// (PostgreSQL): templates of `%s`.
    fn boolean_min_max(&self) -> Option<(&'static str, &'static str)> {
        None
    }

    /// Whether the engine's GREATEST and LEAST skip a null argument
    /// (PostgreSQL, DuckDB, Spark) instead of being null, as on BigQuery,
    /// SQLite, Trino and Presto.
    fn greatest_skips_nulls(&self) -> bool {
        false
    }

    /// The SQL type of a double.
    fn double_type(&self) -> &'static str {
        "DOUBLE"
    }

    /// The base-10 logarithm.
    fn log10_function(&self) -> &'static str {
        "LOG10"
    }

    /// The text of a boolean, where the engine has no boolean type and
    /// `ToString` would write 1 and 0 (SQLite): a template of `{0}`.
    fn boolean_to_string(&self) -> Option<&'static str> {
        None
    }

    /// Whether `OFFSET` can skip rows. PrestoDB disables it by default
    /// (`offset_clause_enabled`): a page past its first row is then taken
    /// by numbering the rows.
    fn supports_offset(&self) -> bool {
        true
    }

    /// The clause that takes a page of rows: `LIMIT` before `OFFSET`, as
    /// SQLite requires; Trino and Presto take `OFFSET` first.
    fn pagination_clause(&self, limit: Option<u64>, offset: Option<u64>) -> String {
        let mut clause = String::new();
        if let Some(limit) = limit {
            clause.push_str(&format!("\nLIMIT {}", limit));
        }
        if let Some(offset) = offset {
            clause.push_str(&format!("\nOFFSET {}", offset));
        }
        clause
    }

    /// Infix operator overrides: Synalog operator → SQL template.
    fn infix_operators(&self) -> HashMap<&'static str, &'static str>;

    /// Field/subscript access on a record or table.
    fn subscript(&self, record: &str, subscript: &str, record_is_table: bool) -> String;

    /// A record's field name as the dialect writes it in a record literal, a
    /// row type and a field access: quoted when it is a keyword (`inner`) or
    /// not a plain identifier, like a column.
    fn record_field(&self, name: &str) -> String {
        let plain = name.chars().next().is_some_and(|c| c.is_ascii_alphabetic() || c == '_')
            && name.chars().all(|c| c.is_ascii_alphanumeric() || c == '_');
        if name == "*" || (plain && !is_sql_keyword(name) && !self.reserves(name)) {
            name.to_string()
        } else {
            self.quote_identifier(name)
        }
    }

    /// Whether the engine reserves a word that no other does (beyond
    /// `SQL_KEYWORDS`), which a name must then be quoted to be.
    fn reserves(&self, _name: &str) -> bool {
        false
    }

    /// Whether the engine reads `NULLS FIRST` and `NULLS LAST` in an ORDER
    /// BY; where it does not, `nulls_ordered` writes their order.
    fn has_nulls_order(&self) -> bool {
        true
    }

    /// What a window is partitioned by for a value `{0}`, where the engine takes
    /// none of its type.
    fn partition_key(&self, _ty: &Type, _number: Option<Number>) -> Option<String> {
        None
    }

    /// Whether ORDER BY, with the nulls first or last, does not take a NaN for
    /// the greatest number.
    fn misplaces_nan(&self, _nulls_first: bool) -> bool {
        false
    }

    /// What floats `column` are sorted by before their values, so that a NaN is
    /// the greatest.
    fn nan_ordered(&self, column: &str, descending: bool, nulls_first: bool) -> String {
        let (nan, number) = (format!("COALESCE({column} != {column}, FALSE)"), format!("COALESCE({column} = {column}, FALSE)"));
        match (descending, nulls_first) {
            (false, false) => format!("{number} DESC"),
            (false, true) => nan,
            (true, false) => format!("{nan} DESC"),
            (true, true) => number,
        }
    }

    /// `item` sorted with nulls first or last: standard SQL's `NULLS FIRST`
    /// or `NULLS LAST`, a sort by whether `column` is null before it where
    /// the engine has neither (MySQL).
    fn nulls_ordered(&self, item: &str, column: &str, first: bool) -> String {
        if self.has_nulls_order() {
            format!("{} NULLS {}", item, if first { "FIRST" } else { "LAST" })
        } else {
            format!("{} IS {}NULL, {}", column, if first { "NOT " } else { "" }, item)
        }
    }

    /// Synalog source code for the dialect's standard library.
    fn library_program(&self) -> &'static str;

    /// Functions a built-in calls that the engine does not have, each a
    /// (name, statement creating it for the script): the statement precedes
    /// every statement of a plan calling the function.
    fn function_definitions(&self) -> &'static [(&'static str, &'static str)] {
        &[]
    }

    /// UNNEST phrase template with `{0}` for array, `{1}` for alias.
    fn unnest_phrase(&self) -> &'static str;

    /// `unnest_phrase` for an array of records, whose element must stay one
    /// value (PostgreSQL spreads a composite into a column per field).
    fn unnest_records_phrase(&self) -> &'static str {
        self.unnest_phrase()
    }

    /// Array literal construction template.
    fn array_phrase(&self) -> &'static str;

    /// How GROUP BY references columns.
    fn group_by_spec_by(&self) -> GroupBySpec;

    /// Format a predicate literal for SQL.
    fn predicate_literal(&self, name: &str) -> String {
        format!("'predicate_name:{}'", name)
    }

    /// Whether this dialect is PostgreSQL-compatible.
    fn is_postgresqlish(&self) -> bool {
        false
    }

    /// CASCADE keyword for DROP statements.
    fn cascading_deletion_word(&self) -> &'static str {
        ""
    }

    /// A whole number written out.
    fn integer_literal(&self, text: &str) -> String {
        text.to_string()
    }

    /// A number written with a decimal point (`1.5`), which is a float.
    fn float_literal(&self, text: &str) -> String {
        text.to_string()
    }

    /// The set difference of two queries' rows.
    fn except_distinct(&self) -> &'static str {
        "EXCEPT"
    }

    /// `name` quoted as an identifier (standard SQL: double quotes).
    fn quote_identifier(&self, name: &str) -> String {
        quoted(name, |s| synalog_verified::quote::doubled(s, '"'))
    }

    /// Whether table materialization uses `CREATE OR REPLACE TABLE` instead
    /// of `DROP TABLE IF EXISTS` + `CREATE TABLE`.
    fn supports_create_or_replace_table(&self) -> bool {
        false
    }

    /// What follows `CREATE TABLE name` before `AS`: ClickHouse needs the
    /// table's engine.
    fn create_table_options(&self) -> &'static str {
        ""
    }

    /// The options of a grounded table that stays after a run: as another,
    /// but one that lasts (ClickHouse's `Memory` is lost when it restarts).
    fn lasting_table_options(&self) -> &'static str {
        self.create_table_options()
    }

    /// Whether a subquery counting the rows of the outer row reads null
    /// where it counts none (ClickHouse decorrelates it into a join, whose
    /// missing side is null): such a count is then read as 0.
    fn correlated_count_may_be_null(&self) -> bool {
        false
    }

    /// Whether a negation tied to the outer row by equalities is compiled
    /// as an uncorrelated membership, `(keys) NOT IN (SELECT ...)`, instead
    /// of a correlated subquery: ClickHouse decorrelates such a subquery into
    /// a join that drops a null key (`IS NOT DISTINCT FROM` included). Its
    /// session reads a null in `IN` as a value (`transform_null_in`).
    fn negation_by_membership(&self) -> bool {
        false
    }

    /// Whether a subquery that reads the outer row is computed for all the
    /// outer rows at once and joined to them, instead of per row. `hard`: it
    /// holds another subquery, or reads the outer row elsewhere than in
    /// comparisons, which Trino refuses. ClickHouse, Presto and Spark join
    /// every one. ClickHouse drops a null key, and counts the subquery's rows
    /// once per equal outer row; Presto finds no row of `a = outer.x AND
    /// b <> outer.x`; Spark has no plan where the outer rows are a UNION ALL.
    fn joins_subquery(&self, _hard: bool) -> bool {
        false
    }

    /// The key of a value `{0}` of type `ty` in that join, equal for the same
    /// value or null alone, where the engine hashes no `IS NOT DISTINCT FROM`.
    fn hashed_key(&self, _ty: &Type) -> Option<String> {
        None
    }

    /// Whether an unnesting is a clause that follows the tables of the FROM
    /// list (ClickHouse's `ARRAY JOIN`), instead of an item of the list.
    fn unnest_is_clause(&self) -> bool {
        false
    }

    /// Whether a name in an expression of an ORDER BY (`k IS NULL`) reads
    /// the columns of the query's tables before its output's (MySQL): an
    /// ordered query is then wrapped, its ORDER BY reading the output.
    fn order_by_reads_tables(&self) -> bool {
        false
    }

    /// A value read out of a list or a record (`json`), as a value of type
    /// `ty`, where the dialect keeps lists and records in JSON and a value
    /// read out of one stays JSON (MySQL: a text is quoted, a null is JSON's
    /// own). None to keep it as it is.
    fn json_scalar(&self, _json: &str, _ty: &Type, _number: Option<Number>) -> Option<String> {
        None
    }

    /// `array` (an empty array or a null) typed as an array of `element`,
    /// when the dialect writes one.
    fn typed_array(&self, _array: &str, _element: &Type) -> Option<String> {
        None
    }

    /// The template of a function whose arguments `lists` are lists, where it
    /// takes no null list itself: null when one is.
    fn of_null_lists(&self, _template: &str, _lists: &[usize]) -> Option<String> {
        None
    }

    /// `list`, the empty list if it is null, where an unnesting takes no null.
    fn list_or_empty(&self, list: &str) -> String {
        list.to_string()
    }

    /// Whether a list that holds no value, which has no type, takes a cast to the
    /// one its place knows: one of texts, as the engine says, meets no other.
    fn types_empty_lists(&self) -> bool {
        self.types_lists()
    }

    /// Whether lists that meet must have one type (`ExprTranslator::list_casts`).
    fn types_lists(&self) -> bool {
        false
    }

    /// `{0}`, a list or a record of type `ty`, as an element of a list, where
    /// that is not the value itself: PostgreSQL's arrays hold no arrays (it
    /// makes one grid of them), SQLite's JSON is text once read.
    fn as_element(&self, _ty: &Type) -> Option<&'static str> {
        None
    }

    /// `sql`, a column of a table of the database, of type `ty`, as the lists
    /// `as_element` writes: PostgreSQL stores a list of lists as a grid.
    fn stored(&self, _ty: &Type, sql: &str) -> String {
        sql.to_string()
    }

    /// `{0}`, an element of a list `as_element` wrote, as the value of type
    /// `ty` it is. `number` is which its numbers are.
    fn of_element(&self, _ty: &Type, _number: Option<Number>) -> Option<String> {
        None
    }

    /// The template of `List`, `Set`, `Sort` or `Unique` of lists or records
    /// (`ty`), where the engine's own does not order or hold them.
    fn of_nested(&self, _function: &str, _ty: &Type, _number: Option<Number>) -> Option<String> {
        None
    }

    /// `{0}`, what ArgMin or ArgMax picked, as a value of type `ty`.
    fn picked(&self, _ty: &Type, _number: Option<Number>) -> String {
        "{0}".to_string()
    }

    /// What `function`, a helper of the library, writes of a value `{0}` of
    /// type `ty`, when it depends on the type.
    fn library_helper(&self, function: &str, ty: &Type) -> Option<String> {
        (function == "SynalogOrderKey" && is_nested(ty)).then(|| self.comparable(ty, "{0}"))
    }

    /// `sql`, of type `ty`, as a value the engine orders as the others do:
    /// lists and records by what they hold, one after the other, a null in
    /// them the greatest.
    fn comparable(&self, _ty: &Type, sql: &str) -> String {
        sql.to_string()
    }

    /// The template that writes `{0}`, of type `ty`, as `row_field_type`.
    fn as_row_field(&self, ty: &Type, numbers: Option<&Numbers>) -> String {
        format!("CAST({{0}} AS {})", self.row_field_type(ty, numbers))
    }

    /// The same for `[]` or `null`, written there.
    fn written_as_row_field(&self, ty: &Type, numbers: Option<&Numbers>) -> String {
        self.as_row_field(ty, numbers)
    }

    /// The null of a column whose type `ty` is known, where the engine takes
    /// one of no type for a number or a text.
    fn typed_null(&self, _ty: &Type, _numbers: Option<&Numbers>) -> Option<String> {
        None
    }

    /// Whether an operator takes no `null` written out, but a typed one.
    fn refuses_null_operands(&self) -> bool {
        false
    }

    /// `{0}`, an element of a list as an unnesting names it, as the value of
    /// type `ty` it is, where `as_element` wrote another.
    fn unnested(&self, _ty: &Type) -> Option<&'static str> {
        None
    }

    /// `sql`, a column of type `ty`, as the engine returns and stores it, where
    /// its nulls make it write the value another way; `reading`, the value of
    /// what it stored so.
    fn held(&self, _ty: &Type, _nulls: &Nulls, _sql: &str, _reading: bool) -> Option<String> {
        None
    }

    /// Whether a GROUP BY takes no key of type `ty`, but its `group_key`.
    fn groups_by_its_key(&self, _ty: &Type) -> bool {
        false
    }

    /// `sql`, of type `ty`, as what GROUP BY tells values apart by.
    fn group_key(&self, _ty: &Type, sql: &str) -> String {
        sql.to_string()
    }

    /// `{0} op {1}` of two lists or records of type `ty`, where the engine's
    /// own does not say that two of them that hold a null are equal.
    fn equal_nested(&self, _ty: &Type) -> Option<String> {
        None
    }

    /// `{0}`, a number or a list of numbers (`ty`), in floats, where a whole
    /// number and a float have no common type.
    fn in_floats(&self, _ty: &Type) -> Option<&'static str> {
        None
    }

    /// Whether a constant list or record of floats is compared as the value of
    /// a subquery. DuckDB before 2.0 casts a constant to the type of the column
    /// it is compared to, and so takes `[2]` for equal to `[2.5]`.
    fn hides_nested_constants(&self) -> bool {
        false
    }

    /// Whether the keys of a group are computed in a subquery. Presto's
    /// optimizer never ends on `SELECT x, 0 ... WHERE x = 0 GROUP BY 1, 2`: a
    /// key that a condition sets to the value another key is computed to be.
    fn computes_keys_first(&self) -> bool {
        false
    }

    /// A condition always true of the one row of an aggregation with no key.
    /// Spark's optimizer takes an aggregation of constants over it (`MIN(1)`,
    /// a negation) for one over the rows below, and forgets the row.
    fn having_of_one_row(&self) -> Option<&'static str> {
        None
    }

    /// Whether `{0}`, of any type, is null.
    fn is_missing(&self) -> &'static str {
        "{0} IS NULL"
    }

    /// SQL for an empty array literal.
    fn empty_array_literal(&self) -> String {
        let ap = self.array_phrase();
        if ap.contains("%s") {
            ap.replace("%s", "")
        } else if ap.is_empty() {
            "[]".to_string()
        } else {
            format!("{}()", ap)
        }
    }

    /// Record/struct construction SQL. The type of a field lets typed dialects (trino/presto `CAST(ROW … AS ROW(…))`, psql
    /// composite types) declare field types. Dialects with self-describing
    /// struct literals ignore it.
    fn record_literal(&self, fields: &[Field]) -> String;

    /// SQL type name for an atomic (non-record) value, used when building typed
    /// record literals. The default suits ANSI-ish engines (trino/presto);
    /// PostgreSQL overrides with its own spellings.
    fn scalar_sql_type(&self, ty: &Type) -> String {
        match ty {
            Type::Number => "double".to_string(),
            Type::Bool => "boolean".to_string(),
            Type::List(inner) => format!("array({})", self.scalar_sql_type(inner)),
            _ => "varchar".to_string(),
        }
    }

    /// Whether a value of type `ty` has an SQL type told by its numbers, so that
    /// those of whole numbers and of floats are two types: a record, where it is
    /// written with the types of its fields.
    fn typed_by_numbers(&self, _ty: &Type) -> bool {
        false
    }

    /// `{0} % {1}` of numbers that may be fractions, where the engine's own takes
    /// none.
    fn remainder_of_fractions(&self) -> Option<&'static str> {
        None
    }

    /// Inline SQL type for a record field, recursing into nested records as
    /// `ROW(field type, …)` (trino/presto). Fields are emitted in canonical
    /// (sorted) order so the type matches the value emitted by `record_literal`.
    fn row_field_type(&self, ty: &Type, numbers: Option<&Numbers>) -> String {
        match ty {
            Type::Number if numbers == Some(&Numbers::Of(Number::Int)) => "bigint".to_string(),
            Type::List(inner) => format!("array({})", self.row_field_type(inner, numbers)),
            Type::Record { fields, .. } => {
                let mut items: Vec<(&String, &Type)> = fields.iter().collect();
                items.sort_by(|a, b| a.0.cmp(b.0));
                let parts: Vec<String> = items
                    .iter()
                    .map(|(k, t)| format!("{} {}", self.record_field(k), self.row_field_type(t, numbers.and_then(|n| n.field(k)))))
                    .collect();
                format!("ROW({})", parts.join(", "))
            }
            _ => self.scalar_sql_type(ty),
        }
    }

    /// String literal formatting.
    fn str_literal(&self, s: &str) -> String {
        quoted(s, |s| synalog_verified::quote::doubled(s, '\''))
    }

    /// Whether combine rules should be decorated with MagicalEntangle.
    /// BigQuery, Trino, Presto, Databricks do NOT decorate;
    /// SQLite, DuckDB, PostgreSQL do.
    /// Whether combine rules should be decorated with MagicalEntangle.
    /// When true, `rule_translate::decorate_combine_rule()` performs the AST transformation.
    fn decorate_combine_rule(&self) -> bool {
        true
    }

    /// Whether those of a subquery that reads the outer row are: an aggregate of
    /// outer values alone would be the outer query's (`Max{ g :- P() }`), which
    /// would give one row.
    fn ties_outer_aggregates(&self) -> bool {
        self.decorate_combine_rule()
    }

    /// Generate a SQL condition that tests whether `column_expr` matches a regex `pattern`.
    /// Default uses REGEXP_LIKE (BigQuery, Trino, Presto, Databricks).
    fn regex_match_condition(&self, column_expr: &str, pattern: &str) -> String {
        // The pattern is a string literal like any other: the dialect's own
        // escapes (a backslash ends a literal on Spark and BigQuery otherwise).
        format!("REGEXP_LIKE({}, {})", column_expr, self.str_literal(pattern))
    }

    /// Cast an arbitrary expression to this dialect's string type, so the
    /// regex search can match any column. Mirrors the `ToString` cast target;
    /// the default is `TEXT` (sqlite, psql, duckdb).
    fn string_cast(&self, expr: &str) -> String {
        format!("CAST({} AS TEXT)", expr)
    }

    /// One-row relation backing the `Today` built-in concept: a `date` column
    /// holding the current date as a `YYYY-MM-DD` string. Inlined by the
    /// compiler so no runtime table is required.
    fn today_relation_sql(&self) -> String {
        "(SELECT CAST(CURRENT_DATE() AS STRING) AS date)".to_string()
    }

    /// One-row relation backing the `Now` built-in concept: a `timestamp`
    /// column holding the current instant as the dialect's native timestamp
    /// type (apply the `ToString`/`Substr` pipeline to read parts of it).
    fn now_relation_sql(&self) -> String {
        "(SELECT CURRENT_TIMESTAMP() AS timestamp)".to_string()
    }
}

/// SQL engines (dialects) supported by the compiler.
///
/// Single source of truth for valid engine names — keep in sync with the match
/// arms in [`get`].
pub const SUPPORTED_ENGINES: &[&str] = &[
    "bigquery", "sqlite", "psql", "trino", "presto", "databricks", "duckdb", "clickhouse", "mysql",
];

/// Get a dialect by engine name.
pub fn get(engine: &str) -> Result<Box<dyn Dialect>, CompileError> {
    match engine {
        "bigquery" => Ok(Box::new(BigQueryDialect)),
        "sqlite" => Ok(Box::new(SqLiteDialect)),
        "psql" => Ok(Box::new(PostgreSqlDialect)),
        "trino" => Ok(Box::new(TrinoDialect)),
        "presto" => Ok(Box::new(PrestoDialect)),
        "databricks" => Ok(Box::new(DatabricksDialect)),
        "duckdb" => Ok(Box::new(DuckDbDialect)),
        "clickhouse" => Ok(Box::new(ClickHouseDialect)),
        "mysql" => Ok(Box::new(MySqlDialect)),
        _ => Err(CompileError::new(
            format!(
                "Unsupported engine '{}'. Supported engines: {}; pass one of them.",
                engine,
                SUPPORTED_ENGINES.join(", ")
            ),
            "",
        )),
    }
}

// ---------------------------------------------------------------------------
// BigQuery
// ---------------------------------------------------------------------------

pub struct BigQueryDialect;

impl Dialect for BigQueryDialect {
    fn cast_type<'n>(&self, name: &'n str) -> std::borrow::Cow<'n, str> {
        std::borrow::Cow::Borrowed(match name.to_ascii_uppercase().as_str() {
            "TEXT" | "VARCHAR" => "STRING",
            "DOUBLE" | "FLOAT" | "REAL" | "DOUBLE PRECISION" => "FLOAT64",
            _ => name,
        })
    }
    fn reserves(&self, name: &str) -> bool {
        BIGQUERY_RESERVED.iter().any(|w| w.eq_ignore_ascii_case(name))
    }
    fn whole_division(&self) -> &'static str { "DIV({0}, NULLIF({1}, 0))" }
    fn try_cast(&self, to: CastType, sql_type: &str) -> String {
        match to {
            // Every whole number type is an INT64 here.
            CastType::Int(least, most) => {
                let whole = "SAFE_CAST(ROUND(SAFE_CAST(TRIM(CAST({0} AS STRING)) AS BIGNUMERIC)) AS INT64)";
                if least == i64::MIN { return whole.to_string(); }
                let within = format!("IF(synalog_v BETWEEN {least} AND {most}, synalog_v, NULL)");
                self.bind_value().replace("{body}", &within).replace("{0}", whole)
            }
            _ => format!("SAFE_CAST({{0}} AS {sql_type})"),
        }
    }
    fn number_of_text(&self, float: bool) -> String {
        if float { "CAST(TRIM({0}) AS FLOAT64)" } else { "CAST(ROUND(CAST(TRIM({0}) AS BIGNUMERIC)) AS INT64)" }.to_string()
    }
    // It orders no record or list, and compares no list: their JSON text, in
    // the order of what they hold.
    fn comparable(&self, ty: &Type, sql: &str) -> String {
        match is_nested(ty) {
            true if fully_known(ty) => format!("synalog_order(TO_JSON_STRING({sql}), {})", self.str_literal(&bigquery_kind(ty, false))),
            true => format!("TO_JSON_STRING({sql})"),
            false => sql.to_string(),
        }
    }
    fn types_empty_lists(&self) -> bool { true }
    // A list, as a record, of whole numbers is no list of floats.
    fn typed_by_numbers(&self, ty: &Type) -> bool { is_nested(ty) }
    fn scalar_sql_type(&self, ty: &Type) -> String {
        match ty {
            Type::Number => "FLOAT64".to_string(),
            Type::Bool => "BOOL".to_string(),
            _ => "STRING".to_string(),
        }
    }
    fn row_field_type(&self, ty: &Type, numbers: Option<&Numbers>) -> String {
        match ty {
            // A null takes the type of any number.
            Type::Number if matches!(numbers, Some(Numbers::Of(Number::Int) | Numbers::Nothing)) => "INT64".to_string(),
            Type::List(inner) if matches!(**inner, Type::List(_)) => format!("ARRAY<STRUCT<synalog_l {}>>", self.row_field_type(inner, numbers)),
            Type::List(inner) => format!("ARRAY<{}>", self.row_field_type(inner, numbers)),
            Type::Record { .. } => {
                let fields: Vec<String> = fields_in_order(ty).iter()
                    .map(|(f, t)| format!("{} {}", self.record_field(f), self.row_field_type(t, numbers.and_then(|n| n.field(f)))))
                    .collect();
                format!("STRUCT<{}>", fields.join(", "))
            }
            _ => self.scalar_sql_type(ty),
        }
    }
    fn as_row_field(&self, ty: &Type, numbers: Option<&Numbers>) -> String { bigquery_cast(self, ty, numbers, "{0}") }
    fn written_as_row_field(&self, ty: &Type, numbers: Option<&Numbers>) -> String {
        format!("CAST({{0}} AS {})", self.row_field_type(ty, numbers))
    }
    fn typed_null(&self, ty: &Type, numbers: Option<&Numbers>) -> Option<String> {
        let numbers = if *ty == Type::Number { Some(&Numbers::Nothing) } else { numbers };
        fully_known(ty).then(|| self.written_as_row_field(ty, numbers).replace("{0}", "null"))
    }
    // Of numbers, it is typed where they are known.
    fn typed_array(&self, array: &str, element: &Type) -> Option<String> {
        let list = Type::List(Box::new(element.clone()));
        (fully_known(element) && !holds_number(element)).then(|| self.written_as_row_field(&list, None).replace("{0}", array))
    }
    fn refuses_null_operands(&self) -> bool { true }
    // Every comparison with a NaN is false here, and `!=` true; it sorts first.
    // So `x = x DESC, x` is the order of the other engines, NaN then null last,
    // of any type.
    fn nan_apart(&self) -> bool { true }
    fn misplaces_nan(&self, _nulls_first: bool) -> bool { true }
    fn in_with_nan(&self) -> Option<&'static str> {
        Some("(CASE WHEN {0} IS NOT NULL AND {1} IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST({1}) AS synalog_m \
              WHERE synalog_m = {0} OR /* NaN */ (synalog_m != synalog_m AND {0} != {0})) END)")
    }
    // MIN and MAX of a NaN are one.
    fn of_floats(&self, function: &str) -> Option<&'static str> {
        macro_rules! least {
            ($over:literal) => { concat!("COALESCE(/* NaN */ MIN(IF({0} = {0}, {0}, NULL))", $over, ", MIN({0})", $over, ")") };
        }
        match function {
            "Min" => Some(least!("")),
            "CumulativeMin" => Some(least!(" OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)")),
            "WindowMin" => Some(least!(" OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN {3} PRECEDING AND CURRENT ROW)")),
            _ => None,
        }
    }
    fn regex_match_condition(&self, column_expr: &str, pattern: &str) -> String {
        format!("REGEXP_CONTAINS({}, {})", column_expr, self.str_literal(pattern))
    }
    fn remainder_of_fractions(&self) -> Option<&'static str> {
        Some("MOD(CAST({0} AS BIGNUMERIC), NULLIF(CAST({1} AS BIGNUMERIC), 0))")
    }
    fn same_nested(&self, ty: &Type) -> Option<String> {
        is_nested(ty).then(|| format!("{} = {}", bigquery_key(self, ty, "{0}"), bigquery_key(self, ty, "{1}")))
    }
    // It has no `=` of arrays. The JSON text of a null is 'null'.
    fn equal_nested(&self, ty: &Type) -> Option<String> {
        Some(format!("IF({{0}} IS NULL, NULL, {}) = IF({{1}} IS NULL, NULL, {})", bigquery_key(self, ty, "{0}"), bigquery_key(self, ty, "{1}")))
    }
    // An array holds no array: each is in a record of its own.
    fn as_element(&self, ty: &Type) -> Option<&'static str> {
        matches!(ty, Type::List(_)).then_some("STRUCT({0} AS synalog_l)")
    }
    fn of_element(&self, ty: &Type, _number: Option<Number>) -> Option<String> { self.unnested(ty).map(str::to_string) }
    fn unnested(&self, ty: &Type) -> Option<&'static str> {
        matches!(ty, Type::List(_)).then_some("{0}.synalog_l")
    }
    fn picked(&self, ty: &Type, _number: Option<Number>) -> String { self.unnested(ty).unwrap_or("{0}").to_string() }
    // A query holds a null in an array, but returns and stores none: each
    // element that may be one is in a record, `synalog_v`. It returns and
    // stores a null array as an empty one: one that may be null is in a
    // record, `synalog_l`, null with it.
    fn held(&self, ty: &Type, nulls: &Nulls, sql: &str, reading: bool) -> Option<String> {
        match ty {
            Type::List(inner) => {
                let list = if nulls.null_list && reading { format!("{sql}.synalog_l") } else { sql.to_string() };
                let elements = held_elements(self, inner, &nulls.element(), &list, reading);
                if !nulls.null_list || reading && elements.is_none() {
                    return elements.or(nulls.null_list.then_some(list));
                }
                let list = elements.unwrap_or(list);
                let list = if reading { list } else { format!("STRUCT({list} AS synalog_l)") };
                Some(format!("IF({sql} IS NULL, NULL, {list})"))
            }
            Type::Record { .. } => {
                let fields: Vec<String> = fields_in_order(ty).into_iter()
                    .filter_map(|(f, t)| {
                        let value = self.held(t, &nulls.field(f), &self.subscript(sql, f, false), reading)?;
                        Some(format!("{value} AS {}", self.record_field(f)))
                    })
                    .collect();
                (!fields.is_empty()).then(|| format!("IF({sql} IS NULL, NULL, (SELECT AS STRUCT {sql}.* REPLACE({})))", fields.join(", ")))
            }
            _ => None,
        }
    }
    fn groups_by_its_key(&self, ty: &Type) -> bool { is_nested(ty) }
    fn group_key(&self, ty: &Type, sql: &str) -> String { bigquery_key(self, ty, sql) }
    // It partitions by no float: by its text, that of 0.0 for -0.0.
    fn partition_key(&self, ty: &Type, number: Option<Number>) -> Option<String> {
        match ty {
            Type::Number if number != Some(Number::Int) => Some("CAST(IF({0} = 0, 0, {0}) AS STRING)".to_string()),
            _ => is_nested(ty).then(|| self.group_key(ty, "{0}")),
        }
    }
    fn library_helper(&self, function: &str, ty: &Type) -> Option<String> {
        match function {
            "SynalogItem" => self.as_element(ty).map(str::to_string),
            "SynalogAscending" => is_nested(ty).then(|| format!("{{0}} IS NULL, {}", self.comparable(ty, "{0}"))),
            _ => is_nested(ty).then(|| format!("IF({{0}} IS NULL, NULL, {}) desc", self.comparable(ty, "{0}"))),
        }
    }
    fn of_nested(&self, function: &str, ty: &Type, _number: Option<Number>) -> Option<String> {
        let item = self.as_element(ty).unwrap_or("{0}");
        let kind = self.str_literal(&format!("[{}]", bigquery_kind(ty, true)));
        let best = |order: &str| self.picked(ty, None).replace("{0}", &format!(
            "ARRAY_AGG({item} ORDER BY IF({{0}} IS NULL, 1, 0), {}{order} LIMIT 1)[SAFE_OFFSET(0)]", self.comparable(ty, "{0}")
        ));
        Some(match function {
            "List" => format!("ARRAY_AGG({item})"),
            "Set" => format!("synalog_ordered(ARRAY_AGG({item}), {kind}, TRUE)"),
            "Sort" => format!("synalog_ordered({{0}}, {kind}, FALSE)"),
            "Unique" => format!("synalog_ordered({{0}}, {kind}, TRUE)"),
            "Count" => format!("COUNT(DISTINCT IF({{0}} IS NULL, NULL, {}))", bigquery_key(self, ty, "{0}")),
            "in" => format!("(CASE WHEN {{0}} IS NOT NULL AND {{1}} IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST({{1}}) AS synalog_e WHERE {} = {}) END)",
                bigquery_key(self, ty, &self.unnested(ty).unwrap_or("{0}").replace("{0}", "synalog_e")), bigquery_key(self, ty, "{0}")),
            "Max" => best(" DESC"),
            "Min" => best(""),
            _ => return None,
        })
    }
    fn bind_value(&self) -> &'static str { "(SELECT {body} FROM UNNEST([{0}]) AS synalog_v)" }
    fn double_type(&self) -> &'static str { "FLOAT64" }
    fn number_to_string(&self) -> Option<&'static str> {
        Some("(SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([{0}]) AS synalog_v)")
    }
    fn nulls_first_by_default(&self, descending: bool) -> bool { !descending }
    fn except_distinct(&self) -> &'static str {
        "EXCEPT DISTINCT"
    }

    fn quote_identifier(&self, name: &str) -> String {
        // Double quotes make a string here: identifiers take backticks,
        // with a string's backslash escapes.
        quoted(name, |s| synalog_verified::quote::backslashed(s, '`', false, false))
    }

    fn name(&self) -> &'static str { "bigquery" }
    fn all_but(&self, table: &str, columns: &[String]) -> Option<String> {
        Some(format!("{table}.* EXCEPT ({})", columns.iter().map(|c| sql_column(c, self)).collect::<Vec<_>>().join(", ")))
    }
    fn string_cast(&self, expr: &str) -> String { format!("CAST({} AS STRING)", expr) }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        m.insert("MagicalEntangle", "(CASE WHEN {1} = 0 THEN {0} ELSE NULL END)");
        m.insert("Set", "synalog_set(ARRAY_AGG({0}))");
        m.insert("Sort", "(SELECT CASE WHEN synalog_l IS NOT NULL THEN ARRAY(SELECT x FROM UNNEST(synalog_l) as x ORDER BY x = x DESC, x) END FROM (SELECT {0} AS synalog_l) AS synalog_n)");
        m.insert("Unique", "synalog_set({0})");
        // What ArgMin and ArgMax order by, wrapped so that a number is not a
        // column index (records and lists: `library_helper`).
        m.insert("SynalogAscending", "{0} = {0} desc, [{0}][offset(0)]");
        m.insert("SynalogDescending", "{0} != {0} desc, [{0}][offset(0)] desc");
        // A list an aggregate collected, of its first argument's values.
        m.insert("SynalogHeld", "{1}");
        // A list as an item of a list (`library_helper`).
        m.insert("SynalogItem", "{0}");
        // LIKE, whatever the case.
        m.insert("ILike", "(LOWER({0}) LIKE LOWER({1}))");
        // The median, exact, between the two middle values for an even count.
        m.insert("Median", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE (ARRAY_AGG({0} IGNORE NULLS ORDER BY {0} = {0} DESC, {0})[OFFSET(DIV(COUNT({0}) - 1, 2))] + ARRAY_AGG({0} IGNORE NULLS ORDER BY {0} = {0} DESC, {0})[OFFSET(DIV(COUNT({0}), 2))]) / 2 END)");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE CAST(ARRAY_AGG({0} IGNORE NULLS ORDER BY {0} = {0} DESC, {0})[OFFSET(CAST(FLOOR((COUNT({0}) - 1) * {1}) AS INT64))] AS FLOAT64) + ((COUNT({0}) - 1) * {1} - FLOOR((COUNT({0}) - 1) * {1})) * (CAST(ARRAY_AGG({0} IGNORE NULLS ORDER BY {0} = {0} DESC, {0})[OFFSET(CAST(CEIL((COUNT({0}) - 1) * {1}) AS INT64))] AS FLOAT64) - CAST(ARRAY_AGG({0} IGNORE NULLS ORDER BY {0} = {0} DESC, {0})[OFFSET(CAST(FLOOR((COUNT({0}) - 1) * {1}) AS INT64))] AS FLOAT64)) END)");
        // The most frequent value, the least of those as frequent.
        m.insert("Mode", "synalog_mode(ARRAY_AGG({0} IGNORE NULLS))");
        m.insert("DateDiffDay", "DATE_DIFF(CAST({0} AS DATE), CAST({1} AS DATE), DAY)");
        // String distances over characters, from BigQuery's temporary JavaScript
        // functions (`function_definitions`): EDIT_DISTANCE is not documented to
        // count characters, and a recursive WITH is refused inside an expression.
        m.insert("Levenshtein", "synalog_levenshtein({0}, {1})");
        m.insert("JaroWinkler", "synalog_jaro_winkler({0}, {1})");
        // A date `{1}` days after `{0}`, as `YYYY-MM-DD`; the days from `{1}` to `{0}`.
        m.insert("DateAddDay", "FORMAT_DATE('%F', DATE_ADD(CAST({0} AS DATE), INTERVAL {1} DAY))");
        m.insert("RegexpContains", "REGEXP_CONTAINS({0}, {1})");
        m.insert("Div", "CAST((CASE WHEN (({0}) < 0) <> (({1}) < 0) THEN CEIL(CAST({0} AS FLOAT64) / NULLIF({1}, 0)) ELSE FLOOR(CAST({0} AS FLOAT64) / NULLIF({1}, 0)) END) AS INT64)");
        // LIKE has no ESCAPE clause here: a backslash escapes already.
        m.insert("Like", "({0} LIKE {1})");
        m.insert("Pow", "POW(CAST({0} AS FLOAT64), {1})");
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        m.insert("++", "%s || %s");
        // A decimal divides at its own scale, of 9 digits.
        m.insert("/", "CAST(%s AS FLOAT64) / NULLIF(%s, 0)");
        // A null in the list is no value, as on the other engines.
        m.insert("in", "(CASE WHEN {0} IS NOT NULL AND {1} IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST({1}) AS synalog_m WHERE synalog_m = {0}) END)");
        // A float, as elsewhere: of numerics POW gives a numeric.
        m.insert("^", "POW(CAST(%s AS FLOAT64), %s)");
        m
    }

    fn str_literal(&self, s: &str) -> String {
        // BigQuery uses double-quoted string literals (matching Python's json.dumps).
        backslash_escaped_literal(s, false)
    }

    fn subscript(&self, record: &str, subscript: &str, _record_is_table: bool) -> String {
        format!("{}.{}", record, self.record_field(subscript))
    }

    fn library_program(&self) -> &'static str {
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

ArgMin(a) = SynalogPicked(a.arg, SqlExpr("ARRAY_AGG({item} order by {score}, {key} limit 1)[OFFSET(0)]",
                    {item: SynalogItem(a.arg), score: SynalogAscending(a.value), key: SynalogAscending(a.arg)}));

ArgMax(a) = SynalogPicked(a.arg, SqlExpr(
  "ARRAY_AGG({item} order by {score}, {key} limit 1)[OFFSET(0)]",
  {item: SynalogItem(a.arg), score: SynalogDescending(a.value), key: SynalogDescending(a.arg)}));

ArgMaxK(a, l) = SynalogHeld(a.arg, SqlExpr(
  "ARRAY_AGG({item} order by {score}, {key} limit {lim})",
  {item: SynalogItem(a.arg), score: SynalogDescending(a.value), key: SynalogDescending(a.arg), lim: l}));

ArgMinK(a, l) = SynalogHeld(a.arg, SqlExpr(
  "ARRAY_AGG({item} order by {score}, {key} limit {lim})",
  {item: SynalogItem(a.arg), score: SynalogAscending(a.value), key: SynalogAscending(a.arg), lim: l}));

Array(a) = SynalogHeld(a.value, SqlExpr(
  "ARRAY_AGG({item} order by {score})",
  {item: SynalogItem(a.value), score: SynalogAscending(a.arg)}));
"#
    }

    fn function_definitions(&self) -> &'static [(&'static str, &'static str)] {
        // Over code points (`Array.from`), as the other engines count
        // characters; the algorithms of docs/language/functions.md. A text is
        // a string literal: the body has no double quote and no backslash.
        &[
            ("synalog_levenshtein", concat!(
                "CREATE TEMP FUNCTION IF NOT EXISTS synalog_levenshtein(a STRING, b STRING) RETURNS INT64 LANGUAGE js AS \"",
                "if (a === null || b === null) return null; ",
                "const x = Array.from(a), y = Array.from(b); ",
                "let p = []; for (let j = 0; j <= y.length; j++) p.push(j); ",
                "for (let i = 1; i <= x.length; i++) { ",
                "const c = [i]; ",
                "for (let j = 1; j <= y.length; j++) c.push(Math.min(p[j] + 1, c[j - 1] + 1, p[j - 1] + (x[i - 1] === y[j - 1] ? 0 : 1))); ",
                "p = c; } ",
                "return p[y.length];",
                "\";",
            )),
            ("synalog_jaro_winkler", concat!(
                "CREATE TEMP FUNCTION IF NOT EXISTS synalog_jaro_winkler(a STRING, b STRING) RETURNS FLOAT64 LANGUAGE js AS \"",
                "if (a === null || b === null) return null; ",
                "const x = Array.from(a), y = Array.from(b), n = x.length, m = y.length; ",
                "if (n === 0 && m === 0) return 1; ",
                "if (n === 0 || m === 0) return 0; ",
                "const w = Math.max(Math.floor(Math.max(n, m) / 2) - 1, 0), taken = new Array(m).fill(false), ma = []; ",
                "for (let i = 0; i < n; i++) { ",
                "for (let j = Math.max(0, i - w); j < Math.min(m, i + w + 1); j++) { ",
                "if (!taken[j] && y[j] === x[i]) { taken[j] = true; ma.push(x[i]); break; } } } ",
                "const c = ma.length; ",
                "if (c === 0) return 0; ",
                "let k = 0, o = 0; ",
                "for (let j = 0; j < m; j++) if (taken[j]) { if (y[j] !== ma[k]) o++; k++; } ",
                "const jaro = (c / n + c / m + (c - Math.floor(o / 2)) / c) / 3; ",
                "if (jaro <= 0.7) return jaro; ",
                "let p = 0; ",
                "while (p < Math.min(4, n, m) && x[p] === y[p]) p++; ",
                "return jaro + p * (1 - jaro) / 10;",
                "\";",
            )),
            // UNNEST takes no aggregate.
            ("synalog_mode", concat!(
                "CREATE TEMP FUNCTION IF NOT EXISTS synalog_mode(l ANY TYPE) AS ((",
                "SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY COUNT(*) DESC, x = x DESC, x LIMIT 1));",
            )),
            // ARRAY_AGG(DISTINCT x) is ordered by x only, a null first.
            ("synalog_set", concat!(
                "CREATE TEMP FUNCTION IF NOT EXISTS synalog_set(l ANY TYPE) AS (IF(l IS NULL, NULL, ARRAY(",
                "SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY x = x DESC, x)));",
            )),
            // The JSON text of a value as a text in its order: a list after
            // its beginnings, a null last, a number by its digits (its sign,
            // its power of ten, then each digit, those of a negative one
            // reversed), and -0.0 as 0.0. `kind` has what the value has where
            // it has numbers ('n').
            ("synalog_order", concat!(
                "CREATE TEMP FUNCTION IF NOT EXISTS synalog_order(json STRING, kind STRING) RETURNS STRING LANGUAGE js AS \"",
                "if (json === null) return null; ",
                "const number = (v) => { ",
                "let t = String(v); ",
                "const special = {'-Infinity': '0', 'Infinity': '4', 'NaN': '5'}[t]; ",
                "if (special) return special; ",
                "const negative = t[0] === '-'; ",
                "if (negative) t = t.slice(1); ",
                "const parts = t.toLowerCase().split('e'), digits = parts[0].split('.'); ",
                "let d = digits.join(''), power = Number(parts[1] || 0) + digits[0].length; ",
                "while (d[0] === '0') { d = d.slice(1); power--; } ",
                "while (d[d.length - 1] === '0') d = d.slice(0, -1); ",
                "if (d === '') return '2'; ",
                "const key = String(power + 5000) + d; ",
                "return negative ? '1' + Array.from(key).map(c => String(9 - Number(c))).join('') + '~' : '3' + key + ' '; }; ",
                "const order = (v, k) => { ",
                "if (v === null || v === undefined) return '~'; ",
                "if (Array.isArray(k)) return v.map(e => '1' + order(e, k[0])).join('') + '0'; ",
                "if (k === 'n') return number(v); ",
                "if (k === 't') return Array.from(typeof v === 'object' ? JSON.stringify(v) : String(v)).map(c => '1' + c).join('') + '0'; ",
                "return Object.keys(k).map(f => order(v[f], k[f])).join(''); }; ",
                "return order(JSON.parse(json), JSON.parse(kind));",
                "\";",
            )),
            // Sort and Unique of lists or records: UNNEST takes no aggregate.
            ("synalog_ordered", concat!(
                "CREATE TEMP FUNCTION IF NOT EXISTS synalog_ordered(l ANY TYPE, kind STRING, once BOOL) AS (IF(l IS NULL, NULL, ARRAY(",
                "SELECT v FROM (SELECT ANY_VALUE(x) AS v, synalog_order(TO_JSON_STRING([x]), kind) AS k ",
                "FROM UNNEST(l) AS x WITH OFFSET AS i GROUP BY k, IF(once, 0, i)) ORDER BY k)));",
            )),
        ]
    }

    fn unnest_phrase(&self) -> &'static str { "UNNEST({0}) as {1}" }
    fn array_phrase(&self) -> &'static str { "ARRAY[%s]" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Name }

    fn predicate_literal(&self, name: &str) -> String {
        format!("STRUCT(\"{}\" AS predicate_name)", name)
    }

    fn record_literal(&self, fields: &[Field]) -> String {
        // A null or an empty list written there has no type of its own.
        let value = |(_, v, ty, numbers): &Field| match *v == "null" || *v == self.empty_array_literal() {
            true if fully_known(ty) => self.written_as_row_field(ty, *numbers).replace("{0}", v),
            _ => v.to_string(),
        };
        let pairs: Vec<String> = fields.iter().map(|f| format!("{} AS {}", value(f), self.record_field(f.0))).collect();
        format!("STRUCT({})", pairs.join(", "))
    }

    fn decorate_combine_rule(&self) -> bool { false }
    fn ties_outer_aggregates(&self) -> bool { true }
}

/// `sql`, of type `ty`, as a text equal for equal values: a number in it may be
/// -0.0.
fn bigquery_key(dialect: &BigQueryDialect, ty: &Type, sql: &str) -> String {
    if is_nested(ty) && !holds_number(ty) { format!("TO_JSON_STRING({sql})") } else { dialect.comparable(ty, sql) }
}

/// `list`, of `inner`s that hold `nulls`, as `Dialect::held` writes its
/// elements. In a query, a list in it is in a record of its own, `synalog_l`.
fn held_elements(dialect: &BigQueryDialect, inner: &Type, nulls: &Nulls, list: &str, reading: bool) -> Option<String> {
    let element = format!("synalog_e{}", list.matches("synalog_e").count());
    let of_lists = matches!(inner, Type::List(_));
    let apart = if of_lists { nulls.null_list } else { nulls.itself };
    let own = if of_lists { format!("{element}.synalog_l") } else { element.clone() };
    let value = if apart && reading { format!("{element}.synalog_v") } else { own };
    let changed = dialect.held(inner, nulls, &value, reading);
    if changed.is_none() && !apart {
        return None;
    }
    let value = changed.unwrap_or(value);
    let written = match (apart && !reading, of_lists) {
        (true, _) => format!("AS STRUCT {value} AS synalog_v"),
        (false, true) => format!("AS STRUCT {value} AS synalog_l"),
        (false, false) => value,
    };
    Some(format!("ARRAY(SELECT {written} FROM UNNEST({list}) AS {element} WITH OFFSET AS synalog_o ORDER BY synalog_o)"))
}

/// What a value has where, for `synalog_order`: 'n' a number, 't' a text or a
/// boolean, or a record of fields not all known. `item`: as `as_element`
/// writes it.
fn bigquery_kind(ty: &Type, item: bool) -> String {
    match ty {
        Type::List(_) if item => format!("{{\"synalog_l\":{}}}", bigquery_kind(ty, false)),
        Type::List(inner) => format!("[{}]", bigquery_kind(inner, true)),
        Type::Record { is_opened: false, .. } => {
            let fields: Vec<String> = fields_in_order(ty).iter()
                .map(|(f, t)| format!("{}:{}", crate::parser::Json::from(f.as_str()).to_string_fmt(false), bigquery_kind(t, false)))
                .collect();
            format!("{{{}}}", fields.join(","))
        }
        Type::Number => "\"n\"".to_string(),
        _ => "\"t\"".to_string(),
    }
}

/// `sql`, of type `ty`, as a value that holds `numbers`: BigQuery casts no list
/// to a list of other elements.
fn bigquery_cast(dialect: &BigQueryDialect, ty: &Type, numbers: Option<&Numbers>, sql: &str) -> String {
    let own = dialect.row_field_type(ty, numbers);
    match ty {
        Type::List(inner) => {
            let element = format!("synalog_e{}", sql.matches("synalog_e").count());
            let held = |t: Option<&'static str>, sql: &str| t.unwrap_or("{0}").replace("{0}", sql);
            let cast = bigquery_cast(dialect, inner, numbers, &held(dialect.unnested(inner), &element));
            format!(
                "IF({sql} IS NULL, NULL, ARRAY(SELECT {} FROM UNNEST({sql}) AS {element} WITH OFFSET AS synalog_o ORDER BY synalog_o))",
                held(dialect.as_element(inner), &cast)
            )
        }
        Type::Record { .. } if holds_list(ty) => {
            let values: Vec<String> = fields_in_order(ty).iter()
                .map(|(f, t)| bigquery_cast(dialect, t, numbers.and_then(|n| n.field(f)), &dialect.subscript(sql, f, false)))
                .collect();
            format!("IF({sql} IS NULL, NULL, {own}({}))", values.join(", "))
        }
        _ => format!("CAST({sql} AS {own})"),
    }
}

// ---------------------------------------------------------------------------
// SqLite
// ---------------------------------------------------------------------------

pub struct SqLiteDialect;

/// A float literal SQLite reads as exactly the double it is. SQLite before
/// 3.43, without an extended `long double` (macOS on ARM), reads a literal by
/// rounding its digits to a double and scaling by a power of ten: exact while
/// the digits fit in 53 bits and the power is at most 22, rounded twice
/// otherwise (`4503599627370495.5` read `4503599627370495`). Such a literal is
/// written as its double's exact form: an integer of at most 53 bits scaled by
/// powers of two, which are exact.
pub(crate) fn sqlite_float_literal(text: &str) -> String {
    let (negative, body) = match text.strip_prefix('-') {
        Some(rest) => (true, rest),
        None => (false, text),
    };
    let (mantissa, exponent) = match body.find(['e', 'E']) {
        Some(i) => (&body[..i], body[i + 1..].parse::<i64>().unwrap_or(0)),
        None => (body, 0),
    };
    let digits: String = mantissa.chars().filter(|c| c.is_ascii_digit()).collect();
    let digits = digits.trim_start_matches('0');
    let fraction = mantissa.split('.').nth(1).map_or(0, |f| f.len() as i64);
    let power = exponent - fraction;
    let fits = digits.len() <= 15 || digits.parse::<u64>().is_ok_and(|d| d < (1u64 << 53));
    let value: f64 = match text.parse() {
        Ok(v) => v,
        Err(_) => return text.to_string(),
    };
    if (fits && power.abs() <= 22) || value == 0.0 || !value.is_finite() {
        return text.to_string();
    }
    let bits = value.abs().to_bits();
    let biased = ((bits >> 52) & 0x7ff) as i64;
    let fraction_bits = bits & ((1u64 << 52) - 1);
    let (mut m, mut q) = if biased == 0 { (fraction_bits, -1074) } else { (fraction_bits | (1u64 << 52), biased - 1075) };
    while m % 2 == 0 {
        m /= 2;
        q += 1;
    }
    let mut out = format!("CAST({} AS REAL)", m);
    while q != 0 {
        let step = q.abs().min(62);
        let op = if q > 0 { "*" } else { "/" };
        out = format!("({} {} {})", out, op, 1u64 << step);
        q -= step * q.signum();
    }
    if negative { format!("(-{})", out) } else { out }
}

/// Of decimals and floats, which SQLite stores as integers when they are whole:
/// 3 and 3.0 are one number, and would give two results past 53 bits.
fn in_reals(operator: &str) -> Option<&'static str> {
    match operator {
        "+" => Some("CAST({0} AS REAL) + ({1})"),
        "-" => Some("CAST({0} AS REAL) - ({1})"),
        "*" => Some("CAST({0} AS REAL) * ({1})"),
        _ => None,
    }
}

impl Dialect for SqLiteDialect {
    fn reserves(&self, name: &str) -> bool {
        SQLITE_RESERVED.iter().any(|w| w.eq_ignore_ascii_case(name))
    }
    fn try_cast(&self, _to: CastType, sql_type: &str) -> String {
        format!("SYNALOG_TRY_CAST({{0}}, {})", self.str_literal(sql_type))
    }
    fn number_of_text(&self, float: bool) -> String {
        if float { "SYNALOG_FLOAT64({0})" } else { "SYNALOG_INT64({0})" }.to_string()
    }
    fn types_values(&self) -> bool { true }
    fn as_element(&self, ty: &Type) -> Option<&'static str> {
        is_nested(ty).then_some("JSON({0})")
    }
    fn comparable(&self, ty: &Type, sql: &str) -> String {
        if is_nested(ty) { format!("{sql} COLLATE SYNALOG_JSON") } else { sql.to_string() }
    }
    // A blob is JSON to the aggregates of `runners.py`, text is text.
    fn library_helper(&self, _function: &str, ty: &Type) -> Option<String> {
        is_nested(ty).then(|| "CAST({0} AS BLOB)".to_string())
    }
    fn of_nested(&self, function: &str, _ty: &Type, _number: Option<Number>) -> Option<String> {
        Some(match function {
            "List" => "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE JSON_GROUP_ARRAY(JSON({0})) END)",
            "Set" => "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE SYNALOG_SORTED(JSON_GROUP_ARRAY(JSON({0})), 1) END)",
            "Max" => "MAX({0} COLLATE SYNALOG_JSON)",
            "Min" => "MIN({0} COLLATE SYNALOG_JSON)",
            "Sort" => "SYNALOG_SORTED({0}, 0)",
            "Unique" => "SYNALOG_SORTED({0}, 1)",
            "Count" => "COUNT(DISTINCT {0} COLLATE SYNALOG_JSON)",
            "in" => "(CASE WHEN {0} IS NOT NULL AND {1} IS NOT NULL THEN EXISTS (SELECT 1 FROM JSON_EACH({1}) AS synalog_e WHERE synalog_e.value COLLATE SYNALOG_JSON = {0}) END)",
            _ => return None,
        }.to_string())
    }
    fn bind_value(&self) -> &'static str { "(SELECT {body} FROM (SELECT {0} AS synalog_v))" }
    // Past 64 bits SQLite goes on with floats: whole numbers gave a real.
    // ABS of the least integer is an error, `integer overflow`.
    fn remainder_of_fractions(&self) -> Option<&'static str> {
        // `%` takes the whole part of each side.
        Some(
            "(CASE WHEN TYPEOF({0}) = 'integer' AND TYPEOF({1}) = 'integer' THEN ({0}) % ({1}) \
             ELSE ({0}) - ({1}) * CAST(({0}) / NULLIF({1}, 0) AS INTEGER) END)",
        )
    }
    // It holds decimals in floats, whose remainder is another: that of 0.3 by
    // 0.1 is nearly 0.1.
    fn of_floats(&self, function: &str) -> Option<&'static str> { in_reals(function) }
    fn of_decimals(&self, function: &str) -> Option<&'static str> {
        match function {
            "%" => Some("SYNALOG_REMAINDER({0}, {1})"),
            "Agg+" | "Sum" => Some("SUM(CAST({0} AS REAL))"),
            _ => in_reals(function),
        }
    }
    fn checks_overflow(&self) -> bool { true }
    fn checked_arithmetic(&self, exact: &str, steps: &[Step]) -> String {
        let past: Vec<String> = steps.iter().map(|step| {
            let whole = step.operands.iter()
                .filter(|o| o.parse::<i64>().is_err())
                .map(|o| format!("TYPEOF({o}) = 'integer'"));
            // The whole calculation is a real already.
            let real = (step.exact != exact).then(|| format!("TYPEOF({}) = 'real'", step.exact));
            real.into_iter().chain(whole).collect::<Vec<_>>().join(" AND ")
        }).collect();
        let past = match past.as_slice() {
            // Of numbers written out alone.
            [none] if none.is_empty() => String::new(),
            [one] => format!(" AND {one}"),
            _ => format!(" AND (({}))", past.join(") OR (")),
        };
        format!("(CASE WHEN TYPEOF({exact}) = 'real'{past} THEN {OVERFLOW_SQLITE} ELSE {exact} END)")
    }
    fn bind_values(&self, named: &[(&str, &str)], body: &str) -> String {
        let named: Vec<String> = named.iter().map(|(name, value)| format!("{value} AS {name}")).collect();
        format!("(SELECT {body} FROM (SELECT {}))", named.join(", "))
    }
    fn double_type(&self) -> &'static str { "REAL" }
    fn number_to_string(&self) -> Option<&'static str> {
        // SQLite has no exact decimals to round the number's text in: the
        // session's SYNALOG_NUMBER_TEXT follows the rule (synalog.runners).
        Some("SYNALOG_NUMBER_TEXT({0})")
    }
    fn int64_of_literal(&self) -> Option<&'static str> {
        Some("CAST({0} AS INTEGER)")
    }
    fn boolean_to_string(&self) -> Option<&'static str> {
        Some("(CASE {0} WHEN 1 THEN 'true' WHEN 0 THEN 'false' END)")
    }
    fn float_literal(&self, text: &str) -> String {
        sqlite_float_literal(text)
    }
    fn nulls_first_by_default(&self, descending: bool) -> bool { !descending }
    fn name(&self) -> &'static str { "sqlite" }
    // A list or a record is JSON text here: the collation compares what it holds.
    fn equal_values(&self, ty: &Type) -> &'static str {
        if is_nested(ty) { "{0} COLLATE SYNALOG_JSON IS {1}" } else { "{0} IS {1}" }
    }
    fn distinct_values(&self, ty: &Type) -> &'static str {
        if is_nested(ty) { "{0} COLLATE SYNALOG_JSON IS NOT {1}" } else { "{0} IS NOT {1}" }
    }
    fn equal_nested(&self, ty: &Type) -> Option<String> {
        Some(format!("{} = {{1}}", self.comparable(ty, "{0}")))
    }
    fn group_key(&self, ty: &Type, sql: &str) -> String { self.comparable(ty, sql) }
    fn today_relation_sql(&self) -> String {
        "(SELECT date('now') AS date)".to_string()
    }
    fn now_relation_sql(&self) -> String {
        "(SELECT datetime('now') AS timestamp)".to_string()
    }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // A value ArgMin and ArgMax order or keep.
        m.insert("SynalogItem", "{0}");
        // A null list stays null: json_each has no row of one.
        m.insert("Unique", "(SELECT CASE WHEN synalog_l IS NOT NULL THEN (SELECT json_group_array(value) FROM (SELECT DISTINCT value FROM json_each(synalog_l) ORDER BY value IS NULL, value)) END FROM (SELECT {0} AS synalog_l))");
        // The median, exact, between the two middle values for an even count.
        // Needs SQLite 3.44 (ORDER BY in an aggregate): before it, no single
        // expression orders a group's values, and an aggregate in a subquery is refused.
        m.insert("Median", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE (json_extract(json_group_array({0} ORDER BY {0}) FILTER (WHERE {0} IS NOT NULL), '$[' || ((COUNT({0}) - 1) / 2) || ']') + json_extract(json_group_array({0} ORDER BY {0}) FILTER (WHERE {0} IS NOT NULL), '$[' || (COUNT({0}) / 2) || ']')) / 2.0 END)");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE CAST(json_extract(json_group_array({0} ORDER BY {0}) FILTER (WHERE {0} IS NOT NULL), '$[' || CAST(FLOOR((COUNT({0}) - 1) * {1}) AS INTEGER) || ']') AS REAL) + ((COUNT({0}) - 1) * {1} - FLOOR((COUNT({0}) - 1) * {1})) * (CAST(json_extract(json_group_array({0} ORDER BY {0}) FILTER (WHERE {0} IS NOT NULL), '$[' || CAST(CEIL((COUNT({0}) - 1) * {1}) AS INTEGER) || ']') AS REAL) - CAST(json_extract(json_group_array({0} ORDER BY {0}) FILTER (WHERE {0} IS NOT NULL), '$[' || CAST(FLOOR((COUNT({0}) - 1) * {1}) AS INTEGER) || ']') AS REAL)) END)");
        // The most frequent value, the least of those as frequent.
        m.insert("Mode", "(SELECT synalog_m.value FROM json_each(json_group_array({0})) AS synalog_m WHERE synalog_m.value IS NOT NULL GROUP BY synalog_m.value ORDER BY COUNT(*) DESC, synalog_m.value LIMIT 1)");
        // SQLite has no variance: from the sums of the values and of their
        // squares, never below 0 (a rounding), null below two values for a
        // sample's, as the other engines.
        m.insert("VarPop", "MAX(AVG(CAST({0} AS REAL) * {0}) - AVG({0}) * AVG({0}), 0)");
        m.insert("VarSamp", "(MAX(SUM(CAST({0} AS REAL) * {0}) - SUM(CAST({0} AS REAL)) * SUM({0}) / COUNT({0}), 0) / NULLIF(COUNT({0}) - 1, 0))");
        m.insert("StddevPop", "SQRT(MAX(AVG(CAST({0} AS REAL) * {0}) - AVG({0}) * AVG({0}), 0))");
        m.insert("StddevSamp", "SQRT((MAX(SUM(CAST({0} AS REAL) * {0}) - SUM(CAST({0} AS REAL)) * SUM({0}) / COUNT({0}), 0) / NULLIF(COUNT({0}) - 1, 0)))");
        m.insert("Strpos", "INSTR({0}, {1})");
        m.insert("Lpad", "(CASE WHEN LENGTH({0}) >= {1} THEN SUBSTR({0}, 1, {1}) ELSE SUBSTR(REPLACE(HEX(ZEROBLOB({1})), '00', {2}), 1, {1} - LENGTH({0})) || {0} END)");
        m.insert("Rpad", "(CASE WHEN LENGTH({0}) >= {1} THEN SUBSTR({0}, 1, {1}) ELSE {0} || SUBSTR(REPLACE(HEX(ZEROBLOB({1})), '00', {2}), 1, {1} - LENGTH({0})) END)");
        m.insert("Repeat", "(CASE WHEN {0} IS NULL OR {1} IS NULL THEN NULL ELSE REPLACE(HEX(ZEROBLOB({1})), '00', {0}) END)");
        // SQLite has no REVERSE: the characters taken from the last.
        m.insert("Reverse", "(WITH RECURSIVE synalog_r(i, t) AS (SELECT LENGTH({0}), '' UNION ALL SELECT i - 1, t || SUBSTR({0}, i, 1) FROM synalog_r WHERE i > 0) SELECT t FROM synalog_r WHERE i = 0)");
        // REGEXP of a null is false here; a null is null on every engine.
        m.insert("RegexpContains", "(CASE WHEN {0} IS NULL OR {1} IS NULL THEN NULL ELSE {0} REGEXP {1} END)");
        m.insert("Div", "CAST((CASE WHEN (({0}) < 0) <> (({1}) < 0) THEN CEIL(CAST({0} AS REAL) / NULLIF({1}, 0)) ELSE FLOOR(CAST({0} AS REAL) / NULLIF({1}, 0)) END) AS INTEGER)");
        // SQLite's CAST truncates a fraction; the other engines round it (half
        // away from zero). Only a float is rounded: an integer goes through
        // as it is, without passing through a double.
        m.insert(
            "ToInt64",
            // The value is named once: written three times, nested calls
            // grow exponentially (SQLite's parser overflows).
            "(SELECT CASE WHEN typeof(v) = 'real' THEN CAST(ROUND(v) AS INTEGER) ELSE CAST(v AS INTEGER) END FROM (SELECT {0} AS v))",
        );
        // SQLite gives the text back when the part is empty, whatever replaces it.
        m.insert("Replace", "(CASE WHEN {2} IS NOT NULL THEN REPLACE({0}, {1}, {2}) END)");
        m.insert("Set", "DistinctListAgg({0})");
        m.insert("Element", "(CASE WHEN {1} < 0 THEN NULL ELSE JSON_EXTRACT({0}, '$[' || {1} || ']') END)");
        m.insert("Range", "(select json_group_array(n) from (with recursive t as(select 0 as n union all select n + 1 as n from t where n + 1 < {0}) select n from t) where n < {0})");
        m.insert("ValueOfUnnested", "{0}.value");
        // A list of no rows is null, as ARRAY_AGG's is on the other engines.
        m.insert("List", "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE JSON_GROUP_ARRAY({0}) END)");
        m.insert("Size", "JSON_ARRAY_LENGTH({0})");
        // In SQL, as on the other engines: the elements in order, nulls
        // skipped, empty text for an empty list.
        m.insert("Join", "(CASE WHEN {0} IS NULL OR {1} IS NULL THEN NULL ELSE COALESCE((SELECT GROUP_CONCAT(value, {1}) FROM (SELECT value FROM JSON_EACH({0}) WHERE value IS NOT NULL ORDER BY key)), '') END)");
        m.insert("Count", "COUNT(DISTINCT {0})");
        m.insert("StringAgg", "GROUP_CONCAT(%s)");
        m.insert("Sort", "(SELECT CASE WHEN synalog_l IS NOT NULL THEN (SELECT json_group_array(value) FROM (SELECT value FROM json_each(synalog_l) ORDER BY value IS NULL, value)) END FROM (SELECT {0} AS synalog_l))");
        m.insert("MagicalEntangle", "MagicalEntangle({0}, {1})");
        m.insert("Format", "Printf(%s)");
        m.insert("Least", "MIN(%s)");
        m.insert("Greatest", "MAX(%s)");
        m.insert("ToString", "CAST(%s AS TEXT)");
        m.insert("DateAddDay", "DATE({0}, {1} || ' days')");
        m.insert("DateDiffDay", "CAST(JULIANDAY({0}) - JULIANDAY({1}) AS INTEGER)");
        // Levenshtein and JaroWinkler over characters (docs/language/functions.md),
        // which SQLite lacks: a recursion over the cells of the two texts' grid.
        m.insert("Levenshtein", concat!(
            "(SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 THEN synalog_m ",
            "WHEN synalog_m = 0 THEN synalog_n ELSE (WITH RECURSIVE synalog_l(i, j, r, d) AS (SELECT 1, 1, '[' || ",
            "REPLACE(HEX(ZEROBLOB(synalog_m)), '00', '0,') || '0]', 0 UNION ALL SELECT CASE WHEN j = synalog_m ",
            "THEN i + 1 ELSE i END, j % synalog_m + 1, JSON_SET(r, '$[' || j || ']', MIN(CASE WHEN i = 1 THEN j ",
            "ELSE JSON_EXTRACT(r, '$[' || j || ']') END + 1, CASE WHEN j = 1 THEN i ELSE JSON_EXTRACT(r, '$[' || ",
            "(j - 1) || ']') END + 1, CASE WHEN j = 1 THEN i - 1 ELSE d END + (SUBSTR(synalog_a, i, 1) <> ",
            "SUBSTR(synalog_b, j, 1)))), CASE WHEN i = 1 THEN j ELSE JSON_EXTRACT(r, '$[' || j || ']') END FROM ",
            "synalog_l WHERE i <= synalog_n) SELECT JSON_EXTRACT(r, '$[' || synalog_m || ']') FROM synalog_l ",
            "WHERE i > synalog_n) END FROM (SELECT synalog_a, synalog_b, LENGTH(synalog_a) AS synalog_n, ",
            "LENGTH(synalog_b) AS synalog_m FROM (SELECT {0} AS synalog_a, {1} AS synalog_b)))",
        ));
        m.insert("JaroWinkler", concat!(
            "(SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 AND synalog_m ",
            "= 0 THEN 1.0 WHEN synalog_n = 0 OR synalog_m = 0 THEN 0.0 ELSE (WITH RECURSIVE synalog_w(i, j, s, h, ",
            "x) AS (SELECT 1, 1, REPLACE(HEX(ZEROBLOB(synalog_m)), '00', '0'), 0, 0 UNION ALL SELECT CASE WHEN j ",
            "= synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, CASE WHEN i <= synalog_n AND h = 0 AND ABS(i - ",
            "j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN ",
            "SUBSTR(s, 1, j - 1) || '1' || SUBSTR(s, j + 1) || SUBSTR(synalog_a, i, 1) ELSE s END, CASE WHEN j = ",
            "synalog_m THEN 0 WHEN i <= synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' ",
            "AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN 1 ELSE h END, x + (i > synalog_n AND ",
            "SUBSTR(s, j, 1) = '1' AND SUBSTR(synalog_b, j, 1) <> SUBSTR(s, synalog_m + j - ",
            "LENGTH(REPLACE(SUBSTR(s, 1, j), '1', '')), 1)) FROM synalog_w WHERE i <= synalog_n + 1) SELECT CASE ",
            "WHEN synalog_c = 0 THEN 0.0 WHEN synalog_j > 0.7 THEN synalog_j + synalog_p * (1 - synalog_j) / 10 ",
            "ELSE synalog_j END FROM (SELECT synalog_c, (CAST(synalog_c AS REAL) / synalog_n + CAST(synalog_c AS ",
            "REAL) / synalog_m + CAST(synalog_c - x / 2 AS REAL) / synalog_c) / 3 AS synalog_j FROM (SELECT ",
            "LENGTH(s) - synalog_m AS synalog_c, x FROM synalog_w WHERE i > synalog_n + 1))) END FROM (SELECT ",
            "synalog_a, synalog_b, synalog_n, synalog_m, MAX(MAX(synalog_n, synalog_m) / 2 - 1, 0) AS synalog_r, ",
            "(SUBSTR(synalog_a, 1, 1) = SUBSTR(synalog_b, 1, 1) AND MIN(synalog_n, synalog_m) >= 1) + ",
            "(SUBSTR(synalog_a, 1, 2) = SUBSTR(synalog_b, 1, 2) AND MIN(synalog_n, synalog_m) >= 2) + ",
            "(SUBSTR(synalog_a, 1, 3) = SUBSTR(synalog_b, 1, 3) AND MIN(synalog_n, synalog_m) >= 3) + ",
            "(SUBSTR(synalog_a, 1, 4) = SUBSTR(synalog_b, 1, 4) AND MIN(synalog_n, synalog_m) >= 4) AS synalog_p ",
            "FROM (SELECT synalog_a, synalog_b, LENGTH(synalog_a) AS synalog_n, LENGTH(synalog_b) AS synalog_m ",
            "FROM (SELECT {0} AS synalog_a, {1} AS synalog_b))))",
        ));
        // SomeValue: match Python's ARRAY_AGG approach for SQLite
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // `/` divides exactly, as BigQuery, DuckDB and Spark do: this engine
        // divides integers to an integer (7 / 2 = 3).
        m.insert("/", "CAST(%s AS REAL) / NULLIF(%s, 0)");
        m.insert("++", "(%s) || (%s)");
        // `%` truncates both sides to integers here (7.5 % 2 is 1): the
        // remainder of the quotient truncated toward zero, which keeps an
        // integer an integer.
        // Null by zero. Of fractions: `remainder_of_fractions`.
        m.insert("%", "({0}) % ({1})");
        // A null in the list is no element (`!(1 in [2, null])` holds), a null
        // sought gives null: as on DuckDB.
        m.insert("in", "IIF({0} IS NULL OR {1} IS NULL, null, IN_LIST({0}, {1}))");
        m
    }

    fn record_field(&self, name: &str) -> String {
        // A record is a JSON object: its field names are keys, never quoted.
        name.to_string()
    }

    fn subscript(&self, record: &str, subscript: &str, record_is_table: bool) -> String {
        if record_is_table {
            format!("{}.{}", record, subscript)
        } else {
            format!("JSON_EXTRACT({}, \"$.{}\")", record, subscript)
        }
    }

    fn library_program(&self) -> &'static str {
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

Arrow(left, right) = arrow :-
  left == arrow.arg,
  right == arrow.value;

ArgMin(arr) = Element(
    SqlExpr("ArgMin({a}, {v}, 1)", {a: SynalogItem(a), v: SynalogItem(v)}), 0) :- Arrow(a, v) == arr;

ArgMax(arr) = Element(
    SqlExpr("ArgMax({a}, {v}, 1)", {a: SynalogItem(a), v: SynalogItem(v)}), 0) :- Arrow(a, v) == arr;

ArgMinK(arr, k) =
    SqlExpr("ArgMin({a}, {v}, {k})", {a: SynalogItem(a), v: SynalogItem(v), k:}) :-
  Arrow(a, v) == arr;

ArgMaxK(arr, k) =
    SqlExpr("ArgMax({a}, {v}, {k})", {a: SynalogItem(a), v: SynalogItem(v), k:}) :- Arrow(a, v) == arr;

Array(arr) =
    SqlExpr("ArgMin({v}, {a}, null)", {a: SynalogItem(a), v: SynalogItem(v)}) :- Arrow(a, v) == arr;

Fingerprint(s) = SqlExpr("Fingerprint({s})", {s:});

AssembleRecord(field_values) = SqlExpr("AssembleRecord({field_values})", {field_values:});

DisassembleRecord(record) = SqlExpr("DisassembleRecord({record})", {record:});

Char(code) = SqlExpr("CHAR({code})", {code:});
"#
    }

    fn unnest_phrase(&self) -> &'static str { "JSON_EACH({0}) as {1}" }
    fn array_phrase(&self) -> &'static str { "JSON_ARRAY(%s)" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Expr }

    fn record_literal(&self, fields: &[Field]) -> String {
        let pairs: Vec<String> = fields.iter()
            // A list or a record is JSON, which a column holds as text.
            .map(|(k, v, t, _)| match is_nested(t) {
                true => format!("{}, JSON({v})", self.str_literal(k)),
                false => format!("{}, {v}", self.str_literal(k)),
            }).collect();
        format!("JSON_OBJECT({})", pairs.join(", "))
    }

    fn regex_match_condition(&self, column_expr: &str, pattern: &str) -> String {
        // The pattern is a string literal like any other: the dialect's own
        // escapes (a backslash ends a literal on Spark and BigQuery otherwise).
        format!("{} REGEXP {}", column_expr, self.str_literal(pattern))
    }
}

// ---------------------------------------------------------------------------
// PostgreSQL
// ---------------------------------------------------------------------------

pub struct PostgreSqlDialect;

impl Dialect for PostgreSqlDialect {
    fn types_empty_lists(&self) -> bool { true }
    fn as_row_field(&self, ty: &Type, _numbers: Option<&Numbers>) -> String {
        let Type::List(element) = ty else { return "{0}".to_string() };
        self.typed_array("{0}", element).unwrap_or_else(|| match **element {
            Type::Record { .. } => "{0}".to_string(),
            _ => "CAST({0} AS text[])".to_string(),
        })
    }
    fn whole_division(&self) -> &'static str { "CAST(DIV(CAST({0} AS numeric), NULLIF({1}, 0)) AS BIGINT)" }
    fn try_cast(&self, to: CastType, sql_type: &str) -> String {
        // OFFSET 0 keeps the planner from computing the cast of a constant
        // before its test.
        let read = |test: String, value: String| format!(
            "(SELECT CASE WHEN {test} THEN {value} END FROM (SELECT CAST({{0}} AS text) AS synalog_v OFFSET 0) AS synalog_q)"
        );
        let number = format!("synalog_v ~ '{NUMBER_PATTERN}'");
        let numeric = "CAST(synalog_v AS numeric)";
        match to {
            CastType::Int(least, most) => read(
                number, format!("CASE WHEN ROUND({numeric}) BETWEEN {least} AND {most} THEN CAST(ROUND({numeric}) AS {sql_type}) END"),
            ),
            CastType::Decimal(digits, scale) => read(
                number,
                format!("CASE WHEN ABS(ROUND({numeric}, {scale})) < 1e{} THEN CAST({numeric} AS {sql_type}) END", digits.saturating_sub(scale)),
            ),
            CastType::Float => read(
                format!("{number} OR LOWER(TRIM(synalog_v)) IN ('nan', 'infinity', '-infinity')"), format!("CAST(synalog_v AS {sql_type})"),
            ),
            CastType::Text => format!("CAST({{0}} AS {sql_type})"),
            // PostgreSQL 16 and later.
            CastType::Time | CastType::Other => read(
                format!("pg_input_is_valid(synalog_v, {})", self.str_literal(sql_type)), format!("CAST(synalog_v AS {sql_type})"),
            ),
        }
    }
    fn number_of_text(&self, float: bool) -> String {
        if float { "CAST({0} AS double precision)" } else { "CAST(ROUND(CAST({0} AS numeric)) AS BIGINT)" }.to_string()
    }
    fn as_element(&self, ty: &Type) -> Option<&'static str> {
        matches!(ty, Type::List(_)).then_some("to_jsonb({0})")
    }
    fn stored(&self, ty: &Type, sql: &str) -> String {
        match ty {
            Type::List(inner) if matches!(**inner, Type::List(_)) => {
                format!("(CASE WHEN {sql} IS NULL THEN NULL ELSE ARRAY(SELECT JSONB_ARRAY_ELEMENTS(TO_JSONB({sql}))) END)")
            }
            _ => sql.to_string(),
        }
    }
    fn of_element(&self, ty: &Type, number: Option<Number>) -> Option<String> {
        let Type::List(inner) = ty else { return None };
        let (elements, item) = match &**inner {
            Type::Number if number == Some(Number::Float) => ("jsonb_array_elements_text", "CAST(synalog_e AS double precision)".to_string()),
            Type::Number => ("jsonb_array_elements_text", "CAST(synalog_e AS numeric)".to_string()),
            Type::Bool => ("jsonb_array_elements_text", "CAST(synalog_e AS boolean)".to_string()),
            Type::List(_) => ("jsonb_array_elements", "NULLIF(synalog_e, 'null')".to_string()),
            Type::Record { .. } => (
                "jsonb_array_elements",
                format!("jsonb_populate_record(CAST(null AS {}), NULLIF(synalog_e, 'null'))", record_type_name(inner)),
            ),
            _ => ("jsonb_array_elements_text", "synalog_e".to_string()),
        };
        Some(format!(
            "(SELECT CASE WHEN synalog_j IS NULL THEN NULL ELSE ARRAY(SELECT {item} FROM {elements}(synalog_j) AS synalog_e) END \
             FROM (SELECT {{0}} AS synalog_j) AS synalog_n)"
        ))
    }
    fn of_nested(&self, function: &str, ty: &Type, number: Option<Number>) -> Option<String> {
        let item = self.as_element(ty).unwrap_or("{0}");
        if let "Max" | "Min" = function {
            // It has none of records.
            let direction = if function == "Max" { "DESC" } else { "ASC" };
            let first = format!(
                "(ARRAY_AGG({item} ORDER BY {} ASC, {} {direction}))[1]", self.is_missing(), self.comparable(ty, "{0}")
            );
            return Some(self.picked(ty, number).replace("{0}", &first));
        }
        // By the list itself: jsonb takes the shorter one for the least.
        let list = self.comparable(ty, &self.of_element(ty, number).unwrap_or("{0}".to_string()).replace("{0}", "synalog_i"));
        // UNNEST among the values gives a record as one, not as its columns.
        match function {
            "List" => Some(format!("ARRAY_AGG({item})")),
            "Set" => Some(format!(
                "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE ARRAY(SELECT synalog_i FROM \
                 (SELECT DISTINCT UNNEST(ARRAY_AGG({item})) AS synalog_i) AS synalog_d ORDER BY {list}) END)"
            )),
            "Sort" => Some(format!(
                "(SELECT CASE WHEN synalog_l IS NOT NULL THEN ARRAY(SELECT synalog_i FROM (SELECT UNNEST(synalog_l) AS synalog_i) \
                 AS synalog_d ORDER BY {list}) END FROM (SELECT {{0}} AS synalog_l) AS synalog_n)"
            )),
            "Unique" => Some(format!(
                "(SELECT CASE WHEN synalog_l IS NOT NULL THEN ARRAY(SELECT synalog_i FROM (SELECT DISTINCT UNNEST(synalog_l) AS synalog_i) \
                 AS synalog_d ORDER BY {list}) END FROM (SELECT {{0}} AS synalog_l) AS synalog_n)"
            )),
            _ => None,
        }
    }
    fn picked(&self, ty: &Type, number: Option<Number>) -> String {
        // The count: an aggregate of constants is the subquery's own.
        self.of_element(ty, number).map_or("{0}".to_string(), |list| format!("(CASE WHEN COUNT(*) = 0 THEN NULL ELSE {list} END)"))
    }
    fn library_helper(&self, function: &str, ty: &Type) -> Option<String> {
        match function {
            "SynalogItem" => self.as_element(ty).map(str::to_string),
            _ => is_nested(ty).then(|| self.comparable(ty, "{0}")),
        }
    }
    // A record of nulls `IS NULL`.
    fn is_missing(&self) -> &'static str { "({0} IS NOT DISTINCT FROM NULL)" }
    fn comparable(&self, ty: &Type, sql: &str) -> String {
        // Arrays and records compare by what they hold, but a list of lists
        // is of jsonb, which compares by length first.
        fn holds_lists(ty: &Type) -> bool {
            match ty {
                Type::List(inner) => matches!(**inner, Type::List(_)) || holds_lists(inner),
                Type::Record { fields, is_opened } => !is_opened && fields.values().any(holds_lists),
                _ => false,
            }
        }
        match ty {
            _ if !holds_lists(ty) => sql.to_string(),
            Type::List(inner) => {
                let i = format!("synalog_k{}", sql.matches("GENERATE_SUBSCRIPTS").count());
                let item = format!("({sql})[{i}]");
                let item = self.of_element(inner, None).map_or(item.clone(), |value| value.replace("{0}", &item));
                format!(
                    "(CASE WHEN {sql} IS NULL THEN NULL ELSE ARRAY(SELECT ROW({}) FROM GENERATE_SUBSCRIPTS({sql}, 1) AS {i} ORDER BY {i}) END)",
                    self.comparable(inner, &item)
                )
            }
            _ => {
                let values: Vec<String> = fields_in_order(ty).iter()
                    .map(|(f, t)| self.comparable(t, &self.subscript(sql, f, false)))
                    .collect();
                format!("ROW({})", values.join(", "))
            }
        }
    }
    fn of_floats(&self, function: &str) -> Option<&'static str> {
        (function == "Sign").then_some("(CASE WHEN {0} = 'NaN'::float8 /* NaN */ THEN {0} ELSE SIGN({0}) END)")
    }
    fn greatest_skips_nulls(&self) -> bool {
        true
    }

    fn float_literal(&self, text: &str) -> String {
        // `1.5` is a numeric here, exact (`0.1 + 0.2 == 0.3`), where a number
        // with a point is a double on the other engines.
        format!("CAST({} AS double precision)", text)
    }
    fn number_to_string(&self) -> Option<&'static str> {
        Some("(SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS TEXT) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS TEXT) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(ROUND(CAST(CAST(synalog_v AS TEXT) AS numeric), 15) AS TEXT))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS TEXT) AS numeric), 15 - LENGTH(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS TEXT) AS numeric))) AS TEXT))) AS DECIMAL(38,20)) AS TEXT))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS TEXT) AS numeric), 15 - LENGTH(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS TEXT) AS numeric))) AS TEXT))) AS DECIMAL(38,0)) AS TEXT) END) FROM (SELECT {0} AS synalog_v) AS synalog_n)")
    }
    fn str_literal(&self, s: &str) -> String {
        // A server with standard_conforming_strings off reads a backslash in
        // '...' as an escape, which could end the literal: E'...' reads it as
        // one whatever the setting, so a backslash is written doubled there.
        quoted(s, synalog_verified::quote::postgres)
    }
    fn int64_of_literal(&self) -> Option<&'static str> {
        Some("CAST({0} AS BIGINT)")
    }
    fn double_type(&self) -> &'static str {
        "double precision"
    }

    fn boolean_min_max(&self) -> Option<(&'static str, &'static str)> {
        Some(("BOOL_AND(%s)", "BOOL_OR(%s)"))
    }

    fn log10_function(&self) -> &'static str {
        "LOG"
    }
    fn nulls_first_by_default(&self, descending: bool) -> bool { descending }
    fn format_uses_concat(&self) -> bool { true }
    fn typed_null(&self, ty: &Type, _numbers: Option<&Numbers>) -> Option<String> { type_to_psql(ty).map(|t| format!("CAST(null AS {t})")) }
    fn name(&self) -> &'static str { "psql" }
    fn equal_values(&self, ty: &Type) -> &'static str {
        // PostgreSQL joins on `IS NOT DISTINCT FROM` only by a nested loop.
        // These are equalities it hashes and merges: a null stands for a
        // value of its type, which a null's flag tells apart from the value
        // itself; or, of a value of no type known here, a one-element array
        // (of a row: an array of arrays drops a null array, `{}` then).
        match ty {
            Type::Number => "COALESCE({0}, 0) = COALESCE({1}, 0) AND ({0} IS NULL) = ({1} IS NULL)",
            Type::String => "COALESCE({0}, '') = COALESCE({1}, '') AND ({0} IS NULL) = ({1} IS NULL)",
            Type::Bool => "COALESCE({0}, false) = COALESCE({1}, false) AND ({0} IS NULL) = ({1} IS NULL)",
            _ => "ARRAY[ROW({0})] = ARRAY[ROW({1})]",
        }
    }
    fn today_relation_sql(&self) -> String {
        "(SELECT to_char(current_timestamp AT TIME ZONE 'UTC', 'YYYY-MM-DD') AS date)".to_string()
    }
    fn now_relation_sql(&self) -> String {
        "(SELECT current_timestamp AT TIME ZONE 'UTC' AS timestamp)".to_string()
    }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // A value as ArgMin and ArgMax order it (`comparable`).
        m.insert("SynalogOrderKey", "{0}");
        // What ArgMin and ArgMax pick, and an element of the list they pick from.
        m.insert("SynalogPicked", "{1}");
        m.insert("SynalogItem", "{0}");
        m.insert("Set", "ARRAY_AGG(DISTINCT {0} ORDER BY {0})");
        // The median, exact, between the two middle values for an even count.
        m.insert("Median", "PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY {0})");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "PERCENTILE_CONT({1}) WITHIN GROUP (ORDER BY {0})");
        // The most frequent value, the least of those as frequent.
        m.insert("Mode", "MODE() WITHIN GROUP (ORDER BY {0})");
        m.insert("DateDiffDay", "(CAST({0} AS DATE) - CAST({1} AS DATE))");
        // Levenshtein and JaroWinkler over characters (docs/language/functions.md):
        // a recursion over the cells of the two texts' grid. fuzzystrmatch's
        // levenshtein needs an extension and stops at 255 characters.
        m.insert("Levenshtein", concat!(
            "(SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 THEN synalog_m ",
            "WHEN synalog_m = 0 THEN synalog_n ELSE (WITH RECURSIVE synalog_l(i, j, r, d) AS (SELECT 1, 1, ",
            "ARRAY_FILL(0, ARRAY[synalog_m + 1]), 0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i ",
            "END, j % synalog_m + 1, r[1:j] || LEAST(CASE WHEN i = 1 THEN j ELSE r[j + 1] END + 1, CASE WHEN j = ",
            "1 THEN i ELSE r[j] END + 1, CASE WHEN j = 1 THEN i - 1 ELSE d END + CASE WHEN SUBSTR(synalog_a, i, ",
            "1) = SUBSTR(synalog_b, j, 1) THEN 0 ELSE 1 END) || r[j + 2:], CASE WHEN i = 1 THEN j ELSE r[j + 1] ",
            "END FROM synalog_l WHERE i <= synalog_n) SELECT r[synalog_m + 1] FROM synalog_l WHERE i > synalog_n) ",
            "END FROM (SELECT synalog_a, synalog_b, LENGTH(synalog_a) AS synalog_n, LENGTH(synalog_b) AS ",
            "synalog_m FROM (SELECT {0} AS synalog_a, {1} AS synalog_b) AS synalog_s) AS synalog_t)",
        ));
        m.insert("JaroWinkler", concat!(
            "(SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 AND synalog_m ",
            "= 0 THEN CAST(1 AS double precision) WHEN synalog_n = 0 OR synalog_m = 0 THEN CAST(0 AS double ",
            "precision) ELSE (WITH RECURSIVE synalog_w(i, j, s, h, x) AS (SELECT 1, 1, REPEAT('0', synalog_m), 0, ",
            "0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, CASE WHEN i <= ",
            "synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, ",
            "1) = SUBSTR(synalog_b, j, 1) THEN SUBSTR(s, 1, j - 1) || '1' || SUBSTR(s, j + 1) || ",
            "SUBSTR(synalog_a, i, 1) ELSE s END, CASE WHEN j = synalog_m THEN 0 WHEN i <= synalog_n AND h = 0 AND ",
            "ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, ",
            "1) THEN 1 ELSE h END, x + CASE WHEN i > synalog_n AND SUBSTR(s, j, 1) = '1' AND SUBSTR(synalog_b, j, ",
            "1) <> SUBSTR(s, synalog_m + j - LENGTH(REPLACE(SUBSTR(s, 1, j), '1', '')), 1) THEN 1 ELSE 0 END FROM ",
            "synalog_w WHERE i <= synalog_n + 1) SELECT CASE WHEN synalog_c = 0 THEN CAST(0 AS double precision) ",
            "WHEN synalog_j > 0.7 THEN synalog_j + synalog_p * (1 - synalog_j) / 10 ELSE synalog_j END FROM ",
            "(SELECT synalog_c, (CAST(synalog_c AS double precision) / synalog_n + CAST(synalog_c AS double ",
            "precision) / synalog_m + CAST(synalog_c - x / 2 AS double precision) / synalog_c) / 3 AS synalog_j ",
            "FROM (SELECT LENGTH(s) - synalog_m AS synalog_c, x FROM synalog_w WHERE i > synalog_n + 1) AS ",
            "synalog_e) AS synalog_f) END FROM (SELECT synalog_a, synalog_b, synalog_n, synalog_m, ",
            "GREATEST(GREATEST(synalog_n, synalog_m) / 2 - 1, 0) AS synalog_r, CASE WHEN LEAST(synalog_n, ",
            "synalog_m) >= 1 AND SUBSTR(synalog_a, 1, 1) = SUBSTR(synalog_b, 1, 1) THEN 1 ELSE 0 END + CASE WHEN ",
            "LEAST(synalog_n, synalog_m) >= 2 AND SUBSTR(synalog_a, 1, 2) = SUBSTR(synalog_b, 1, 2) THEN 1 ELSE 0 ",
            "END + CASE WHEN LEAST(synalog_n, synalog_m) >= 3 AND SUBSTR(synalog_a, 1, 3) = SUBSTR(synalog_b, 1, ",
            "3) THEN 1 ELSE 0 END + CASE WHEN LEAST(synalog_n, synalog_m) >= 4 AND SUBSTR(synalog_a, 1, 4) = ",
            "SUBSTR(synalog_b, 1, 4) THEN 1 ELSE 0 END AS synalog_p FROM (SELECT synalog_a, synalog_b, ",
            "LENGTH(synalog_a) AS synalog_n, LENGTH(synalog_b) AS synalog_m FROM (SELECT {0} AS synalog_a, {1} AS ",
            "synalog_b) AS synalog_s) AS synalog_t) AS synalog_u)",
        ));
        // A date `{1}` days after `{0}`, as `YYYY-MM-DD`; the days from `{1}` to `{0}`.
        m.insert("DateAddDay", "TO_CHAR(CAST({0} AS DATE) + CAST({1} AS INTEGER), 'YYYY-MM-DD')");
        m.insert("RegexpContains", "({0} ~ {1})");
        // The session's aggregate (`synalog.runners.PSQL_ARRAY_CONCAT_AGG`),
        // in synalog's schema, as everything synalog creates.
        m.insert("Agg++", "synalog_home.ARRAY_CONCAT_AGG(%s)");
        m.insert("RegexpReplace", "regexp_replace({0}, {1}, {2}, 'g')");
        m.insert("RegexpExtract", "SUBSTRING({0} FROM {1})");
        m.insert("Div", "CAST((CASE WHEN (({0}) < 0) <> (({1}) < 0) THEN CEIL(CAST({0} AS double precision) / NULLIF({1}, 0)) ELSE FLOOR(CAST({0} AS double precision) / NULLIF({1}, 0)) END) AS BIGINT)");
        // ARRAY_AGG of no rows is null: Range(0) is the empty array.
        m.insert("Range", "COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, {0} - 1) as x), '{}')");
        m.insert("StringAgg", "STRING_AGG(CAST({0} AS TEXT), ',')");
        m.insert("ToString", "CAST(%s AS TEXT)");
        // A double rounds half to even here (2.5 to 2); a numeric rounds half
        // away from zero, as on the other engines (2.5 to 3).
        m.insert("ToInt64", "CAST(ROUND(CAST(%s AS numeric)) AS BIGINT)");
        m.insert("Round", "ROUND(CAST(%s AS numeric))");
        m.insert("ToFloat64", "CAST(%s AS double precision)");
        m.insert("Element", "({0})[{1} + 1]");
        // 0 for an empty array, null for a null one (ARRAY_LENGTH is null
        // for both).
        m.insert("Size", "CARDINALITY({0})");
        m.insert("Count", "COUNT(DISTINCT {0})");
        m.insert("MagicalEntangle", "(CASE WHEN {1} = 0 THEN {0} ELSE NULL END)");
        // Its `||` takes a null array for an empty one, unlike the others.
        m.insert("ArrayConcat", "(SELECT synalog_a || synalog_b FROM (SELECT {0} AS synalog_a, {1} AS synalog_b) AS synalog_n WHERE synalog_a IS NOT NULL AND synalog_b IS NOT NULL)");
        // STRING_TO_ARRAY('', ',') is empty; elsewhere one empty part.
        m.insert("Split", "(CASE WHEN {0} = '' THEN ARRAY[''] ELSE STRING_TO_ARRAY({0}, {1}) END)");
        m.insert("AnyValue", "(ARRAY_AGG(%s))[1]");
        m.insert("Log", "LN(%s)");
        m.insert("Pow", "POW(CAST({0} AS double precision), {1})");
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // `/` divides exactly, as BigQuery, DuckDB and Spark do: this engine
        // divides integers to an integer (7 / 2 = 3).
        m.insert("/", "CAST(%s AS double precision) / NULLIF(%s, 0)");
        // MOD takes integers and numerics, not doubles.
        m.insert("%", "MOD(CAST(%s AS numeric), NULLIF(CAST(%s AS numeric), 0))");
        // A double, as elsewhere: of decimals POW gives a numeric.
        m.insert("^", "POW(CAST(%s AS double precision), %s)");
        m.insert("++", "%s || %s");
        // A null in the list is no element (`!(1 in [2, null])` holds), a null
        // sought gives null: as on DuckDB.
        m.insert("in", "{0} = ANY(ARRAY_REMOVE({1}, null))");
        m
    }

    fn subscript(&self, record: &str, subscript: &str, _record_is_table: bool) -> String {
        format!("({}).{}", record, self.record_field(subscript))
    }

    fn library_program(&self) -> &'static str {
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

ArgMin(a) = SynalogPicked(a.arg, SqlExpr(
  "(ARRAY_AGG({item} order by {score} nulls last, {key} nulls last))[1]",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), item: SynalogItem(a.arg)}));

ArgMax(a) = SynalogPicked(a.arg, SqlExpr(
  "(ARRAY_AGG({item} order by {score} desc nulls last, {key} desc nulls last))[1]",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), item: SynalogItem(a.arg)}));

ArgMaxK(a, l) = SqlExpr(
  "(ARRAY_AGG({item} order by {score} desc nulls last, {key} desc nulls last))[1:{lim}]",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l, item: SynalogItem(a.arg)});

ArgMinK(a, l) = SqlExpr(
  "(ARRAY_AGG({item} order by {score}, {key}))[1:{lim}]",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l, item: SynalogItem(a.arg)});

Array(a) = SqlExpr(
  "ARRAY_AGG({item} order by {key})",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), item: SynalogItem(a.value)});

RecordAsJson(r) = SqlExpr(
  "ROW_TO_JSON({r})", {r:});

Fingerprint(s) = SqlExpr("('x' || substr(md5({s}), 1, 16))::bit(64)::bigint", {s:});

Chr(x) = SqlExpr("Chr({x})", {x:});

Num(a) = a;
Str(a) = a;
"#
    }

    fn unnest_phrase(&self) -> &'static str { "UNNEST({0}) as {1}" }
    fn unnest_records_phrase(&self) -> &'static str { "LATERAL (SELECT UNNEST({0}) AS {1}) AS pushkin_{1}" }
    fn array_phrase(&self) -> &'static str { "ARRAY[%s]" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Expr }
    fn is_postgresqlish(&self) -> bool { true }
    fn cascading_deletion_word(&self) -> &'static str { " CASCADE" }

    /// `ARRAY[]` is untyped and rejected by PostgreSQL; upstream solves this
    /// with type inference (`ARRAY[]::text[]`), which synalog does not have at
    /// expression level yet. `'{}'` is an unknown-type literal that PostgreSQL
    /// coerces from context (CASE branches, function arguments, comparisons),
    /// which covers every place an empty array literal can usefully appear.
    fn empty_array_literal(&self) -> String {
        "'{}'".to_string()
    }

    fn typed_array(&self, array: &str, element: &Type) -> Option<String> {
        let t = match element {
            Type::Number => "numeric",
            Type::String => "text",
            Type::Bool => "bool",
            Type::List(_) => "jsonb",
            // A type the preamble creates.
            Type::Record { .. } if fully_known(element) => &record_type_name(element),
            _ => return None,
        };
        Some(format!("CAST({} AS {}[])", array, t))
    }

    fn record_literal(&self, fields: &[Field]) -> String {
        // PostgreSQL exposes named record fields only through a declared
        // composite type (`(record).field`). The `CREATE TYPE` for this shape is
        // emitted in the preamble (see `record_type_definitions`); here we emit
        // `ROW(v1, …)::<type-name>`. Fields are sorted into the canonical order
        // the type declaration uses so values line up positionally.
        let mut fs: Vec<Field> = fields.to_vec();
        fs.sort_by(|a, b| a.0.cmp(b.0));
        let vals: Vec<&str> = fs.iter().map(|t| t.1).collect();
        let ty = Type::Record {
            fields: fs.iter().map(|t| (t.0.to_string(), t.2.clone())).collect(),
            is_opened: false,
        };
        format!("ROW({})::{}", vals.join(", "), record_type_name(&ty))
    }

    fn scalar_sql_type(&self, ty: &Type) -> String {
        match ty {
            Type::Number => "numeric".to_string(),
            Type::Bool => "boolean".to_string(),
            Type::List(inner) if matches!(**inner, Type::List(_)) => "jsonb[]".to_string(),
            Type::List(inner) => format!("{}[]", self.scalar_sql_type(inner)),
            _ => "text".to_string(),
        }
    }

    fn regex_match_condition(&self, column_expr: &str, pattern: &str) -> String {
        // The pattern is a string literal like any other: the dialect's own
        // escapes (a backslash ends a literal on Spark and BigQuery otherwise).
        format!("{} ~ {}", column_expr, self.str_literal(pattern))
    }
}

// ---------------------------------------------------------------------------
// Trino
// ---------------------------------------------------------------------------

pub struct TrinoDialect;

/// Whether `{0}` is in the list `{1}`, a NaN being equal to itself.
const TRINO_IN_WITH_NAN: &str =
    "(CONTAINS(FILTER({1}, x -> x IS NOT NULL), {0}) OR /* NaN */ ({0} <> {0} AND ANY_MATCH(FILTER({1}, x -> x IS NOT NULL), x -> x <> x)))";

/// `Dialect::of_floats` of an engine whose MAX and MIN leave a NaN out, or
/// take it as it comes: one of a window tells first whether it holds one.
fn extremes_of_floats(function: &str) -> Option<&'static str> {
    macro_rules! over {
        ($from:literal) => {
            concat!("OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN ", $from, " PRECEDING AND CURRENT ROW)")
        };
    }
    macro_rules! max_over {
        ($from:literal) => {
            concat!(
                "(/* NaN */ CASE WHEN COUNT(CASE WHEN {0} <> {0} THEN 1 END) ", over!($from),
                " > 0 THEN CAST('NaN' AS DOUBLE) ELSE MAX({0}) ", over!($from), " END)"
            )
        };
    }
    macro_rules! min_over {
        ($from:literal) => {
            concat!(
                "COALESCE(/* NaN */ MIN(CASE WHEN {0} = {0} THEN {0} END) ", over!($from),
                ", CASE WHEN COUNT({0}) ", over!($from), " > 0 THEN CAST('NaN' AS DOUBLE) END)"
            )
        };
    }
    match function {
        "CumulativeMax" => Some(max_over!("UNBOUNDED")),
        "CumulativeMin" => Some(min_over!("UNBOUNDED")),
        "WindowMax" => Some(max_over!("{3}")),
        "WindowMin" => Some(min_over!("{3}")),
        _ => None,
    }
}

/// `of_floats` of Trino and Presto.
fn trino_of_floats(function: &str) -> Option<&'static str> {
    match function {
        "Max" => Some("COALESCE(/* NaN */ ARBITRARY({0}) FILTER (WHERE {0} <> {0}), MAX({0}))"),
        _ => extremes_of_floats(function),
    }
}

impl Dialect for TrinoDialect {
    fn types_empty_lists(&self) -> bool { true }
    fn cast_type<'n>(&self, name: &'n str) -> std::borrow::Cow<'n, str> {
        std::borrow::Cow::Borrowed(match name.to_ascii_uppercase().as_str() {
            "TEXT" | "STRING" => "VARCHAR",
            "INT64" => "BIGINT",
            "FLOAT" | "FLOAT64" | "DOUBLE PRECISION" => "DOUBLE",
            "BOOL" => "BOOLEAN",
            _ => name,
        })
    }
    fn typed_by_numbers(&self, ty: &Type) -> bool { holds_record(ty) }
    fn try_cast(&self, to: CastType, sql_type: &str) -> String {
        match to {
            CastType::Int(..) => format!("TRY_CAST(TRY_CAST(TRIM(CAST({{0}} AS VARCHAR)) AS DECIMAL(38,18)) AS {sql_type})"),
            _ => format!("TRY_CAST({{0}} AS {sql_type})"),
        }
    }
    fn number_of_text(&self, float: bool) -> String {
        if float { "CAST(TRIM({0}) AS DOUBLE)" } else { "CAST(CAST(TRIM({0}) AS DECIMAL(38,18)) AS BIGINT)" }.to_string()
    }
    fn comparable(&self, ty: &Type, sql: &str) -> String { comparable_row(self, ty, sql) }
    fn equal_nested(&self, ty: &Type) -> Option<String> {
        if !fully_known(ty) {
            return Some(EQUAL_AS_VALUES.to_string());
        }
        Some(format!("IF({{0}} IS NULL, NULL, {}) = IF({{1}} IS NULL, NULL, {})", self.comparable(ty, "{0}"), self.comparable(ty, "{1}")))
    }
    fn library_helper(&self, _function: &str, ty: &Type) -> Option<String> {
        // Null when it is, which sorts last in both directions.
        is_nested(ty).then(|| format!("IF({{0}} IS NULL, NULL, {})", self.comparable(ty, "{0}")))
    }
    fn of_nested(&self, function: &str, ty: &Type, _number: Option<Number>) -> Option<String> { sorted_by_comparable(self, function, ty) }
    // In a row: the planner orders a list column and a constant list to compare
    // them, and stops on a null element ("ARRAY comparison not supported").
    fn equal_values(&self, ty: &Type) -> &'static str {
        if is_nested(ty) { "ROW({0}) IS NOT DISTINCT FROM ROW({1})" } else { "{0} IS NOT DISTINCT FROM {1}" }
    }
    fn distinct_values(&self, ty: &Type) -> &'static str {
        if is_nested(ty) { "ROW({0}) IS DISTINCT FROM ROW({1})" } else { "{0} IS DISTINCT FROM {1}" }
    }
    fn in_with_nan(&self) -> Option<&'static str> { Some(TRINO_IN_WITH_NAN) }
    fn nan_apart(&self) -> bool { true }
    // Right with the nulls last, a NaN is the least with the nulls first.
    fn misplaces_nan(&self, nulls_first: bool) -> bool { nulls_first }
    fn of_floats(&self, function: &str) -> Option<&'static str> { trino_of_floats(function) }
    fn bind_value(&self) -> &'static str { "element_at(transform(ARRAY[{0}], synalog_v -> {body}), 1)" }
    fn number_to_string(&self) -> Option<&'static str> {
        Some("element_at(transform(ARRAY[{0}], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1)")
    }
    fn pagination_clause(&self, limit: Option<u64>, offset: Option<u64>) -> String {
        let mut clause = String::new();
        if let Some(offset) = offset {
            clause.push_str(&format!("\nOFFSET {}", offset));
        }
        if let Some(limit) = limit {
            clause.push_str(&format!("\nLIMIT {}", limit));
        }
        clause
    }
    fn format_uses_concat(&self) -> bool { true }
    fn float_literal(&self, text: &str) -> String {
        // `1.5` is a DECIMAL here, and decimal division rounds to the
        // operands' scale (1.0 / 3.0 = 0.3); the exponent form is a DOUBLE.
        if text.contains(['e', 'E']) { text.to_string() } else { format!("{}E0", text) }
    }

    fn name(&self) -> &'static str { "trino" }
    fn today_relation_sql(&self) -> String {
        "(SELECT CAST(CAST(current_timestamp AT TIME ZONE 'UTC' AS DATE) AS VARCHAR) AS date)".to_string()
    }
    fn now_relation_sql(&self) -> String {
        "(SELECT CAST(current_timestamp AT TIME ZONE 'UTC' AS TIMESTAMP) AS timestamp)".to_string()
    }
    fn string_cast(&self, expr: &str) -> String { format!("CAST({} AS VARCHAR)", expr) }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // A value as ArgMin and ArgMax order it (`comparable`).
        m.insert("SynalogOrderKey", "{0}");
        m.insert("Set", "ARRAY_AGG(DISTINCT {0} ORDER BY {0})");
        m.insert("Unique", "array_sort(array_distinct({0}))");
        // A list's values in order; its distinct values, in order.
        m.insert("Sort", "array_sort({0})");
        // The median, exact, between the two middle values for an even count.
        // That of decimals keeps no more digits than they have.
        m.insert("Avg", "AVG(CAST(%s AS DOUBLE))");
        m.insert("Median", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE (element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST((COUNT({0}) + 1) / 2 AS INTEGER)) + element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST(COUNT({0}) / 2 + 1 AS INTEGER))) / 2.0 END)");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE CAST(element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST(FLOOR((COUNT({0}) - 1) * {1}) AS INTEGER) + 1) AS DOUBLE) + ((COUNT({0}) - 1) * {1} - FLOOR((COUNT({0}) - 1) * {1})) * (CAST(element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST(CEIL((COUNT({0}) - 1) * {1}) AS INTEGER) + 1) AS DOUBLE) - CAST(element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST(FLOOR((COUNT({0}) - 1) * {1}) AS INTEGER) + 1) AS DOUBLE)) END)");
        // The most frequent value, the least of those as frequent.
        m.insert("Mode", "array_min(transform(map_entries(histogram({0})), synalog_e -> ROW(-synalog_e[2], synalog_e[1])))[2]");
        m.insert("DateDiffDay", "date_diff('day', CAST({1} AS DATE), CAST({0} AS DATE))");
        // levenshtein_distance counts characters. JaroWinkler, which the engine lacks
        // (docs/language/functions.md): a fold over the characters of the first text,
        // its state the second's matched flags then the first's matched characters.
        m.insert("Levenshtein", "levenshtein_distance({0}, {1})");
        m.insert("JaroWinkler", concat!(
            "element_at(zip_with(ARRAY[CAST({0} AS VARCHAR)], ARRAY[CAST({1} AS VARCHAR)], (synalog_a, ",
            "synalog_b) -> CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN ",
            "length(synalog_a) = 0 AND length(synalog_b) = 0 THEN CAST(1 AS DOUBLE) WHEN length(synalog_a) = 0 OR ",
            "length(synalog_b) = 0 THEN CAST(0 AS DOUBLE) ELSE element_at(transform(ARRAY[reduce(sequence(1, ",
            "length(synalog_a)), rpad('', length(synalog_b), '0'), (synalog_s, i) -> ",
            "element_at(transform(ARRAY[array_min(filter(sequence(1, length(synalog_b)), j -> abs(i - j) <= ",
            "greatest(greatest(length(synalog_a), length(synalog_b)) / 2 - 1, 0) AND substr(synalog_s, j, 1) = ",
            "'0' AND substr(synalog_b, j, 1) = substr(synalog_a, i, 1)))], j -> CASE WHEN j IS NULL THEN ",
            "synalog_s ELSE substr(synalog_s, 1, j - 1) || '1' || substr(synalog_s, j + 1) || substr(synalog_a, ",
            "i, 1) END), 1), synalog_s -> synalog_s)], synalog_s -> CASE WHEN (length(synalog_s) - ",
            "length(synalog_b)) = 0 THEN CAST(0 AS DOUBLE) ELSE ",
            "element_at(transform(ARRAY[(CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / ",
            "length(synalog_a) + CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / length(synalog_b) + ",
            "CAST((length(synalog_s) - length(synalog_b)) - cardinality(filter(sequence(1, length(synalog_b)), j ",
            "-> substr(synalog_s, j, 1) = '1' AND substr(synalog_b, j, 1) <> substr(synalog_s, length(synalog_b) ",
            "+ j - length(replace(substr(synalog_s, 1, j), '1', '')), 1))) / 2 AS DOUBLE) / (length(synalog_s) - ",
            "length(synalog_b))) / 3], synalog_j -> CASE WHEN synalog_j > 0.7 THEN synalog_j + (CASE WHEN ",
            "least(length(synalog_a), length(synalog_b)) >= 1 AND substr(synalog_a, 1, 1) = substr(synalog_b, 1, ",
            "1) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 2 AND ",
            "substr(synalog_a, 1, 2) = substr(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN ",
            "least(length(synalog_a), length(synalog_b)) >= 3 AND substr(synalog_a, 1, 3) = substr(synalog_b, 1, ",
            "3) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 4 AND ",
            "substr(synalog_a, 1, 4) = substr(synalog_b, 1, 4) THEN 1 ELSE 0 END) * (1 - synalog_j) / 10 ELSE ",
            "synalog_j END), 1) END), 1) END), 1)",
        ));
        // A date `{1}` days after `{0}`, as `YYYY-MM-DD`; the days from `{1}` to `{0}`.
        m.insert("DateAddDay", "CAST(date_add('day', {1}, CAST({0} AS DATE)) AS VARCHAR)");
        // Hyperbolic functions the engine lacks, from EXP and LN; tanh and
        // asinh from |x|, so that a large one neither overflows nor cancels.
        m.insert("Asinh", "(SIGN({0}) * LN(ABS({0}) + SQRT(({0}) * ({0}) + 1)))");
        m.insert("Acosh", "LN(({0}) + SQRT(({0}) * ({0}) - 1))");
        m.insert("Atanh", "(LN((1 + ({0})) / (1 - ({0}))) / 2)");
        // ARRAY_JOIN skips nulls: the repetition of a null is null.
        m.insert("Repeat", "(CASE WHEN {0} IS NULL OR {1} IS NULL THEN NULL ELSE ARRAY_JOIN(REPEAT({0}, {1}), '') END)");
        // SUBSTR and REVERSE of an untyped null are ambiguous here.
        m.insert("StartsWith", "starts_with(CAST({0} AS VARCHAR), CAST({1} AS VARCHAR))");
        m.insert("EndsWith", "starts_with(REVERSE(CAST({0} AS VARCHAR)), REVERSE(CAST({1} AS VARCHAR)))");
        // SEQUENCE(0, -1) counts down, [0, -1]: Range(0) is empty.
        m.insert("Range", "FILTER(SEQUENCE(0, {0}), x -> x < {0})");
        // CAST writes a DOUBLE in scientific notation (1.5E0); format does
        // not, but writes a null as 'null': only non-null values are formatted.
        // `format` writes a double as the other engines do (1.5, not 1.5E0),
        // but a timestamp in ISO with a `T`: a timestamp is cast instead, so
        // its text is `2026-10-05 15:19:59.910` as elsewhere.
        m.insert("ToString", "element_at(transform(filter(ARRAY[{0}], v -> v IS NOT NULL), v -> IF(typeof(v) LIKE 'timestamp%', CAST(v AS VARCHAR), format('%s', v))), 1)");
        m.insert("StringAgg", "(CASE WHEN COUNT({0}) > 0 THEN ARRAY_JOIN(ARRAY_AGG(CAST({0} AS VARCHAR)), ',') END)");
        m.insert("Join", "ARRAY_JOIN({0}, {1})");
        m.insert("ToInt64", "CAST(%s AS BIGINT)");
        m.insert("ToFloat64", "CAST(%s AS DOUBLE)");
        m.insert("AnyValue", "ARBITRARY(%s)");
        m.insert("ArrayConcat", "{0} || {1}");
        // Deviations from upstream Logica, which emits BigQuery-style
        // functions that do not exist on Trino (see
        // tests/compiler_tests/DEVIATIONS.md).
        m.insert("Size", "CARDINALITY({0})");
        m.insert("Log", "LN({0})");
        m.insert("Agg++", "FLATTEN(ARRAY_AGG({0}))");
        m.insert("Element", "(CASE WHEN {1} < 0 THEN NULL ELSE ELEMENT_AT({0}, {1} + 1) END)");
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // `/` divides exactly, as BigQuery, DuckDB and Spark do: this engine
        // divides integers to an integer (7 / 2 = 3).
        m.insert("/", "CAST(%s AS DOUBLE) / NULLIF(%s, 0)");
        m.insert("++", "CONCAT(%s, %s)");
        // Deviation: upstream emits `x IN UNNEST(arr)` (BigQuery syntax).
        // A null in the list is no element (`!(1 in [2, null])` holds), a null
        // sought gives null: as on DuckDB.
        m.insert("in", "CONTAINS(FILTER({1}, x -> x IS NOT NULL), {0})");
        m
    }

    fn subscript(&self, record: &str, subscript: &str, _record_is_table: bool) -> String {
        let field = self.record_field(subscript);
        // A lambda's variable, or a field of one: reading a field of a null
        // record fails there ("Cannot invoke SqlRow.getRawFieldBlock").
        let in_lambda = record.starts_with("IF(") || record.chars().all(|c| c.is_ascii_alphanumeric() || c == '_');
        match in_lambda {
            true => format!("IF({record} IS NULL, NULL, {record}.{field})"),
            false => format!("{record}.{field}"),
        }
    }

    fn library_program(&self) -> &'static str {
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

ArgMin(a) = SqlExpr("(ARRAY_AGG({arg} order by {score}, {key}))[1]",
                    {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)});

ArgMax(a) = SqlExpr(
  "(ARRAY_AGG({arg} order by {score} desc, {key} desc))[1]",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)});

ArgMaxK(a, l) = SqlExpr(
  "SLICE(ARRAY_AGG({arg} order by {score} desc, {key} desc), 1, {lim})",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l});

ArgMinK(a, l) = SqlExpr(
  "SLICE(ARRAY_AGG({arg} order by {score}, {key}), 1, {lim})",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l});

Array(a) = SqlExpr(
  "ARRAY_AGG({value} order by {key})",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)});
"#
    }

    // UNNEST spreads an array of rows into a column per field: each element
    // goes in a row of one field, so it stays one column, a record or not
    // (the type of a list's elements is not always known).
    fn unnest_phrase(&self) -> &'static str { "UNNEST(TRANSFORM({0}, synalog_e -> ROW(synalog_e))) as pushkin({1})" }
    fn array_phrase(&self) -> &'static str { "ARRAY[%s]" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Index }
    fn decorate_combine_rule(&self) -> bool { false }
    fn joins_subquery(&self, hard: bool) -> bool { hard }
    fn hashed_key(&self, ty: &Type) -> Option<String> {
        (fully_known(ty) || matches!(ty, Type::List(_))).then(|| format!("JSON_FORMAT(CAST(ARRAY[{}] AS JSON))", json_key(self, ty, "{0}")))
    }

    fn record_literal(&self, fields: &[Field]) -> String {
        // Named record fields require an explicit row type:
        // `CAST(ROW(v1, …) AS ROW(field type, …))`. Sort fields into a canonical
        // order so the value list and the type list line up at every nesting
        // level (nested records recurse through `row_field_type`, which sorts too).
        let mut fs: Vec<Field> = fields.to_vec();
        fs.sort_by(|a, b| a.0.cmp(b.0));
        let vals: Vec<&str> = fs.iter().map(|t| t.1).collect();
        let types: Vec<String> = fs
            .iter()
            .map(|t| format!("{} {}", self.record_field(t.0), self.row_field_type(t.2, t.3)))
            .collect();
        format!("CAST(ROW({}) AS ROW({}))", vals.join(", "), types.join(", "))
    }
}

// Presto
// ---------------------------------------------------------------------------

pub struct PrestoDialect;

impl Dialect for PrestoDialect {
    fn types_empty_lists(&self) -> bool { true }
    fn cast_type<'n>(&self, name: &'n str) -> std::borrow::Cow<'n, str> {
        std::borrow::Cow::Borrowed(match name.to_ascii_uppercase().as_str() {
            "TEXT" | "STRING" => "VARCHAR",
            "INT64" => "BIGINT",
            "FLOAT" | "FLOAT64" | "DOUBLE PRECISION" => "DOUBLE",
            "BOOL" => "BOOLEAN",
            _ => name,
        })
    }
    fn typed_by_numbers(&self, ty: &Type) -> bool { holds_record(ty) }
    fn computes_keys_first(&self) -> bool { true }
    fn try_cast(&self, to: CastType, sql_type: &str) -> String {
        match to {
            CastType::Int(..) => format!("TRY_CAST(TRY_CAST(TRIM(CAST({{0}} AS VARCHAR)) AS DECIMAL(38,18)) AS {sql_type})"),
            _ => format!("TRY_CAST({{0}} AS {sql_type})"),
        }
    }
    fn number_of_text(&self, float: bool) -> String {
        if float { "CAST(TRIM({0}) AS DOUBLE)" } else { "CAST(CAST(TRIM({0}) AS DECIMAL(38,18)) AS BIGINT)" }.to_string()
    }
    fn comparable(&self, ty: &Type, sql: &str) -> String { comparable_row(self, ty, sql) }
    fn equal_nested(&self, ty: &Type) -> Option<String> {
        if !fully_known(ty) {
            return Some(EQUAL_AS_VALUES.to_string());
        }
        Some(format!("IF({{0}} IS NULL, NULL, {}) = IF({{1}} IS NULL, NULL, {})", self.comparable(ty, "{0}"), self.comparable(ty, "{1}")))
    }
    fn library_helper(&self, _function: &str, ty: &Type) -> Option<String> {
        // Null when it is, which sorts last in both directions.
        is_nested(ty).then(|| format!("IF({{0}} IS NULL, NULL, {})", self.comparable(ty, "{0}")))
    }
    fn of_nested(&self, function: &str, ty: &Type, _number: Option<Number>) -> Option<String> { sorted_by_comparable(self, function, ty) }
    // Some versions compare a NaN as the other engines do, some as Trino.
    // Presto's planner rounds a constant beside a whole column to compare them
    // as whole numbers, and stops on a NaN ("input is infinite or NaN"). A
    // computed float is compared as it is.
    fn whole_beside_nan(&self) -> Option<&'static str> { Some("({0} + 0E0)") }
    fn in_with_nan(&self) -> Option<&'static str> { Some(TRINO_IN_WITH_NAN) }
    fn nan_apart(&self) -> bool { true }
    // Right with the nulls last, a NaN is the least with the nulls first.
    fn misplaces_nan(&self, nulls_first: bool) -> bool { nulls_first }
    fn of_floats(&self, function: &str) -> Option<&'static str> { trino_of_floats(function) }
    fn bind_value(&self) -> &'static str { "element_at(transform(ARRAY[{0}], synalog_v -> {body}), 1)" }
    fn number_to_string(&self) -> Option<&'static str> {
        Some("element_at(transform(ARRAY[{0}], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN rtrim(rtrim(CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR), '0'), '.') WHEN ABS(synalog_v) < 1e18 THEN rtrim(rtrim(CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR), '0'), '.') ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1)")
    }
    fn supports_offset(&self) -> bool { false }
    fn pagination_clause(&self, limit: Option<u64>, offset: Option<u64>) -> String {
        let mut clause = String::new();
        if let Some(offset) = offset {
            clause.push_str(&format!("\nOFFSET {}", offset));
        }
        if let Some(limit) = limit {
            clause.push_str(&format!("\nLIMIT {}", limit));
        }
        clause
    }
    fn float_literal(&self, text: &str) -> String {
        // `1.5` is a DECIMAL here, and decimal division rounds to the
        // operands' scale (1.0 / 3.0 = 0.3); the exponent form is a DOUBLE.
        if text.contains(['e', 'E']) { text.to_string() } else { format!("{}E0", text) }
    }

    fn name(&self) -> &'static str { "presto" }
    fn format_uses_concat(&self) -> bool { true }
    fn today_relation_sql(&self) -> String {
        "(SELECT CAST(CAST(current_timestamp AT TIME ZONE 'UTC' AS DATE) AS VARCHAR) AS date)".to_string()
    }
    fn now_relation_sql(&self) -> String {
        "(SELECT CAST(current_timestamp AT TIME ZONE 'UTC' AS TIMESTAMP) AS timestamp)".to_string()
    }
    fn string_cast(&self, expr: &str) -> String { format!("CAST({} AS VARCHAR)", expr) }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // A value as ArgMin and ArgMax order it (`comparable`).
        m.insert("SynalogOrderKey", "{0}");
        m.insert("Set", "ARRAY_AGG(DISTINCT {0} ORDER BY {0})");
        m.insert("Unique", "array_sort(array_distinct({0}))");
        // A list's values in order; its distinct values, in order.
        m.insert("Sort", "array_sort({0})");
        // The median, exact, between the two middle values for an even count.
        // That of decimals keeps no more digits than they have.
        m.insert("Avg", "AVG(CAST(%s AS DOUBLE))");
        m.insert("Median", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE (element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST((COUNT({0}) + 1) / 2 AS INTEGER)) + element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST(COUNT({0}) / 2 + 1 AS INTEGER))) / 2.0 END)");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE CAST(element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST(FLOOR((COUNT({0}) - 1) * {1}) AS INTEGER) + 1) AS DOUBLE) + ((COUNT({0}) - 1) * {1} - FLOOR((COUNT({0}) - 1) * {1})) * (CAST(element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST(CEIL((COUNT({0}) - 1) * {1}) AS INTEGER) + 1) AS DOUBLE) - CAST(element_at(array_sort(filter(array_agg({0}), v -> v IS NOT NULL)), CAST(FLOOR((COUNT({0}) - 1) * {1}) AS INTEGER) + 1) AS DOUBLE)) END)");
        // The most frequent value, the least of those as frequent.
        m.insert("Mode", "array_min(transform(map_entries(histogram({0})), synalog_e -> ROW(-synalog_e[2], synalog_e[1])))[2]");
        m.insert("DateDiffDay", "date_diff('day', CAST({1} AS DATE), CAST({0} AS DATE))");
        // levenshtein_distance counts characters. JaroWinkler, which the engine lacks
        // (docs/language/functions.md): a fold over the characters of the first text,
        // its state the second's matched flags then the first's matched characters.
        m.insert("Levenshtein", "levenshtein_distance({0}, {1})");
        m.insert("JaroWinkler", concat!(
            "element_at(zip_with(ARRAY[CAST({0} AS VARCHAR)], ARRAY[CAST({1} AS VARCHAR)], (synalog_a, ",
            "synalog_b) -> CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN ",
            "length(synalog_a) = 0 AND length(synalog_b) = 0 THEN CAST(1 AS DOUBLE) WHEN length(synalog_a) = 0 OR ",
            "length(synalog_b) = 0 THEN CAST(0 AS DOUBLE) ELSE element_at(transform(ARRAY[reduce(sequence(1, ",
            "length(synalog_a)), rpad('', length(synalog_b), '0'), (synalog_s, i) -> ",
            "element_at(transform(ARRAY[array_min(filter(sequence(1, length(synalog_b)), j -> abs(i - j) <= ",
            "greatest(greatest(length(synalog_a), length(synalog_b)) / 2 - 1, 0) AND substr(synalog_s, j, 1) = ",
            "'0' AND substr(synalog_b, j, 1) = substr(synalog_a, i, 1)))], j -> CASE WHEN j IS NULL THEN ",
            "synalog_s ELSE substr(synalog_s, 1, j - 1) || '1' || substr(synalog_s, j + 1) || substr(synalog_a, ",
            "i, 1) END), 1), synalog_s -> synalog_s)], synalog_s -> CASE WHEN (length(synalog_s) - ",
            "length(synalog_b)) = 0 THEN CAST(0 AS DOUBLE) ELSE ",
            "element_at(transform(ARRAY[(CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / ",
            "length(synalog_a) + CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / length(synalog_b) + ",
            "CAST((length(synalog_s) - length(synalog_b)) - cardinality(filter(sequence(1, length(synalog_b)), j ",
            "-> substr(synalog_s, j, 1) = '1' AND substr(synalog_b, j, 1) <> substr(synalog_s, length(synalog_b) ",
            "+ j - length(replace(substr(synalog_s, 1, j), '1', '')), 1))) / 2 AS DOUBLE) / (length(synalog_s) - ",
            "length(synalog_b))) / 3], synalog_j -> CASE WHEN synalog_j > 0.7 THEN synalog_j + (CASE WHEN ",
            "least(length(synalog_a), length(synalog_b)) >= 1 AND substr(synalog_a, 1, 1) = substr(synalog_b, 1, ",
            "1) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 2 AND ",
            "substr(synalog_a, 1, 2) = substr(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN ",
            "least(length(synalog_a), length(synalog_b)) >= 3 AND substr(synalog_a, 1, 3) = substr(synalog_b, 1, ",
            "3) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 4 AND ",
            "substr(synalog_a, 1, 4) = substr(synalog_b, 1, 4) THEN 1 ELSE 0 END) * (1 - synalog_j) / 10 ELSE ",
            "synalog_j END), 1) END), 1) END), 1)",
        ));
        // A date `{1}` days after `{0}`, as `YYYY-MM-DD`; the days from `{1}` to `{0}`.
        m.insert("DateAddDay", "CAST(date_add('day', {1}, CAST({0} AS DATE)) AS VARCHAR)");
        // Hyperbolic functions the engine lacks, from EXP and LN; tanh and
        // asinh from |x|, so that a large one neither overflows nor cancels.
        m.insert("Sinh", "((EXP({0}) - EXP(-({0}))) / 2)");
        m.insert("Asinh", "(SIGN({0}) * LN(ABS({0}) + SQRT(({0}) * ({0}) + 1)))");
        m.insert("Acosh", "LN(({0}) + SQRT(({0}) * ({0}) - 1))");
        m.insert("Atanh", "(LN((1 + ({0})) / (1 - ({0}))) / 2)");
        // ARRAY_JOIN skips nulls: the repetition of a null is null.
        m.insert("Repeat", "(CASE WHEN {0} IS NULL OR {1} IS NULL THEN NULL ELSE ARRAY_JOIN(REPEAT({0}, {1}), '') END)");
        // SUBSTR and REVERSE of an untyped null are ambiguous here.
        m.insert("StartsWith", "starts_with(CAST({0} AS VARCHAR), CAST({1} AS VARCHAR))");
        m.insert("EndsWith", "starts_with(REVERSE(CAST({0} AS VARCHAR)), REVERSE(CAST({1} AS VARCHAR)))");
        // SEQUENCE(0, -1) counts down, [0, -1]: Range(0) is empty.
        m.insert("Range", "FILTER(SEQUENCE(0, {0}), x -> x < {0})");
        m.insert("ToString", "CAST(%s AS VARCHAR)");
        m.insert("StringAgg", "(CASE WHEN COUNT({0}) > 0 THEN ARRAY_JOIN(ARRAY_AGG(CAST({0} AS VARCHAR)), ',') END)");
        m.insert("Join", "ARRAY_JOIN({0}, {1})");
        m.insert("ToInt64", "CAST(%s AS BIGINT)");
        m.insert("ToFloat64", "CAST(%s AS DOUBLE)");
        m.insert("AnyValue", "ARBITRARY(%s)");
        // Deviations from upstream Logica, which emits BigQuery-style
        // functions that do not exist on PrestoDB (see
        // tests/compiler_tests/DEVIATIONS.md).
        m.insert("ArrayConcat", "{0} || {1}");
        m.insert("Size", "CARDINALITY({0})");
        m.insert("Log", "LN({0})");
        m.insert("Agg++", "FLATTEN(ARRAY_AGG({0}))");
        m.insert("Element", "(CASE WHEN {1} < 0 THEN NULL ELSE ELEMENT_AT({0}, {1} + 1) END)");
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // `/` divides exactly, as BigQuery, DuckDB and Spark do: this engine
        // divides integers to an integer (7 / 2 = 3).
        m.insert("/", "CAST(%s AS DOUBLE) / NULLIF(%s, 0)");
        m.insert("++", "CONCAT(%s, %s)");
        // Deviation: upstream emits `x IN UNNEST(arr)` (BigQuery syntax).
        // A null in the list is no element (`!(1 in [2, null])` holds), a null
        // sought gives null: as on DuckDB.
        m.insert("in", "CONTAINS(FILTER({1}, x -> x IS NOT NULL), {0})");
        m
    }

    fn subscript(&self, record: &str, subscript: &str, _record_is_table: bool) -> String {
        format!("{}.{}", record, self.record_field(subscript))
    }

    fn library_program(&self) -> &'static str {
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

ArgMin(a) = SqlExpr("(ARRAY_AGG({arg} order by {score}, {key}))[1]",
                    {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)});

ArgMax(a) = SqlExpr(
  "(ARRAY_AGG({arg} order by {score} desc, {key} desc))[1]",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)});

ArgMaxK(a, l) = SqlExpr(
  "SLICE(ARRAY_AGG({arg} order by {score} desc, {key} desc), 1, {lim})",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l});

ArgMinK(a, l) = SqlExpr(
  "SLICE(ARRAY_AGG({arg} order by {score}, {key}), 1, {lim})",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l});

Array(a) = SqlExpr(
  "ARRAY_AGG({value} order by {key})",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)});
"#
    }

    // UNNEST spreads an array of rows into a column per field: each element
    // goes in a row of one field, so it stays one column, a record or not
    // (the type of a list's elements is not always known).
    fn unnest_phrase(&self) -> &'static str { "UNNEST(TRANSFORM({0}, synalog_e -> ROW(synalog_e))) as pushkin({1})" }
    fn array_phrase(&self) -> &'static str { "ARRAY[%s]" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Index }
    fn decorate_combine_rule(&self) -> bool { false }
    fn joins_subquery(&self, _hard: bool) -> bool { true }
    fn hashed_key(&self, ty: &Type) -> Option<String> {
        (fully_known(ty) || matches!(ty, Type::List(_))).then(|| format!("JSON_FORMAT(CAST(ARRAY[{}] AS JSON))", json_key(self, ty, "{0}")))
    }

    fn record_literal(&self, fields: &[Field]) -> String {
        // Named record fields require an explicit row type:
        // `CAST(ROW(v1, …) AS ROW(field type, …))`. Sort fields into a canonical
        // order so the value list and the type list line up at every nesting
        // level (nested records recurse through `row_field_type`, which sorts too).
        let mut fs: Vec<Field> = fields.to_vec();
        fs.sort_by(|a, b| a.0.cmp(b.0));
        let vals: Vec<&str> = fs.iter().map(|t| t.1).collect();
        let types: Vec<String> = fs
            .iter()
            .map(|t| format!("{} {}", self.record_field(t.0), self.row_field_type(t.2, t.3)))
            .collect();
        format!("CAST(ROW({}) AS ROW({}))", vals.join(", "), types.join(", "))
    }
}

// ---------------------------------------------------------------------------
// Databricks
// ---------------------------------------------------------------------------

pub struct DatabricksDialect;

impl Dialect for DatabricksDialect {
    fn types_empty_lists(&self) -> bool { true }
    fn row_field_type(&self, ty: &Type, numbers: Option<&Numbers>) -> String {
        match ty {
            Type::Number if numbers == Some(&Numbers::Of(Number::Int)) => "BIGINT".to_string(),
            Type::Number => "DOUBLE".to_string(),
            Type::Bool => "BOOLEAN".to_string(),
            Type::List(inner) => format!("ARRAY<{}>", self.row_field_type(inner, numbers)),
            Type::Record { .. } => {
                let fields: Vec<String> = fields_in_order(ty).iter()
                    .map(|(f, t)| format!("{}: {}", self.record_field(f), self.row_field_type(t, numbers.and_then(|n| n.field(f)))))
                    .collect();
                format!("STRUCT<{}>", fields.join(", "))
            }
            _ => "STRING".to_string(),
        }
    }
    fn cast_type<'n>(&self, name: &'n str) -> std::borrow::Cow<'n, str> {
        std::borrow::Cow::Borrowed(match name.to_ascii_uppercase().as_str() {
            "TEXT" | "VARCHAR" => "STRING",
            "INT64" => "BIGINT",
            "FLOAT64" | "DOUBLE PRECISION" => "DOUBLE",
            "BOOL" => "BOOLEAN",
            _ => name,
        })
    }
    fn whole_division(&self) -> &'static str { "({0}) DIV NULLIF({1}, 0)" }
    fn try_cast(&self, to: CastType, sql_type: &str) -> String {
        match to {
            CastType::Int(..) => format!("TRY_CAST(ROUND(TRY_CAST(CAST({{0}} AS STRING) AS DECIMAL(38,18))) AS {sql_type})"),
            _ => format!("TRY_CAST({{0}} AS {sql_type})"),
        }
    }
    fn number_of_text(&self, float: bool) -> String {
        if float { "CAST({0} AS DOUBLE)" } else { "CAST(ROUND(CAST({0} AS DECIMAL(38,18))) AS BIGINT)" }.to_string()
    }
    fn having_of_one_row(&self) -> Option<&'static str> { Some("COUNT(*) >= 0") }
    fn comparable(&self, ty: &Type, sql: &str) -> String { comparable_row(self, ty, sql) }
    fn of_nested(&self, function: &str, ty: &Type, _number: Option<Number>) -> Option<String> { sorted_by_comparable(self, function, ty) }
    fn zeros_apart(&self, function: &str) -> bool { matches!(function, "Set" | "Unique") }
    // Rounded to a BIGINT, which holds no NaN nor a large float: from 2^52 on a
    // float has no fraction.
    fn of_floats(&self, function: &str) -> Option<&'static str> {
        match function {
            "Floor" => Some("(CASE WHEN ABS({0}) < 4503599627370496 THEN FLOOR({0}) ELSE {0} /* NaN */ END)"),
            "Ceil" | "Ceiling" => Some("(CASE WHEN ABS({0}) < 4503599627370496 THEN CEIL({0}) ELSE {0} /* NaN */ END)"),
            "Trunc" => Some(
                "(CASE WHEN ABS({0}) < 4503599627370496 THEN (CASE WHEN {0} < 0 THEN CEIL({0}) ELSE FLOOR({0}) END) ELSE {0} /* NaN */ END)",
            ),
            _ => None,
        }
    }
    fn greatest_skips_nulls(&self) -> bool {
        true
    }

    fn bind_value(&self) -> &'static str { "transform(array({0}), synalog_v -> {body})[0]" }
    // Spark rounds to a constant number of digits only: a double is
    // formatted to the digits it needs, a large number built from its
    // exponent form.
    fn number_to_string(&self) -> Option<&'static str> {
        Some("transform(array({0}), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0]")
    }
    fn nulls_first_by_default(&self, descending: bool) -> bool { !descending }
    fn float_literal(&self, text: &str) -> String {
        // `1.5` is a DECIMAL here, and decimal division rounds to the
        // operands' scale (1.0 / 3.0 = 0.3); the exponent form is a DOUBLE.
        if text.contains(['e', 'E']) { text.to_string() } else { format!("{}E0", text) }
    }

    fn typed_array(&self, array: &str, element: &Type) -> Option<String> {
        // A null is no array to ELEMENT_AT or SIZE.
        if array != "null" {
            return None;
        }
        let t = match element {
            Type::Number => "DOUBLE",
            Type::String => "STRING",
            Type::Bool => "BOOLEAN",
            _ => return None,
        };
        Some(format!("CAST(null AS ARRAY<{}>)", t))
    }

    fn quote_identifier(&self, name: &str) -> String {
        // Double quotes make a string here: identifiers take backticks,
        // a backtick inside doubled.
        quoted(name, |s| synalog_verified::quote::doubled(s, '`'))
    }

    fn name(&self) -> &'static str { "databricks" }
    fn all_but(&self, table: &str, columns: &[String]) -> Option<String> {
        Some(format!("{table}.* EXCEPT ({})", columns.iter().map(|c| sql_column(c, self)).collect::<Vec<_>>().join(", ")))
    }
    fn equal_values(&self, _ty: &Type) -> &'static str {
        "{0} <=> {1}"
    }
    fn distinct_values(&self, _ty: &Type) -> &'static str {
        "NOT ({0} <=> {1})"
    }
    fn string_cast(&self, expr: &str) -> String { format!("CAST({} AS STRING)", expr) }
    fn today_relation_sql(&self) -> String {
        "(SELECT CAST(to_date(to_utc_timestamp(current_timestamp(), current_timezone())) AS STRING) AS date)".to_string()
    }
    fn now_relation_sql(&self) -> String {
        "(SELECT to_utc_timestamp(current_timestamp(), current_timezone()) AS timestamp)".to_string()
    }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // A value as ArgMin and ArgMax order it (`comparable`).
        m.insert("SynalogOrderKey", "{0}");
        m.insert("Unique", "array_sort(array_distinct({0}))");
        // A list's values in order; its distinct values, in order.
        m.insert("Sort", "array_sort({0})");
        // That of decimals is a decimal here, rounded.
        m.insert("Avg", "AVG(CAST(%s AS DOUBLE))");
        // The median, exact, between the two middle values for an even count.
        m.insert("Median", "PERCENTILE({0}, 0.5)");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "PERCENTILE({0}, {1})");
        // The most frequent value, the least of those as frequent: a fold over
        // the values in order, counting runs (`mode` picks any of a tie).
        m.insert("Mode", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE aggregate(array_sort(collect_list({0})), named_struct('c', array_sort(collect_list({0}))[0], 'r', 0, 'b', array_sort(collect_list({0}))[0], 't', 0), (synalog_a, synalog_v) -> named_struct('c', synalog_v, 'r', IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1), 'b', IF(IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1) > synalog_a.t, synalog_v, synalog_a.b), 't', GREATEST(synalog_a.t, IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1))), synalog_a -> synalog_a.b) END)");
        m.insert("DateDiffDay", "DATEDIFF(CAST({0} AS DATE), CAST({1} AS DATE))");
        // levenshtein counts characters. JaroWinkler, which Spark lacks
        // (docs/language/functions.md): a fold over the characters of the first text,
        // its state the second's matched flags then the first's matched characters.
        m.insert("Levenshtein", "levenshtein({0}, {1})");
        m.insert("JaroWinkler", concat!(
            "zip_with(array(CAST({0} AS STRING)), array(CAST({1} AS STRING)), (synalog_a, synalog_b) ",
            "-> (CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN length(synalog_a) = 0 AND ",
            "length(synalog_b) = 0 THEN CAST(1 AS DOUBLE) WHEN length(synalog_a) = 0 OR length(synalog_b) = 0 ",
            "THEN CAST(0 AS DOUBLE) ELSE transform(array(aggregate(sequence(1, length(synalog_a)), rpad('', ",
            "length(synalog_b), '0'), (synalog_s, i) -> transform(array(array_min(filter(sequence(1, ",
            "length(synalog_b)), j -> abs(i - j) <= greatest(greatest(length(synalog_a), length(synalog_b)) div 2 ",
            "- 1, 0) AND substr(synalog_s, j, 1) = '0' AND substr(synalog_b, j, 1) = substr(synalog_a, i, 1)))), ",
            "j -> (CASE WHEN j IS NULL THEN synalog_s ELSE substr(synalog_s, 1, j - 1) || '1' || ",
            "substr(synalog_s, j + 1) || substr(synalog_a, i, 1) END))[0])), synalog_s -> (CASE WHEN ",
            "(length(synalog_s) - length(synalog_b)) = 0 THEN CAST(0 AS DOUBLE) ELSE ",
            "transform(array((CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / length(synalog_a) + ",
            "CAST((length(synalog_s) - length(synalog_b)) AS DOUBLE) / length(synalog_b) + ",
            "CAST((length(synalog_s) - length(synalog_b)) - size(filter(sequence(1, length(synalog_b)), j -> ",
            "substr(synalog_s, j, 1) = '1' AND substr(synalog_b, j, 1) <> substr(synalog_s, length(synalog_b) + j ",
            "- length(replace(substr(synalog_s, 1, j), '1', '')), 1))) div 2 AS DOUBLE) / (length(synalog_s) - ",
            "length(synalog_b))) / 3), synalog_j -> (CASE WHEN synalog_j > 0.7 THEN synalog_j + (CASE WHEN ",
            "least(length(synalog_a), length(synalog_b)) >= 1 AND substr(synalog_a, 1, 1) = substr(synalog_b, 1, ",
            "1) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 2 AND ",
            "substr(synalog_a, 1, 2) = substr(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN ",
            "least(length(synalog_a), length(synalog_b)) >= 3 AND substr(synalog_a, 1, 3) = substr(synalog_b, 1, ",
            "3) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 4 AND ",
            "substr(synalog_a, 1, 4) = substr(synalog_b, 1, 4) THEN 1 ELSE 0 END) * (1 - synalog_j) / 10 ELSE ",
            "synalog_j END))[0] END))[0] END))[0]",
        ));
        // A date `{1}` days after `{0}`, as `YYYY-MM-DD`; the days from `{1}` to `{0}`.
        m.insert("DateAddDay", "CAST(DATE_ADD(CAST({0} AS DATE), {1}) AS STRING)");
        m.insert("Strpos", "INSTR({0}, {1})");
        m.insert("RegexpContains", "({0} RLIKE {1})");
        m.insert("RegexpExtract", "(CASE WHEN {0} RLIKE {1} THEN REGEXP_EXTRACT({0}, {1}, 0) END)");
        m.insert("ToString", "CAST(%s AS STRING)");
        m.insert("StringAgg", "(CASE WHEN COUNT({0}) > 0 THEN ARRAY_JOIN(COLLECT_LIST(CAST({0} AS STRING)), ',') END)");
        m.insert("Join", "ARRAY_JOIN({0}, {1})");
        // Spark's SPLIT takes a regular expression: `.` would split at every
        // character. A backslash before each character that is not a letter
        // or a digit makes the separator literal (`\E` too, unlike `\Q…\E`).
        m.insert("Split", r"SPLIT({0}, REGEXP_REPLACE({1}, '([^a-zA-Z0-9])', '\\\\$1'))");
        // Spark's CAST truncates a fraction; the other engines round it (half
        // away from zero), as ROUND does. ROUND keeps an integer as it is.
        m.insert("ToInt64", "CAST(ROUND({0}) AS BIGINT)");
        m.insert("ToFloat64", "CAST(%s AS DOUBLE)");
        m.insert("AnyValue", "ANY_VALUE(%s)");
        // `::` cast is unavailable on Spark and superfluous on Databricks; CAST
        // is portable across both.
        // A string literal takes backslash escapes here: '\\' is one backslash.
        m.insert("ILike", "(CAST({0} AS STRING) ILIKE {1} ESCAPE '\\\\')");
        m.insert("Like", "(CAST({0} AS STRING) LIKE {1} ESCAPE '\\\\')");
        m.insert("Replace", "REPLACE(CAST({0} AS STRING), {1}, {2})");
        // CONCAT concatenates arrays on Spark/Databricks; ARRAY_JOIN instead
        // stringifies an array with a delimiter (a different function).
        m.insert("ArrayConcat", "CONCAT({0}, {1})");
        // Range/Size: the BigQuery defaults (GENERATE_ARRAY/ARRAY_LENGTH) do
        // not exist on Spark SQL; `Length` (string length) inherits the default
        // LENGTH — the previous ARRAY_SIZE override broke it for strings.
        // SEQUENCE(0, -1) counts down, [0, -1]: Range(0) is empty.
        // SEQUENCE takes integers: a number of a list Spark types as doubles is one.
        m.insert("Range", "FILTER(SEQUENCE(0, CAST({0} AS BIGINT)), x -> x < {0})");
        // SIZE(null) is -1 on Spark; ARRAY_SIZE(null) is null.
        m.insert("Size", "ARRAY_SIZE(%s)");
        // ELEMENT_AT is 1-based; the default `{0}[OFFSET({1})]` is BigQuery-only.
        // A list of no rows is null, as on the other engines (COLLECT_LIST
        // gives an empty one).
        // Spark's ARRAY_AGG skips nulls: the values are collected in structs,
        // which are never null, so that a null is collected as elsewhere.
        m.insert("List", "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(COLLECT_LIST(STRUCT(%s AS v)), s -> s.v) END)");
        m.insert("Set", "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE ARRAY_SORT(ARRAY_DISTINCT(TRANSFORM(COLLECT_LIST(STRUCT(%s AS v)), s -> s.v))) END)");
        // ELEMENT_AT takes an INT index here, not a BIGINT (`ToInt64(...)`).
        m.insert("Element", "(CASE WHEN {1} < 0 THEN NULL ELSE TRY_ELEMENT_AT({0}, CAST({1} AS INT) + 1) END)");
        m.insert("Format", "FORMAT_STRING(%s)");
        m.insert("IsNull", "({0} IS NULL)");
        // `++=` array concat aggregation: BigQuery's ARRAY_CONCAT_AGG default is
        // absent on Spark SQL.
        m.insert("Agg++", "FLATTEN(COLLECT_LIST(%s))");
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // Of decimals it is a decimal here, rounded: a small quotient is 0.
        m.insert("/", "CAST(%s AS DOUBLE) / NULLIF(%s, 0)");
        m.insert("++", "CONCAT(%s, %s)");
        // ARRAY_CONTAINS(array, element): the membership operands arrive as
        // (element, array), so swap them.
        // A null in the list is no element (`!(1 in [2, null])` holds), a null
        // sought gives null: as on DuckDB.
        m.insert("in", "ARRAY_CONTAINS(FILTER({1}, x -> x IS NOT NULL), {0})");
        m
    }

    fn subscript(&self, record: &str, subscript: &str, _record_is_table: bool) -> String {
        format!("{}.{}", record, self.record_field(subscript))
    }

    fn library_program(&self) -> &'static str {
        // Spark/Databricks ARRAY_AGG (COLLECT_LIST) does not accept an
        // in-aggregate ORDER BY, so ordered aggregates are expressed by
        // collecting STRUCT(value, arg) pairs and sorting the array. `GET`
        // is null past the end, where `[0]` of no rows is an error.
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

Arrow(left, right) = arrow :-
  left == arrow.arg,
  right == arrow.value;

ArgMin(a) = SqlExpr(
  "GET(SORT_ARRAY(COLLECT_LIST(STRUCT({value} IS NULL AS missing, {score} AS value, {arg} IS NULL AS none, {key} AS key, {arg} AS arg))), 0).arg",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)});
ArgMax(a) = SqlExpr(
   "GET(SORT_ARRAY(COLLECT_LIST(STRUCT({value} IS NOT NULL AS known, {score} AS value, {arg} IS NOT NULL AS some, {key} AS key, {arg} AS arg)), false), 0).arg",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)});
ArgMaxK(a, l) = SqlExpr(
  "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(SLICE(SORT_ARRAY(COLLECT_LIST(STRUCT({value} IS NOT NULL AS known, {score} AS value, {arg} IS NOT NULL AS some, {key} AS key, {arg} AS arg)), false), 1, {lim}), s -> s.arg) END)",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l});
ArgMinK(a, l) = SqlExpr(
  "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(SLICE(SORT_ARRAY(COLLECT_LIST(STRUCT({value} IS NULL AS missing, {score} AS value, {arg} IS NULL AS none, {key} AS key, {arg} AS arg))), 1, {lim}), s -> s.arg) END)",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l});
RMatch(s, p) = SqlExpr(
  "REGEXP_LIKE({s}, {p})",
  {s: s, p: p});
RExtract(s, p, g) = SqlExpr(
  "REGEXP_SUBSTR({s}, {p}, 1, 1, 'c', {g})",
  {s: s, p: p, g: g});

Array(a) = SqlExpr(
  "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(ARRAY_SORT(COLLECT_LIST(STRUCT({arg} IS NULL AS missing, {arg} AS arg, {value} AS value))), s -> s.value) END)",
  {arg: a.arg, value: a.value});
"#
    }

    // A LATERAL subquery: Spark does not resolve a column of an earlier
    // table inside a table function of the FROM list (`explode(t.l)`).
    fn unnest_phrase(&self) -> &'static str { "LATERAL (SELECT explode({0}) AS {1}) AS pushkin" }
    fn array_phrase(&self) -> &'static str { "ARRAY(%s)" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Index }
    fn decorate_combine_rule(&self) -> bool { false }
    fn joins_subquery(&self, _hard: bool) -> bool { true }

    fn record_literal(&self, fields: &[Field]) -> String {
        let pairs: Vec<String> = fields.iter()
            .map(|(k, v, ..)| format!("{} AS {}", v, self.record_field(k))).collect();
        format!("STRUCT({})", pairs.join(", "))
    }

    fn str_literal(&self, s: &str) -> String {
        // Spark substitutes `${var}` in a statement's text before it parses
        // it, inside literals too (`"${env:HOME}"`): a dollar is `\u0024`.
        backslash_escaped_literal(s, true)
    }
}

// ---------------------------------------------------------------------------
// DuckDB
// ---------------------------------------------------------------------------

pub struct DuckDbDialect;

impl Dialect for DuckDbDialect {
    fn whole_division(&self) -> &'static str { "({0}) // NULLIF({1}, 0)" }
    fn number_of_text(&self, float: bool) -> String {
        if float { "CAST({0} AS DOUBLE)" } else { "CAST({0} AS BIGINT)" }.to_string()
    }
    fn signed(&self, sql: &str, sql_type: &str) -> String { format!("CAST({sql} AS {sql_type})") }
    fn try_cast(&self, to: CastType, sql_type: &str) -> String {
        match to {
            CastType::Int(..) => format!("TRY_CAST(CAST({{0}} AS VARCHAR) AS {sql_type})"),
            _ => format!("TRY_CAST({{0}} AS {sql_type})"),
        }
    }
    fn of_floats(&self, function: &str) -> Option<&'static str> {
        (function == "Sign").then_some("(CASE WHEN ISNAN({0}) /* NaN */ THEN {0} ELSE SIGN({0}) END)")
    }
    fn greatest_skips_nulls(&self) -> bool {
        true
    }

    fn float_literal(&self, text: &str) -> String {
        // `1.5` is a DECIMAL here, whose products overflow (DECIMAL(18)) and
        // whose sums are exact (`0.1 + 0.2 == 0.3`); the exponent form is a
        // DOUBLE, as a number with a point is on the other engines.
        if text.contains(['e', 'E']) { text.to_string() } else { format!("{}E0", text) }
    }
    fn bind_value(&self) -> &'static str { "list_transform([{0}], lambda synalog_v: {body})[1]" }
    // DuckDB rounds a DECIMAL to a constant number of digits only: a double
    // is formatted to the digits it needs, a large number built from its
    // exponent form.
    fn number_to_string(&self) -> Option<&'static str> {
        Some("list_transform([{0}], lambda synalog_v: (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(REPLACE(CAST(synalog_v AS VARCHAR), 'nan', 'NaN'), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN list_transform([CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20))], lambda synalog_t: TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS VARCHAR)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS VARCHAR))))[1] ELSE list_transform([CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))], lambda synalog_t: CAST(CASE LENGTH(CAST(ABS(synalog_t) AS VARCHAR)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS VARCHAR))[1] END))[1]")
    }
    fn name(&self) -> &'static str { "duckdb" }
    fn hides_nested_constants(&self) -> bool { true }
    fn all_but(&self, table: &str, columns: &[String]) -> Option<String> {
        Some(format!("{table}.* EXCLUDE ({})", columns.iter().map(|c| sql_column(c, self)).collect::<Vec<_>>().join(", ")))
    }
    fn int64_of_literal(&self) -> Option<&'static str> {
        Some("CAST({0} AS BIGINT)")
    }

    fn today_relation_sql(&self) -> String {
        "(SELECT strftime(current_timestamp AT TIME ZONE 'UTC', '%Y-%m-%d') AS date)".to_string()
    }
    fn now_relation_sql(&self) -> String {
        "(SELECT current_timestamp AT TIME ZONE 'UTC' AS timestamp)".to_string()
    }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // list_distinct leaves a null out.
        m.insert("Unique", "(list_sort(list_distinct({0})) || (CASE WHEN len({0}) > list_count({0}) THEN [NULL] ELSE [] END))");
        // The median, exact, between the two middle values for an even count.
        m.insert("Median", "MEDIAN({0})");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "QUANTILE_CONT({0}, {1})");
        // The most frequent value, the least of those as frequent: the counts
        // sorted explicitly (`mode` leaves a tie unspecified).
        m.insert("Mode", "list_sort(list_transform(map_entries(histogram({0})), lambda synalog_e: {'n': -CAST(synalog_e.value AS BIGINT), 'v': synalog_e.key}))[1].v");
        m.insert("RegexpContains", "regexp_matches({0}, {1})");
        m.insert("RegexpReplace", "regexp_replace({0}, {1}, {2}, 'g')");
        m.insert("RegexpExtract", "(CASE WHEN regexp_matches({0}, {1}) THEN regexp_extract({0}, {1}) END)");
        // `list_concat` takes a null list for an empty one, unlike the others.
        m.insert("ArrayConcat", "({0} || {1})");
        m.insert("Element", "(CASE WHEN {1} < 0 THEN NULL ELSE array_extract({0}, CAST({1} + 1 AS BIGINT)) END)");
        // A cast rounds a double half to even (2.5 to 2); ROUND rounds half
        // away from zero, as the other engines (2.5 to 3).
        m.insert("ToInt64", "CAST(ROUND(%s) AS BIGINT)");
        m.insert("Range", "Range({0})");
        m.insert("ValueOfUnnested", "{0}.unnested_pod");
        m.insert("Size", "LEN({0})");
        m.insert("Join", "(CASE WHEN {0} IS NOT NULL AND {1} IS NOT NULL THEN COALESCE(ARRAY_TO_STRING({0}, {1}), '') END)");
        m.insert("Count", "COUNT(DISTINCT {0})");
        m.insert("StringAgg", "GROUP_CONCAT(%s)");
        m.insert("Sort", "list_sort({0})");
        m.insert("MagicalEntangle", "(CASE WHEN {1} = 0 THEN {0} ELSE NULL END)");
        m.insert("Format", "Printf(%s)");
        m.insert("Least", "LEAST(%s)");
        m.insert("Greatest", "GREATEST(%s)");
        m.insert("ToString", "CAST(%s AS TEXT)");
        m.insert("ToFloat64", "CAST(%s AS DOUBLE)");
        m.insert("DateAddDay", "CAST(CAST({0} AS DATE) + CAST({1} AS INTEGER) AS VARCHAR)");
        m.insert("DateDiffDay", "DATE_DIFF('day', CAST({1} AS DATE), CAST({0} AS DATE))");
        // levenshtein and jaro_winkler_similarity count bytes here (`café` is 5):
        // over characters (docs/language/functions.md), a fold over the first text's
        // characters; JaroWinkler's state the second's matched flags then the first's
        // matched characters.
        // DuckDB before 2.0 folds only into the type of the list's elements: each
        // position is wrapped in that type (a list, a text) and unwrapped by name.
        // DuckDB refuses a subquery in a lambda: both texts are in the list,
        // outside every lambda.
        m.insert("Levenshtein", concat!(
            "list_transform([[{0}, {1}]], lambda synalog_t: list_transform([synalog_t[1]], lambda synalog_a: ",
            "list_transform([synalog_t[2]], lambda synalog_b: CASE WHEN synalog_a ",
            "IS NULL OR synalog_b IS NULL THEN NULL ELSE list_reduce(list_transform(range(1, length(synalog_a) + ",
            "1), lambda i: [i]), lambda synalog_p, synalog_i: list_transform([synalog_i[1]], lambda i: ",
            "list_reduce(list_transform(range(1, length(synalog_b) + 1), lambda j: [j]), lambda synalog_c, ",
            "synalog_j: list_transform([synalog_j[1]], lambda j: list_append(synalog_c, least(synalog_p[j + 1] + ",
            "1, synalog_c[j] + 1, synalog_p[j] + CASE WHEN substr(synalog_a, i, 1) = substr(synalog_b, j, 1) ",
            "THEN 0 ELSE 1 END)))[1], [i]))[1], range(0, length(synalog_b) + 1))[length(synalog_b) + 1] ",
            "END)[1])[1])[1]",
        ));
        m.insert("JaroWinkler", concat!(
            "list_transform([[{0}, {1}]], lambda synalog_t: list_transform([synalog_t[1]], lambda synalog_a: ",
            "list_transform([synalog_t[2]], lambda synalog_b: CASE WHEN synalog_a ",
            "IS NULL OR synalog_b IS NULL THEN NULL WHEN length(synalog_a) = 0 AND length(synalog_b) = 0 THEN ",
            "CAST(1 AS DOUBLE) WHEN length(synalog_a) = 0 OR length(synalog_b) = 0 THEN CAST(0 AS DOUBLE) ELSE ",
            "list_transform([list_reduce(list_transform(range(1, length(synalog_a) + 1), lambda i: CAST(i AS ",
            "VARCHAR)), lambda synalog_s, synalog_i: list_transform([CAST(synalog_i AS BIGINT)], lambda i: ",
            "list_transform([list_min(list_filter(range(1, length(synalog_b) + 1), lambda j: abs(i - j) <= ",
            "greatest(greatest(length(synalog_a), length(synalog_b)) // 2 - 1, 0) AND substr(synalog_s, j, 1) = ",
            "'0' AND substr(synalog_b, j, 1) = substr(synalog_a, i, 1)))], lambda j: CASE WHEN j IS NULL THEN ",
            "synalog_s ELSE substr(synalog_s, 1, j - 1) || '1' || substr(synalog_s, j + 1) || substr(synalog_a, ",
            "i, 1) END)[1])[1], repeat('0', length(synalog_b)))], lambda synalog_s: CASE WHEN (length(synalog_s) ",
            "- length(synalog_b)) = 0 THEN CAST(0 AS DOUBLE) ELSE list_transform([(CAST((length(synalog_s) - ",
            "length(synalog_b)) AS DOUBLE) / length(synalog_a) + CAST((length(synalog_s) - length(synalog_b)) AS ",
            "DOUBLE) / length(synalog_b) + CAST((length(synalog_s) - length(synalog_b)) - ",
            "len(list_filter(range(1, length(synalog_b) + 1), lambda j: substr(synalog_s, j, 1) = '1' AND ",
            "substr(synalog_b, j, 1) <> substr(synalog_s, length(synalog_b) + j - ",
            "length(replace(substr(synalog_s, 1, j), '1', '')), 1))) // 2 AS DOUBLE) / (length(synalog_s) - ",
            "length(synalog_b))) / 3], lambda synalog_j: CASE WHEN synalog_j > 0.7 THEN synalog_j + (CASE WHEN ",
            "least(length(synalog_a), length(synalog_b)) >= 1 AND substr(synalog_a, 1, 1) = substr(synalog_b, 1, ",
            "1) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 2 AND ",
            "substr(synalog_a, 1, 2) = substr(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN ",
            "least(length(synalog_a), length(synalog_b)) >= 3 AND substr(synalog_a, 1, 3) = substr(synalog_b, 1, ",
            "3) THEN 1 ELSE 0 END + CASE WHEN least(length(synalog_a), length(synalog_b)) >= 4 AND ",
            "substr(synalog_a, 1, 4) = substr(synalog_b, 1, 4) THEN 1 ELSE 0 END) * (1 - synalog_j) / 10 ELSE ",
            "synalog_j END)[1] END)[1] END)[1])[1])[1]",
        ));
        m.insert("Log", "LN(%s)");
        m.insert("Set", "ARRAY_AGG(DISTINCT {0} ORDER BY {0})");
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        m.insert("++", "(%s) || (%s)");
        m.insert("%", "(%s) % NULLIF(%s, 0)");
        // A null is not in an empty list, says `list_contains`: null, as elsewhere.
        m.insert("in", "(CASE WHEN {left} IS NOT NULL THEN list_contains({right}, {left}) END)");
        m
    }

    fn subscript(&self, record: &str, subscript: &str, _record_is_table: bool) -> String {
        format!("{}.{}", record, self.record_field(subscript))
    }

    fn library_program(&self) -> &'static str {
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

Arrow(left, right) = arrow :-
  left == arrow.arg,
  right == arrow.value;

ArgMin(arr) = SqlExpr(
    "argmin(struct_pack(item := {a}), ({v} IS NULL, {v}, {a} IS NULL, {a})).item", {a: arr.arg, v: arr.value});

ArgMax(arr) = SqlExpr(
    "argmax(struct_pack(item := {a}), ({v} IS NOT NULL, {v}, {a} IS NOT NULL, {a})).item", {a: arr.arg, v: arr.value});

ArgMaxK(a, l) = SqlExpr(
  "(array_agg({arg_1} order by {value_1} desc, {arg_1} desc))[1:{lim}]",
  {arg_1: a.arg, value_1: a.value, lim: l});

ArgMinK(a, l) = SqlExpr(
  "(array_agg({arg_1} order by {value_1}, {arg_1}))[1:{lim}]",
  {arg_1: a.arg, value_1: a.value, lim: l});

Array(a) = SqlExpr(
  "ARRAY_AGG({value} order by {arg})",
  {arg: a.arg, value: a.value});

RecordAsJson(r) = SqlExpr(
  "ROW_TO_JSON({r})", {r:});

Fingerprint(s) = NaturalHash(s);

Chr(x) = SqlExpr("Chr(cast({x} as integer))", {x:});
Ord(x) = SqlExpr("Ord({x})", {x:});

Num(a) = a;
Str(a) = a;

Epoch(a) = epoch :-
  epoch = SqlExpr("epoch_ns({a})", {a:}) / 1000000000,
  a ~ Time,
  epoch ~ Num;
TimeDiffSeconds(a, b) = Epoch(SqlExpr("{a} - {b}", {a:, b:}));
ToTime(a) = SqlExpr("cast({a} as timestamp)", {a:});

NaturalHash(x) = ToInt64(SqlExpr("hash(cast({x} as string)) // cast(2 as ubigint)", {x:}));

# This is unsafe to use because due to the way Logica compiles this number
# will be unique for each use of the variable, which can be a pain to debug.
# It is OK to use it as long as you undertand and are OK with the difficulty.
UnsafeToUseUniqueNumber() = SqlExpr("nextval('synalog_home.eternal_logical_sequence')", {});

# Danger is immanent to life.
UniqueNumber() = SqlExpr("nextval('synalog_home.eternal_logical_sequence')", {});

# Aggregation that concatenates list.
# Doing via SqlExpr as Logica for now prohibits list of lists.
# TODO: We should allow list of lists in DuckDB.
MergeList(e) = SqlExpr("flatten(array_agg({e}))", {e:});

# Functional predicate for toy examples of solving
# NP-complete problems.
ProverChoice(slot, options:) = options[i] :-
  i = NaturalHash("ProverChoice-" ++
                  ToString(UniqueNumber())) % Size(options);

# The models of the program's rules for `predicates` (couldbe, cantbe,
# shouldbe), given `facts`. Clingo is a function of the session that runs the plan.
Clingo(predicates, facts) = SynalogClingoWithin(predicates, facts, "");

# What a call becomes: `by` is the predicate whose rule makes it.
SynalogClingoWithin(predicates, facts, by) = models :-
  facts ~ [{predicate: Str, args: [Str]}],
  models = SqlExpr("Clingo({by}, {predicates}, {facts})", {by:, predicates:, facts:}),
  models ~ [{model_id: Num, model: [{predicate: Str, args: [Str]}]}];

ClingoFact(predicate, args) = {predicate:, args:};

ExtractClingoCall(a, b, c, d, e, f, g, h, predicate:, model_id:) = models :-
  model in models,
  model_id = model.model_id,
  entry in model.model,
  entry.predicate = predicate,
  args = entry.args,
  a = args[0], b = args[1], c = args[2], d = args[3],
  e = args[4], f = args[5], g = args[6], h = args[7];

RenderClingoModel(model, sep) = Coalesce(Join(
    List{fact.predicate ++ "(" ++ Coalesce(Join(fact.args, ", "), "") ++ ")" :- fact in model}, sep), "");

# `ISum{ id -> v :- ... }` adds v once per id. In Clingo `Sum{ v :- ... }` adds equal values once.
ISum(a) = SqlExpr("SUM({value})", {value: a.value});
"#
    }

    fn unnest_phrase(&self) -> &'static str { "(select unnest({0}) as unnested_pod) as {1}" }
    fn array_phrase(&self) -> &'static str { "[%s]" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Expr }
    fn is_postgresqlish(&self) -> bool { true }

    fn record_literal(&self, fields: &[Field]) -> String {
        let pairs: Vec<String> = fields.iter()
            .map(|(k, v, ..)| format!("{}: {}", self.record_field(k), v)).collect();
        format!("{{{}}}", pairs.join(", "))
    }

    fn regex_match_condition(&self, column_expr: &str, pattern: &str) -> String {
        // The pattern is a string literal like any other: the dialect's own
        // escapes (a backslash ends a literal on Spark and BigQuery otherwise).
        format!("regexp_matches({}, {})", column_expr, self.str_literal(pattern))
    }
}

// ---------------------------------------------------------------------------
// ClickHouse
// ---------------------------------------------------------------------------

pub struct ClickHouseDialect;

/// A step of a calculation that may be past 64 bits: the calculation, the
/// same in floats, and its operands.
pub struct Step {
    pub exact: String,
    pub float: String,
    pub operands: Vec<String>,
}

/// What the SQL of a check for an overflow holds, on any engine that has one.
pub(crate) const OVERFLOW: &str = "/* overflow */";
/// An error, `integer overflow`: SQLite has no other to raise in a query.
const OVERFLOW_SQLITE: &str = "ABS(-9223372036854775807 - 1) /* overflow */";

/// `exact`, or an error when it wrapped around: it is then 2^64 away, or a
/// multiple, from the same in floats. A decimal is not, nor a float. A whole
/// number is signed whatever it is computed from: those written out are not
/// here, and an unsigned one has no common type with a signed one.
pub(crate) fn clickhouse_checked(exact: &str, float: &str) -> String {
    clickhouse_checks(exact, [(exact, float)])
}

/// `exact`, or an error when one of its steps, each with the same in floats,
/// wrapped around.
fn clickhouse_checks<'a>(exact: &str, steps: impl IntoIterator<Item = (&'a str, &'a str)>) -> String {
    let wrapped: Vec<String> = steps.into_iter().map(|(exact, float)| {
        let exact = format!("({exact}) * toInt8(1)");
        format!("ifNull(abs(toFloat64({exact})) < 3.7e19 AND abs(toFloat64({exact}) - ({float})) > 4.6e18, 0)")
    }).collect();
    format!("((({exact}) * toInt8(1)) + throwIf({}, 'integer overflow') {OVERFLOW})", wrapped.join(" OR "))
}

impl Dialect for ClickHouseDialect {
    fn remainder_of_fractions(&self) -> Option<&'static str> {
        // `%` of decimals is that of their digits: both sides are given as
        // many, by adding a zero of the other's. By -1 as by 1, which the
        // least integer has.
        Some(
            "arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a % NULLIF(if(synalog_b = -1, -synalog_b, synalog_b), 0), \
             [({0}) + (({1}) - ({1}))], [({1}) + (({0}) - ({0}))]), 1)",
        )
    }
    fn of_decimals(&self, function: &str) -> Option<&'static str> {
        // Past 38 digits both wrap around, without an error.
        match function {
            // It is then off by more than itself.
            "*" => Some("arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a * synalog_b + throwIf(ifNull(\
             abs(toFloat64(synalog_a * synalog_b) - toFloat64(synalog_a) * toFloat64(synalog_b)) \
             > abs(toFloat64(synalog_a) * toFloat64(synalog_b)) / 2, 0), 'decimal overflow'), [{0}], [{1}]), 1)"),
            // In 256 bits it does not. Without `materialize`, the engine takes
            // the factor out of the sum, which then wraps around as well.
            "Agg+" | "Sum" => Some(
                "(SUM({0}) + throwIf(ifNull(SUM({0}) != SUM({0} * materialize(toDecimal256(1, 0))), 0), 'decimal overflow'))",
            ),
            _ => None,
        }
    }
    fn whole_division(&self) -> &'static str { "if({1} = 0, NULL, toInt64(intDiv({0}, if({1} = 0, 1, {1}))))" }
    fn typed_by_numbers(&self, ty: &Type) -> bool { holds_record(ty) }
    fn integer_literal(&self, text: &str) -> String {
        // Unsigned here: of 32 bits it still has a type with a signed one.
        match text.parse::<i64>() {
            Ok(n) if n > u32::MAX.into() => format!("toInt64({text})"),
            _ => text.to_string(),
        }
    }
    fn number_of_text(&self, float: bool) -> String {
        // `OrNull`, then the error: the cast to a Nullable gives null.
        let (read, number) = match float {
            true => ("toFloat64OrNull", "synalog_n"),
            false => ("toDecimal256OrNull", "accurateCast(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18)), 'Nullable(Int64)')"),
        };
        let digits = if float { "" } else { ", 18" };
        format!(
            "arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_n -> {number} \
             + throwIf(isNotNull(synalog_v) AND isNull(synalog_n), 'this text is not a number'), [{read}(trim(synalog_v){digits})]), 1), [{{0}}]), 1)"
        )
    }
    fn signed(&self, sql: &str, sql_type: &str) -> String {
        format!("accurateCast({sql}, {})", self.str_literal(sql_type))
    }
    fn try_cast(&self, to: CastType, sql_type: &str) -> String {
        let name = self.str_literal(sql_type);
        let decimal = |value: &str| format!(
            "arrayElement(arrayMap(synalog_n -> {value}, [toDecimal256OrNull(trim(toString({{0}})), 18)]), 1)"
        ).replace("{name}", &name);
        match to {
            CastType::Int(..) => {
                decimal("accurateCastOrNull(toInt256(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18))), {name})")
            }
            CastType::Decimal(digits, scale) => decimal(&format!(
                "if(abs(round(synalog_n, {scale})) < toInt256('1{}'), accurateCastOrNull(round(synalog_n, {scale}), {{name}}), NULL)",
                "0".repeat(digits.saturating_sub(scale) as usize)
            )),
            // February 31 is March 2 here, and a 13th month January 1970: a
            // date that is not the text's.
            CastType::Time => format!(
                "arrayElement(arrayMap(synalog_v -> arrayElement(arrayMap(synalog_d -> \
                 if(startsWith(synalog_v, toString(synalog_d)) OR startsWith(toString(synalog_d), synalog_v), synalog_d, NULL), \
                 [accurateCastOrNull(synalog_v, {name})]), 1), [replaceOne(trim(toString({{0}})), 'T', ' ')]), 1)"
            ),
            CastType::Float => format!("CAST(toFloat64OrNull(trim(toString({{0}}))) AS {sql_type})"),
            CastType::Text => format!("CAST({{0}} AS {sql_type})"),
            CastType::Other => format!("accurateCastOrNull({{0}}, {name})"),
        }
    }
    // It makes a Variant of them, which no GROUP BY nor SUM takes.
    fn in_floats(&self, ty: &Type) -> Option<&'static str> {
        match ty {
            Type::Number => Some("toFloat64({0})"),
            Type::List(inner) if **inner == Type::Number => Some(LIST_IN_FLOATS),
            _ => None,
        }
    }
    fn comparable(&self, ty: &Type, sql: &str) -> String { comparable_row(self, ty, sql) }
    fn equal_nested(&self, ty: &Type) -> Option<String> {
        // A list is equal to itself whatever it holds, but a record in it.
        holds_record(ty).then(|| match fully_known(ty) {
            true => format!("if(isNull({{0}}), NULL, {}) = if(isNull({{1}}), NULL, {})", self.comparable(ty, "{0}"), self.comparable(ty, "{1}")),
            false => EQUAL_AS_VALUES.to_string(),
        })
    }
    fn of_nested(&self, function: &str, ty: &Type, number: Option<Number>) -> Option<String> {
        let (key, of_item) = (self.comparable(ty, "synalog_x"), self.comparable(ty, "synalog_x.1"));
        // Lists of floats told apart by their values, where -0.0 is not 0.0.
        let of_floats = matches!(ty, Type::List(inner) if **inner == Type::Number) && !matches!(number, None | Some(Number::Int));
        let value = of_floats.then(|| self.of_null_lists(&self.list_with_one_zero(), &[0])).flatten().unwrap_or("{0}".to_string());
        Some(match function {
            // `has` finds no `[1]` among `[1.0]`; `=` compares them.
            "in" => "if(isNull({0}), null, arrayExists(synalog_x -> ifNull(synalog_x = {0}, 0), {1}))".to_string(),
            "Sort" => format!("arraySort(synalog_x -> {key}, {{0}})"),
            "Unique" => format!("arraySort(synalog_x -> {key}, arrayDistinct({{0}}))"),
            "Count" if matches!(ty, Type::List(_)) => format!("toInt64(length(groupUniqArrayIf(tuple({value}), isNotNull({{0}}))))"),
            "Set" => null_of_no_rows(&format!("arrayMap(synalog_x -> synalog_x.1, arraySort(synalog_x -> {of_item}, groupUniqArray(tuple({value}))))")),
            "Max" => format!("tupleElement(argMaxIf(tuple({{0}}), {}, isNotNull({{0}})), 1)", self.comparable(ty, "{0}")),
            "Min" => format!("tupleElement(argMinIf(tuple({{0}}), {}, isNotNull({{0}})), 1)", self.comparable(ty, "{0}")),
            _ => return None,
        })
    }
    fn list_with_one_zero(&self) -> String {
        format!("arrayMap(synalog_v -> {}, {{0}})", ONE_ZERO.replace("{0}", "synalog_v"))
    }
    fn zeros_apart(&self, function: &str) -> bool {
        matches!(function, "==" | "is" | "GROUP BY" | "Count" | "Set" | "Unique" | "Mode")
    }
    fn name(&self) -> &'static str { "clickhouse" }
    fn all_but(&self, table: &str, columns: &[String]) -> Option<String> {
        Some(format!("{table}.* EXCEPT ({})", columns.iter().map(|c| sql_column(c, self)).collect::<Vec<_>>().join(", ")))
    }
    fn double_type(&self) -> &'static str { "Float64" }
    fn bind_value(&self) -> &'static str { "arrayElement(arrayMap(synalog_v -> {body}, [{0}]), 1)" }
    fn nan_apart(&self) -> bool { true }
    // It sorts with the nulls, in both directions.
    fn misplaces_nan(&self, _nulls_first: bool) -> bool { true }
    fn in_with_nan(&self) -> Option<&'static str> {
        Some("if(isNull({0}), null, has({1}, {0}) OR /* NaN */ ({0} <> {0} AND arrayExists(x -> ifNull(x <> x, 0), {1})))")
    }
    fn of_floats(&self, function: &str) -> Option<&'static str> {
        match function {
            "Max" => Some("coalesce(/* NaN */ anyIf({0}, {0} <> {0}), MAX({0}))"),
            "Min" => Some("coalesce(/* NaN */ minIf({0}, {0} = {0}), MIN({0}))"),
            "Sign" => Some("if(/* NaN */ {0} <> {0}, {0}, SIGN({0}))"),
            // quantileExactInclusive leaves a NaN out.
            "Median" => Some(
                "arrayElement(arrayMap(/* NaN */ synalog_a -> if(empty(synalog_a), NULL, \
                 (arrayElement(synalog_a, intDiv(length(synalog_a) + 1, 2)) + arrayElement(synalog_a, intDiv(length(synalog_a), 2) + 1)) / 2), \
                 [arraySort(groupArray({0}))]), 1)",
            ),
            "Quantile" => Some(
                "arrayElement(arrayMap((/* NaN */ synalog_a, synalog_p) -> if(empty(synalog_a), NULL, \
                 if(synalog_p = floor(synalog_p), arrayElement(synalog_a, toUInt64(synalog_p) + 1), \
                 arrayElement(synalog_a, toUInt64(floor(synalog_p)) + 1) * (1 - synalog_p + floor(synalog_p)) \
                 + arrayElement(synalog_a, toUInt64(floor(synalog_p)) + 2) * (synalog_p - floor(synalog_p)))), \
                 [arraySort(groupArray({0}))], [(greatest(count({0}), 1) - 1) * {1}]), 1)",
            ),
            _ => extremes_of_floats(function),
        }
    }
    // Whole numbers wrap around here, silently.
    fn checks_overflow(&self) -> bool { true }
    fn checked_arithmetic(&self, exact: &str, steps: &[Step]) -> String {
        clickhouse_checks(exact, steps.iter().map(|s| (s.exact.as_str(), s.float.as_str())))
    }
    fn bind_values(&self, named: &[(&str, &str)], body: &str) -> String {
        let (names, values): (Vec<&str>, Vec<String>) = named.iter().map(|(n, v)| (*n, format!("[{v}]"))).unzip();
        format!("arrayElement(arrayMap(({}) -> {body}, {}), 1)", names.join(", "), values.join(", "))
    }
    fn string_cast(&self, expr: &str) -> String { format!("CAST({} AS String)", expr) }
    fn create_table_options(&self) -> &'static str { " ENGINE = Memory" }
    fn lasting_table_options(&self) -> &'static str { " ENGINE = MergeTree ORDER BY tuple()" }
    fn greatest_skips_nulls(&self) -> bool { true }
    fn correlated_count_may_be_null(&self) -> bool { true }
    fn negation_by_membership(&self) -> bool { true }
    fn joins_subquery(&self, _hard: bool) -> bool { true }
    fn hashed_key(&self, ty: &Type) -> Option<String> {
        matches!(ty, Type::List(_)).then(|| "ifNull(toJSONString({0}), 'null')".to_string())
    }
    // A comparison is a UInt8 here, whose text is 1 or 0.
    fn boolean_to_string(&self) -> Option<&'static str> {
        Some("(CASE WHEN {0} THEN 'true' WHEN NOT {0} THEN 'false' END)")
    }
    // ROUND takes a constant number of digits only here: a double is rounded
    // by the digits of its whole part, one case each, as on DuckDB and Spark.
    fn number_to_string(&self) -> Option<&'static str> {
        static TEMPLATE: std::sync::OnceLock<String> = std::sync::OnceLock::new();
        Some(TEMPLATE.get_or_init(|| {
            // Names `value` once (`name`) in `body`.
            let bind = |value: &str, name: &str, body: &str| format!("arrayElement(arrayMap({} -> {}, [{}]), 1)", name, body, value);
            // A decimal's text has no trailing zeros here, nor a point when
            // it is whole: only a fraction is trimmed.
            let trim = |e: &str| format!("arrayElement(arrayMap(synalog_s -> if(position(synalog_s, '.') > 0, TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM synalog_s)), synalog_s), [{}]), 1)", e);
            let fraction: String = (1..=18)
                .map(|d| format!(" WHEN {} THEN CAST(ROUND(synalog_t, {}) AS DECIMAL(38,20))", d, 15 - d))
                .collect();
            let large: String = (19..=38)
                .map(|d| format!(" WHEN {} THEN CAST(ROUND(synalog_t, {}) AS DECIMAL(38,0))", d, 15 - d))
                .collect();
            let below_one = trim("CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR)");
            let middle = bind(
                "CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20))",
                "synalog_t",
                &trim(&format!(
                    "CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS VARCHAR)){} END AS VARCHAR)",
                    fraction
                )),
            );
            // From 10^18 the double itself, whose text is in exponent form: its
            // digits past the 15th are rounded away.
            let high = bind(
                "CAST(synalog_v AS DECIMAL(38,0))",
                "synalog_t",
                &format!("CAST(CASE LENGTH(CAST(ABS(synalog_t) AS VARCHAR)){} END AS VARCHAR)", large),
            );
            let body = format!(
                "(CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' \
                 WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS DECIMAL(38,0)) AS VARCHAR) \
                 WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS VARCHAR), 'inf', 'Infinity') \
                 WHEN ABS(synalog_v) < 1 THEN {} WHEN ABS(synalog_v) < 1e18 THEN {} ELSE {} END)",
                below_one, middle, high
            );
            bind("{0}", "synalog_v", &body)
        }).as_str())
    }
    fn int64_of_literal(&self) -> Option<&'static str> { Some("CAST({0} AS Nullable(Int64))") }
    // A null list is one of a Variant of a single type (there is no
    // Nullable(Array)), which array functions do not take: `list_or_empty`.
    fn typed_array(&self, array: &str, element: &Type) -> Option<String> {
        let list = Type::List(Box::new(element.clone()));
        let ty = if array == "null" { nested_type(self, &list, None) } else { self.row_field_type(&list, None) };
        (*element != Type::Any).then(|| format!("CAST({array} AS {ty})"))
    }
    // The one array function that takes the Variant too, and gives its array.
    fn list_or_empty(&self, list: &str) -> String {
        format!("arrayConcat({list})")
    }
    fn types_lists(&self) -> bool { true }
    fn of_null_lists(&self, template: &str, lists: &[usize]) -> Option<String> {
        let names: Vec<String> = lists.iter().map(|i| format!("synalog_l{i}")).collect();
        let body = lists.iter().zip(&names).fold(template.to_string(), |body, (i, name)| {
            body.replace(&format!("{{{i}}}"), &self.list_or_empty(name))
        });
        let null = names.iter().map(|n| format!("isNull({n})")).collect::<Vec<_>>().join(" OR ");
        let given = lists.iter().map(|i| format!("[{{{i}}}]")).collect::<Vec<_>>().join(", ");
        Some(format!("arrayElement(arrayMap(({}) -> if({null}, NULL, {body}), {given}), 1)", names.join(", ")))
    }
    fn as_row_field(&self, ty: &Type, numbers: Option<&Numbers>) -> String {
        format!("CAST({} AS {})", as_nested(self, ty, numbers, "{0}"), nested_type(self, ty, numbers))
    }
    fn unnest_is_clause(&self) -> bool { true }
    fn except_distinct(&self) -> &'static str { "EXCEPT DISTINCT" }
    fn today_relation_sql(&self) -> String {
        "(SELECT toString(toDate(now('UTC'))) AS date)".to_string()
    }
    fn now_relation_sql(&self) -> String {
        "(SELECT now64(3, 'UTC') AS timestamp)".to_string()
    }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // A value as ArgMin and ArgMax order it (`comparable`).
        m.insert("SynalogOrderKey", "{0}");
        // What an aggregate gives, which holds the values of `{0}` (`numbers_of`).
        m.insert("SynalogHeld", "{1}");
        static SUM: std::sync::OnceLock<String> = std::sync::OnceLock::new();
        let sum: &'static str = SUM.get_or_init(|| clickhouse_checked("SUM({0})", "SUM(toFloat64({0}))"));
        m.insert("Agg+", sum);
        m.insert("Sum", sum);
        // These are unsigned here, which has no common type with a signed
        // integer: a Variant, which no GROUP BY takes.
        static ABS: std::sync::OnceLock<String> = std::sync::OnceLock::new();
        m.insert("Abs", ABS.get_or_init(|| clickhouse_checked("abs({0})", "abs(toFloat64({0}))")));
        m.insert("Count", "toInt64(COUNT(DISTINCT {0}))");
        m.insert("ExactCount", "toInt64(COUNT(DISTINCT {0}))");
        m.insert("Countif", "toInt64(COUNT(CASE WHEN {0} THEN 1 END))");
        m.insert("Unique", "arraySort(arrayMap(t -> t.1, arrayDistinct(arrayMap(x -> tuple(x), {0}))))");
        // A list's values in order; its distinct values, in order.
        m.insert("Sort", "arraySort({0})");
        // The median, exact, between the two middle values for an even count.
        m.insert("Median", "quantileExactInclusive(0.5)({0})");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "quantileExactInclusive({1})({0})");
        // The most frequent value, the least of those as frequent: in the values
        // in order, the first to reach the most occurrences.
        m.insert("Mode", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE arraySort(groupArray({0}))[indexOf(arrayEnumerateUniq(arraySort(groupArray({0}))), arrayMax(arrayEnumerateUniq(arraySort(groupArray({0})))))] END)");
        m.insert("DateDiffDay", "dateDiff('day', toDate({1}), toDate({0}))");
        // editDistanceUTF8 counts characters but gives the bytes of the other text
        // when one is empty. jaroWinklerSimilarity counts bytes and halves the
        // transpositions without rounding down: a fold over the first text's
        // characters (docs/language/functions.md), its state the second's matched
        // flags then the first's matched characters.
        m.insert("Levenshtein", concat!(
            "arrayElement(arrayMap((synalog_a, synalog_b) -> multiIf(synalog_a IS NULL OR ",
            "synalog_b IS NULL, NULL, synalog_a = '', lengthUTF8(synalog_b), synalog_b = '', ",
            "lengthUTF8(synalog_a), editDistanceUTF8(synalog_a, synalog_b)), [{0}], [{1}]), 1)",
        ));
        m.insert("JaroWinkler", concat!(
            "arrayElement(arrayMap((synalog_a, synalog_b) -> if(synalog_a IS NULL OR ",
            "synalog_b IS NULL, NULL, if(toInt64(lengthUTF8(assumeNotNull(synalog_a))) = 0 AND ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b))) = 0, CAST(1 AS Float64), ",
            "if(toInt64(lengthUTF8(assumeNotNull(synalog_a))) = 0 OR ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b))) = 0, CAST(0 AS Float64), ",
            "arrayElement(arrayMap(synalog_s -> if((toInt64(lengthUTF8(synalog_s)) - ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b)))) = 0, CAST(0 AS Float64), ",
            "arrayElement(arrayMap(synalog_j -> if(synalog_j > 0.7, synalog_j + ",
            "(if(least(toInt64(lengthUTF8(assumeNotNull(synalog_a))), ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b)))) >= 1 AND substringUTF8(assumeNotNull(synalog_a), 1, ",
            "1) = substringUTF8(assumeNotNull(synalog_b), 1, 1), 1, 0) + ",
            "if(least(toInt64(lengthUTF8(assumeNotNull(synalog_a))), ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b)))) >= 2 AND substringUTF8(assumeNotNull(synalog_a), 1, ",
            "2) = substringUTF8(assumeNotNull(synalog_b), 1, 2), 1, 0) + ",
            "if(least(toInt64(lengthUTF8(assumeNotNull(synalog_a))), ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b)))) >= 3 AND substringUTF8(assumeNotNull(synalog_a), 1, ",
            "3) = substringUTF8(assumeNotNull(synalog_b), 1, 3), 1, 0) + ",
            "if(least(toInt64(lengthUTF8(assumeNotNull(synalog_a))), ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b)))) >= 4 AND substringUTF8(assumeNotNull(synalog_a), 1, ",
            "4) = substringUTF8(assumeNotNull(synalog_b), 1, 4), 1, 0)) * (1 - synalog_j) / 10, synalog_j), ",
            "[(CAST((toInt64(lengthUTF8(synalog_s)) - toInt64(lengthUTF8(assumeNotNull(synalog_b)))) AS Float64) ",
            "/ toInt64(lengthUTF8(assumeNotNull(synalog_a))) + CAST((toInt64(lengthUTF8(synalog_s)) - ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b)))) AS Float64) / ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b))) + CAST((toInt64(lengthUTF8(synalog_s)) - ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b)))) - intDiv(toInt64(arrayCount(j -> ",
            "substringUTF8(synalog_s, j, 1) = '1' AND substringUTF8(assumeNotNull(synalog_b), j, 1) != ",
            "substringUTF8(synalog_s, toInt64(lengthUTF8(assumeNotNull(synalog_b))) + j - ",
            "toInt64(lengthUTF8(replaceAll(substringUTF8(synalog_s, 1, j), '1', ''))), 1), range(1, ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b))) + 1))), 2) AS Float64) / ",
            "(toInt64(lengthUTF8(synalog_s)) - toInt64(lengthUTF8(assumeNotNull(synalog_b))))) / 3]), 1)), ",
            "[arrayFold((synalog_s, i) -> arrayElement(arrayMap(j -> if(j = 0, synalog_s, ",
            "concat(substringUTF8(synalog_s, 1, j - 1), '1', substringUTF8(synalog_s, j + 1), ",
            "substringUTF8(assumeNotNull(synalog_a), i, 1))), [arrayFirst(j -> abs(i - j) <= ",
            "greatest(intDiv(greatest(toInt64(lengthUTF8(assumeNotNull(synalog_a))), ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_b)))), 2) - 1, 0) AND substringUTF8(synalog_s, j, 1) = '0' ",
            "AND substringUTF8(assumeNotNull(synalog_b), j, 1) = substringUTF8(assumeNotNull(synalog_a), i, 1), ",
            "range(1, toInt64(lengthUTF8(assumeNotNull(synalog_b))) + 1))]), 1), range(1, ",
            "toInt64(lengthUTF8(assumeNotNull(synalog_a))) + 1), repeat('0', ",
            "toUInt64(toInt64(lengthUTF8(assumeNotNull(synalog_b))))))]), 1)))), [{0}], [{1}]), 1)",
        ));
        // A date `{1}` days after `{0}`, as `YYYY-MM-DD`; the days from `{1}` to `{0}`.
        m.insert("DateAddDay", "toString(addDays(toDate({0}), {1}))");
        // A sample's variance of one value is NaN here, null elsewhere.
        m.insert("VarSamp", "(CASE WHEN COUNT({0}) > 1 THEN varSamp({0}) END)");
        m.insert("StddevSamp", "(CASE WHEN COUNT({0}) > 1 THEN stddevSamp({0}) END)");
        // Hyperbolic functions the engine lacks, from EXP and LN; tanh and
        // asinh from |x|, so that a large one neither overflows nor cancels.
        m.insert("Sinh", "((EXP({0}) - EXP(-({0}))) / 2)");
        m.insert("Cosh", "((EXP({0}) + EXP(-({0}))) / 2)");
        // ClickHouse's tanh is approximate on x86 (0.462118 for tanh(0.5)).
        m.insert("Tanh", "(SIGN({0}) * (1 - EXP(-2 * ABS({0}))) / (1 + EXP(-2 * ABS({0}))))");
        m.insert("Asinh", "(SIGN({0}) * LN(ABS({0}) + SQRT(({0}) * ({0}) + 1)))");
        m.insert("Acosh", "LN(({0}) + SQRT(({0}) * ({0}) - 1))");
        m.insert("Atanh", "(LN((1 + ({0})) / (1 - ({0}))) / 2)");
        // Typed even of a null: a column of type Nothing holds in no table.
        m.insert("ToString", "CAST(%s AS Nullable(String))");
        m.insert("ToFloat64", "CAST(%s AS Nullable(Float64))");
        // ROUND rounds half to even here: half away from zero, as elsewhere.
        m.insert("ToInt64", "CAST(sign({0}) * floor(abs({0}) + 0.5) AS Nullable(Int64))");
        m.insert("AnyValue", "any(%s)");
        m.insert("RegexpContains", "match({0}, {1})");
        m.insert("Upper", "upperUTF8(%s)");
        m.insert("Lower", "lowerUTF8(%s)");
        m.insert("Length", "toInt64(lengthUTF8(%s))");
        m.insert("Reverse", "reverseUTF8(%s)");
        m.insert("Substr", "substringUTF8(%s)");
        m.insert("Lpad", "(CASE WHEN {1} IS NULL THEN NULL ELSE leftPadUTF8({0}, toUInt64(greatest({1}, 0)), {2}) END)");
        m.insert("Rpad", "(CASE WHEN {1} IS NULL THEN NULL ELSE rightPadUTF8({0}, toUInt64(greatest({1}, 0)), {2}) END)");
        // ROUND rounds a double half to even here.
        m.insert("Round", "(sign({0}) * floor(abs({0}) + 0.5) + 0)");
        // A null's value is computed too, and an infinity fails a cast to an
        // integer: never a division by zero.
        m.insert("Div", "if({1} = 0, NULL, toInt64(trunc({0} / if({1} = 0, 1, {1}))))");
        m.insert("Strpos", "toInt64(positionUTF8({0}, {1}))");
        m.insert("Size", "toInt64(length(%s))");
        // An index past the end is the element type's default here: null.
        m.insert("Element", "(CASE WHEN {1} < 0 OR {1} >= length({0}) THEN NULL ELSE arrayElement({0}, toInt64({1}) + 1) END)");
        m.insert("Range", "arrayMap(x -> toInt64(x), range(toUInt64(greatest({0}, 0))))");
        m.insert("Join", "arrayStringConcat({0}, {1})");
        // splitByString of a nullable text fails.
        m.insert("Split", "if(isNull({0}), NULL, splitByString({1}, ifNull({0}, '')))");
        m.insert("ArrayConcat", "arrayConcat({0}, {1})");
        // groupArray skips nulls: the values are collected in tuples.
        m.insert("List", "if(count() = 0, NULL, arrayMap(t -> t.1, groupArray(tuple(%s))))");
        // In tuples: groupUniqArray leaves a null out.
        m.insert("Set", "if(count() = 0, NULL, arraySort(arrayMap(t -> t.1, groupUniqArray(tuple({0})))))");
        static MERGED: std::sync::OnceLock<String> = std::sync::OnceLock::new();
        m.insert("Agg++", MERGED.get_or_init(|| {
            format!("if(count({{0}}) = 0, NULL, arrayFlatten(groupArray({})))", ClickHouseDialect.list_or_empty("{0}"))
        }));
        m.insert("StringAgg", "(CASE WHEN count({0}) > 0 THEN arrayStringConcat(groupArray(toString({0})), ',') END)");
        // On x86 ClickHouse computes log and exp with FastOps, which is off
        // in the ninth digit (exp(log(1000000)) is 1000000.000213). log2,
        // sinh and cosh are libm's, as on the other engines: e^x is
        // sinh x + cosh x, its reciprocal for a negative x (no cancellation).
        m.insert("Log", "(log2({0}) * 0.6931471805599453)");
        m.insert("Exp", "if({0} >= 0, sinh({0}) + cosh({0}), 1 / (sinh(-{0}) + cosh(-{0})))");
        m.insert("Format", "printf(%s)");
        // LIKE has no ESCAPE clause here: a backslash escapes already.
        m.insert("Like", "({0} LIKE {1})");
        m.insert("ILike", "({0} ILIKE {1})");
        m.insert("RegexpExtract", "(CASE WHEN match({0}, {1}) THEN extract({0}, {1}) END)");
        m.insert("RegexpReplace", "replaceRegexpAll({0}, {1}, {2})");
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // In floats: a decimal divided keeps its scale here (10.25 / 2 is 5.12).
        m.insert("/", "toFloat64({0}) / NULLIF({1}, 0)");
        // By -1, `%` of the least integer is an error. Of fractions:
        // `remainder_of_fractions`.
        m.insert("%", "moduloOrNull({0}, {1})");
        m.insert("++", "concat(%s, %s)");
        // A null in the list is no element (`!(1 in [2, null])` holds), a null
        // sought gives null: as on DuckDB.
        m.insert("in", "if(isNull({0}), null, has({1}, {0}))");
        m
    }

    fn subscript(&self, record: &str, subscript: &str, record_is_table: bool) -> String {
        if record_is_table {
            format!("{}.{}", record, self.record_field(subscript))
        } else {
            format!("tupleElement({}, {})", record, self.str_literal(subscript))
        }
    }

    fn library_program(&self) -> &'static str {
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

# A NaN is not ordered here: whether the value is one comes first.
ArgMin(a) = SynalogHeld(a.arg, SqlExpr("tupleElement(argMin(tuple({arg}), (isNull({value}), ifNull({score} <> {score}, 0), if(ifNull({score} <> {score}, 0), NULL, {score}), isNull({arg}), {key})), 1)", {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)}));

ArgMax(a) = SynalogHeld(a.arg, SqlExpr("tupleElement(argMax(tuple({arg}), (isNotNull({value}), ifNull({score} <> {score}, 0), if(ifNull({score} <> {score}, 0), NULL, {score}), isNotNull({arg}), {key})), 1)", {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)}));

ArgMaxK(a, l) = SynalogHeld(a.arg, SqlExpr(
  "if(count() = 0, NULL, arraySlice(arrayMap(t -> t.4, arrayReverseSort(groupArray(tuple({score} <> {score}, if({score} <> {score}, defaultValueOfArgumentType({score}), {score}), {key}, {arg})))), 1, {lim}))",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l}));

ArgMinK(a, l) = SynalogHeld(a.arg, SqlExpr(
  "if(count() = 0, NULL, arraySlice(arrayMap(t -> t.4, arraySort(groupArray(tuple({score} <> {score}, if({score} <> {score}, defaultValueOfArgumentType({score}), {score}), {key}, {arg})))), 1, {lim}))",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value), lim: l}));

Array(a) = SynalogHeld(a.value, SqlExpr(
  "if(count() = 0, NULL, arrayMap(t -> t.2, arraySort(t -> t.1, groupArray(tuple({key}, {value})))))",
  {arg: a.arg, value: a.value, key: SynalogOrderKey(a.arg), score: SynalogOrderKey(a.value)}));
"#
    }

    fn unnest_phrase(&self) -> &'static str { "ARRAY JOIN {0} AS {1}" }
    fn array_phrase(&self) -> &'static str { "[%s]" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Index }
    fn decorate_combine_rule(&self) -> bool { false }

    fn scalar_sql_type(&self, ty: &Type) -> String {
        match ty {
            Type::Number => "Nullable(Float64)".to_string(),
            Type::Bool => "Nullable(Bool)".to_string(),
            Type::List(inner) => format!("Array({})", nested_type(self, inner, None)),
            _ => "Nullable(String)".to_string(),
        }
    }

    fn row_field_type(&self, ty: &Type, numbers: Option<&Numbers>) -> String {
        match ty {
            Type::Number if numbers == Some(&Numbers::Of(Number::Int)) => "Nullable(Int64)".to_string(),
            Type::List(inner) => format!("Array({})", nested_type(self, inner, numbers)),
            Type::Record { fields, .. } => {
                let mut items: Vec<(&String, &Type)> = fields.iter().collect();
                items.sort_by(|a, b| a.0.cmp(b.0));
                let parts: Vec<String> = items
                    .iter()
                    .map(|(k, t)| format!("{} {}", self.record_field(k), nested_type(self, t, numbers.and_then(|n| n.field(k)))))
                    .collect();
                format!("Tuple({})", parts.join(", "))
            }
            _ => self.scalar_sql_type(ty),
        }
    }

    fn record_literal(&self, fields: &[Field]) -> String {
        // A named tuple: the values cast to a tuple type of the fields,
        // sorted, as `row_field_type` writes a nested record's.
        let mut fs: Vec<Field> = fields.to_vec();
        fs.sort_by(|a, b| a.0.cmp(b.0));
        let vals: Vec<String> = fs.iter().map(|t| as_nested(self, t.2, t.3, t.1)).collect();
        let types: Vec<String> = fs
            .iter()
            .map(|t| format!("{} {}", self.record_field(t.0), nested_type(self, t.2, t.3)))
            .collect();
        format!("CAST(tuple({}) AS Tuple({}))", vals.join(", "), types.join(", "))
    }

    fn regex_match_condition(&self, column_expr: &str, pattern: &str) -> String {
        format!("match({}, {})", column_expr, self.str_literal(pattern))
    }

    // `'...'` takes backslash escapes here: the body of PostgreSQL's escape
    // string `E'...'`, which Verus proves that lexer reads back as `s` (`\\`
    // a backslash, `''` a quote), the prefix dropped.
    fn str_literal(&self, s: &str) -> String {
        let literal = quoted(s, synalog_verified::quote::postgres);
        literal.strip_prefix('E').map(str::to_string).unwrap_or(literal)
    }
}


// ---------------------------------------------------------------------------
// MySQL
// ---------------------------------------------------------------------------

/// MySQL 8.4 (the LTS release) or later. Its session reads standard SQL
/// (`Annotations::preamble`): `"` quotes an identifier, `||` concatenates, a
/// backslash is a character in a string. MySQL has no arrays nor records: a
/// list is a JSON array, a record a JSON object, as on SQLite, and a value
/// read out of one is cast to its type (`json_scalar`).
pub struct MySqlDialect;

/// The text key of `{v}`, a number, a text or a boolean in JSON: keys compare
/// as the values do, and none starts another. A number is its class and its
/// digits: fixed ones within 1e-30 and 1e34, else its exponent and mantissa.
fn mysql_scalar_key(v: &str) -> String {
    let kind = format!("JSON_TYPE({v}) COLLATE utf8mb4_0900_bin");
    let text = format!("CAST({v} AS CHAR) COLLATE utf8mb4_0900_bin");
    let fixed = format!("LPAD(CAST({text} AS DECIMAL(65,30)) + CAST(1e34 AS DECIMAL(65,30)), 66, '0')");
    let mantissa = format!("LPAD(CAST(SUBSTRING_INDEX({text}, 'e', 1) AS DECIMAL(20,18)) + 10, 21, '0')");
    let exponent = format!("CAST(SUBSTRING_INDEX({text}, 'e', -1) AS SIGNED)");
    format!(
        "CASE WHEN {kind} = 'BOOLEAN' THEN {text} \
         WHEN {kind} NOT IN ('INTEGER', 'UNSIGNED INTEGER', 'DOUBLE', 'DECIMAL') THEN CONCAT(HEX(JSON_UNQUOTE({v})), ' ') \
         WHEN {text} LIKE '-%e-%' THEN CONCAT('2', {fixed}, '0', LPAD(-{exponent}, 3, '0'), {mantissa}) \
         WHEN {text} LIKE '%e-%' THEN CONCAT('2', {fixed}, '2', LPAD(999 + {exponent}, 3, '0'), {mantissa}) \
         WHEN {text} LIKE '-%e%' THEN CONCAT('1', LPAD(999 - {exponent}, 3, '0'), {mantissa}) \
         WHEN {text} LIKE '%e%' THEN CONCAT('3', LPAD({exponent}, 3, '0'), {mantissa}) \
         ELSE CONCAT('2', {fixed}, '1') END"
    )
}

/// The type of a list's element or a record's field: a list or a record in it
/// may be null.
fn nested_type(dialect: &ClickHouseDialect, ty: &Type, numbers: Option<&Numbers>) -> String {
    let own = dialect.row_field_type(ty, numbers);
    match ty {
        Type::List(_) => format!("Variant({own})"),
        Type::Record { .. } => format!("Nullable({own})"),
        _ => own,
    }
}

/// `sql`, of type `ty`, ready for a cast to `nested_type`: a cast to a Variant
/// takes a value of its very type only, so lists are cast one by one.
fn as_nested(dialect: &ClickHouseDialect, ty: &Type, numbers: Option<&Numbers>, sql: &str) -> String {
    match ty {
        _ if sql == "null" => sql.to_string(),
        // Named, as it is read several times: an aggregate's type is no constant
        // there, and casts in casts would double the query each.
        _ if (matches!(ty, Type::List(_)) || holds_list(ty)) && !sql.chars().all(|c| c.is_alphanumeric() || c == '_') => {
            format!("arrayElement(arrayMap(synalog_c -> {}, [{sql}]), 1)", as_nested(dialect, ty, numbers, "synalog_c"))
        }
        Type::List(inner) => {
            let element = format!("synalog_e{}", sql.matches("synalog_e").count());
            let list = match holds_list(ty) {
                true => format!("arrayMap({element} -> {}, {})", as_nested(dialect, inner, numbers, &element), dialect.list_or_empty(sql)),
                false => format!("ifNull({sql}, [])"),
            };
            format!("if(isNull({sql}), NULL, CAST({list} AS {}))", dialect.row_field_type(ty, numbers))
        }
        Type::Record { .. } if holds_list(ty) => {
            let values: Vec<String> = fields_in_order(ty).iter().map(|(f, t)| {
                as_nested(dialect, t, numbers.and_then(|n| n.field(f)), &dialect.subscript(sql, f, false))
            }).collect();
            format!("if(isNull({sql}), NULL, CAST(tuple({}) AS {}))", values.join(", "), dialect.row_field_type(ty, numbers))
        }
        _ => sql.to_string(),
    }
}

impl Dialect for MySqlDialect {
    fn whole_division(&self) -> &'static str { "({0}) DIV NULLIF({1}, 0)" }
    fn number_of_text(&self, float: bool) -> String {
        // CAST reads what it can of any text ('12abc' is 12), and keeps the
        // largest integer of a larger one. UUID_TO_BIN is what fails in a query,
        // and shows the text.
        let (number, fits) = match float {
            true => ("CAST(synalog_v AS DOUBLE)", ""),
            false => ("CAST(ROUND(CAST(synalog_v AS DECIMAL(65,30))) AS SIGNED)",
                " AND ROUND(CAST(synalog_v AS DECIMAL(65,30))) BETWEEN -9223372036854775808 AND 9223372036854775807"),
        };
        format!(
            "(SELECT CASE WHEN synalog_v IS NULL THEN NULL \
             WHEN synalog_v REGEXP '{NUMBER_PATTERN}'{fits} THEN {number} \
             ELSE LENGTH(UUID_TO_BIN(CONCAT('not a number: ', synalog_v))) END \
             FROM (SELECT {{0}} AS synalog_v) AS synalog_m)"
        )
    }
    // CAST AS SIGNED wraps around past 2^63; a negation fails.
    fn signed(&self, sql: &str, _sql_type: &str) -> String { format!("(-(-{sql}))") }
    fn try_cast(&self, to: CastType, sql_type: &str) -> String {
        let number = |fits: String, value: String| format!(
            "(SELECT CASE WHEN synalog_v REGEXP '{NUMBER_PATTERN}'{fits} THEN {value} END FROM (SELECT CAST({{0}} AS CHAR) AS synalog_v) AS synalog_m)"
        );
        let decimal = "CAST(synalog_v AS DECIMAL(65,30))";
        match to {
            CastType::Int(least, most) => {
                number(format!(" AND ROUND({decimal}) BETWEEN {least} AND {most}"), format!("CAST(ROUND({decimal}) AS SIGNED)"))
            }
            // Past its digits it is the largest there is, not an error.
            CastType::Decimal(digits, scale) => number(
                format!(" AND ABS(ROUND({decimal}, {scale})) < 1e{}", digits.saturating_sub(scale)),
                format!("CAST(synalog_v AS DECIMAL({digits}, {scale}))"),
            ),
            CastType::Float => number(String::new(), "CAST(synalog_v AS DOUBLE)".to_string()),
            CastType::Text => "CAST({0} AS CHAR)".to_string(),
            // Null already of a text that is no date.
            CastType::Time | CastType::Other => format!("CAST({{0}} AS {sql_type})"),
        }
    }
    fn picked(&self, ty: &Type, number: Option<Number>) -> String {
        // A number that may be whole stays in JSON, which keeps its digits.
        match ty {
            Type::Any | Type::Atomic => None,
            Type::Number if number.is_none() => None,
            _ => self.json_scalar("{0}", ty, number),
        }.unwrap_or_else(|| "NULLIF({0}, CAST('null' AS JSON))".to_string())
    }
    // It orders JSON by its length, and none that holds a null: a text key.
    fn comparable(&self, ty: &Type, sql: &str) -> String {
        let table = format!("synalog_t{}", sql.matches("synalog_t").count());
        let v = format!("{table}.v");
        let element = |ty: &Type| {
            let key = if is_nested(ty) { self.comparable(ty, &v) } else { mysql_scalar_key(&v) };
            format!("CASE WHEN {v} IS NULL THEN '9' ELSE CONCAT('5', {key}) END")
        };
        match ty {
            Type::List(inner) => format!(
                "(SELECT CONCAT(COALESCE(GROUP_CONCAT({} ORDER BY {table}.n SEPARATOR ''), ''), '0') \
                 FROM JSON_TABLE(JSON_ARRAY({sql}), '$[0][*]' COLUMNS (n FOR ORDINALITY, v JSON PATH '$')) AS {table})",
                element(inner)
            ),
            // Whole: it may hold fields the program does not name.
            Type::Record { is_opened: true, .. } => format!("CONCAT(HEX(CAST({sql} AS CHAR)), ' ')"),
            Type::Record { .. } => {
                let keys: Vec<String> = fields_in_order(ty).iter()
                    .map(|(f, t)| format!(
                        "(SELECT {} FROM JSON_TABLE(JSON_ARRAY({}), '$[*]' COLUMNS (v JSON PATH '$')) AS {table})",
                        element(t), self.subscript(sql, f, false)
                    ))
                    .collect();
                format!("CONCAT({})", keys.join(", "))
            }
            _ => sql.to_string(),
        }
    }
    fn library_helper(&self, function: &str, ty: &Type) -> Option<String> {
        let direction = if function == "SynalogDescending" { "DESC" } else { "ASC" };
        is_nested(ty).then(|| format!("{{0}} IS NULL ASC, {} {direction}", self.comparable(ty, "{0}")))
    }
    fn of_nested(&self, function: &str, ty: &Type, _number: Option<Number>) -> Option<String> {
        let list = match function {
            "Max" | "Min" => {
                let direction = if function == "Max" { "DESC" } else { "ASC" };
                return Some(format!(
                    "NULLIF(JSON_EXTRACT(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST({{0}} AS CHAR), 'null') \
                     ORDER BY {{0}} IS NULL ASC, {} {direction} SEPARATOR ','), ']') AS JSON), '$[0]'), CAST('null' AS JSON))",
                    self.comparable(ty, "{0}")
                ));
            }
            "Set" => "JSON_ARRAYAGG({0})",
            "Sort" | "Unique" => "{0}",
            _ => return None,
        };
        let items = format!(
            "(SELECT synalog_v.v, {} AS k FROM (SELECT {list} AS a) AS synalog_a, \
             JSON_TABLE(synalog_a.a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_v) AS synalog_i",
            self.comparable(ty, "synalog_v.v")
        );
        let (value, once) = if function == "Sort" { ("synalog_i.v", "") } else { ("ANY_VALUE(synalog_i.v)", " GROUP BY synalog_i.v IS NULL, synalog_i.k") };
        let known = if function == "Set" { "COUNT(*) = 0" } else { "{0} IS NULL" };
        Some(format!(
            "(CASE WHEN {known} THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_q.v AS CHAR), 'null') \
             ORDER BY synalog_q.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT {value} AS v, \
             ROW_NUMBER() OVER (ORDER BY synalog_i.v IS NULL, synalog_i.k) AS n FROM {items}{once}) AS synalog_q) END)"
        ))
    }
    fn zeros_apart(&self, function: &str) -> bool { matches!(function, "Mode") }
    fn name(&self) -> &'static str { "mysql" }
    fn double_type(&self) -> &'static str { "DOUBLE" }
    fn string_cast(&self, expr: &str) -> String { format!("CAST({} AS CHAR)", expr) }
    // A number written with a point is a DECIMAL here: an exponent makes it
    // a double, as elsewhere.
    fn float_literal(&self, text: &str) -> String {
        if text.contains(['e', 'E']) { text.to_string() } else { format!("{}e0", text) }
    }
    fn nulls_first_by_default(&self, descending: bool) -> bool { !descending }
    fn has_nulls_order(&self) -> bool { false }
    fn cast_type<'n>(&self, name: &'n str) -> std::borrow::Cow<'n, str> {
        let standard = match name.to_ascii_uppercase().as_str() {
            "INTEGER" | "INT" | "BIGINT" | "SMALLINT" | "TINYINT" | "INT64" | "BOOLEAN" | "BOOL" => "SIGNED",
            "TEXT" | "VARCHAR" | "STRING" => "CHAR",
            "FLOAT" | "REAL" | "FLOAT64" | "DOUBLE PRECISION" => "DOUBLE",
            _ => return std::borrow::Cow::Borrowed(name),
        };
        std::borrow::Cow::Borrowed(standard)
    }
    fn reserves(&self, name: &str) -> bool {
        MYSQL_RESERVED.iter().any(|w| w.eq_ignore_ascii_case(name))
    }
    fn order_by_reads_tables(&self) -> bool { true }
    fn equal_values(&self, _ty: &Type) -> &'static str { "{0} <=> {1}" }
    fn distinct_values(&self, _ty: &Type) -> &'static str { "NOT ({0} <=> {1})" }
    fn greatest_skips_nulls(&self) -> bool { false }
    fn format_uses_concat(&self) -> bool { true }
    // LENGTH counts bytes here.
    fn format_types(&self) -> (&'static str, &'static str, &'static str) {
        ("SIGNED", "CHAR", "CHAR_LENGTH")
    }
    // A comparison is an integer here, whose text is 1 or 0.
    fn boolean_to_string(&self) -> Option<&'static str> {
        Some("(CASE WHEN {0} THEN 'true' WHEN NOT {0} THEN 'false' END)")
    }
    fn int64_of_literal(&self) -> Option<&'static str> { Some("CAST({0} AS SIGNED)") }
    // The number's shortest text (a double's CAST AS CHAR) read as a
    // DECIMAL, rounded to 15 significant digits, as on BigQuery.
    fn number_to_string(&self) -> Option<&'static str> {
        static TEMPLATE: std::sync::OnceLock<String> = std::sync::OnceLock::new();
        Some(TEMPLATE.get_or_init(|| {
            let decimal = "CAST(CAST(synalog_v AS CHAR) AS DECIMAL(65,26))";
            let trim = |e: &str| format!(
                "(SELECT CASE WHEN LOCATE('.', synalog_s) > 0 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM synalog_s)) ELSE synalog_s END FROM (SELECT {} AS synalog_s) AS synalog_m)",
                e
            );
            let below_one = trim(&format!("CAST(ROUND({}, 15) AS CHAR)", decimal));
            let other = trim(&format!(
                "CAST(ROUND({0}, 15 - LENGTH(CAST(FLOOR(ABS({0})) AS CHAR))) AS CHAR)",
                decimal
            ));
            format!(
                "(SELECT CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' \
                 WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS SIGNED) AS CHAR) \
                 WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS CHAR) \
                 WHEN ABS(synalog_v) < 1 THEN {} ELSE {} END FROM (SELECT {{0}} AS synalog_v) AS synalog_n)",
                below_one, other
            )
        }).as_str())
    }
    fn except_distinct(&self) -> &'static str { "EXCEPT" }
    fn today_relation_sql(&self) -> String {
        "(SELECT CAST(UTC_DATE() AS CHAR) AS date)".to_string()
    }
    fn now_relation_sql(&self) -> String {
        "(SELECT UTC_TIMESTAMP(3) AS timestamp)".to_string()
    }

    fn json_scalar(&self, json: &str, ty: &Type, number: Option<Number>) -> Option<String> {
        match ty {
            // A double does not keep every whole number; one past 64 bits stops.
            Type::Number if number == Some(Number::Int) => Some(format!("JSON_VALUE({}, '$' RETURNING SIGNED ERROR ON ERROR)", json)),
            Type::Number => Some(format!("JSON_VALUE({}, '$' RETURNING DOUBLE)", json)),
            // JSON's null is no text: NULLIF makes it SQL's.
            // In the session's collation: JSON's (utf8mb4_bin) ignores
            // trailing spaces.
            Type::String => Some(format!("(JSON_UNQUOTE(NULLIF({}, CAST('null' AS JSON))) COLLATE utf8mb4_0900_bin)", json)),
            // JSON's true or false, or a comparison's 1 or 0 (a boolean is
            // an integer here).
            Type::Bool => Some(format!(
                "(CASE WHEN {0} = CAST('true' AS JSON) THEN TRUE WHEN {0} = CAST('false' AS JSON) THEN FALSE ELSE JSON_VALUE({0}, '$' RETURNING SIGNED) <> 0 END)",
                json
            )),
            // JSON's null is SQL's: a null list has no size.
            Type::List(_) | Type::Record { .. } => Some(format!("NULLIF({}, CAST('null' AS JSON))", json)),
            _ => None,
        }
    }

    fn built_in_functions(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        m.insert("MagicalEntangle", "(CASE WHEN {1} = 0 THEN {0} ELSE NULL END)");
        // The order of a value for ArgMin and ArgMax, a null last. COALESCE:
        // a number is no column's place (`ORDER BY 1`).
        m.insert("SynalogAscending", "COALESCE({0}) IS NULL ASC, COALESCE({0}) ASC");
        m.insert("SynalogDescending", "COALESCE({0}) DESC");
        // A date `{1}` days after `{0}`, as `YYYY-MM-DD`; the days from `{1}` to `{0}`.
        m.insert("DateAddDay", "DATE_FORMAT(DATE_ADD(CAST({0} AS DATE), INTERVAL {1} DAY), '%Y-%m-%d')");
        // Hyperbolic functions the engine lacks, from EXP and LN; tanh and
        // asinh from |x|, so that a large one neither overflows nor cancels.
        m.insert("Sinh", "((EXP({0}) - EXP(-({0}))) / 2)");
        m.insert("Cosh", "((EXP({0}) + EXP(-({0}))) / 2)");
        m.insert("Tanh", "(SIGN({0}) * (1 - EXP(-2 * ABS({0}))) / (1 + EXP(-2 * ABS({0}))))");
        m.insert("Asinh", "(SIGN({0}) * LN(ABS({0}) + SQRT(({0}) * ({0}) + 1)))");
        m.insert("Acosh", "LN(({0}) + SQRT(({0}) * ({0}) - 1))");
        m.insert("Atanh", "(LN((1 + ({0})) / (1 - ({0}))) / 2)");
        m.insert("ToString", "CAST(%s AS CHAR)");
        m.insert("ToFloat64", "CAST(%s AS DOUBLE)");
        // Half away from zero, as elsewhere.
        m.insert("ToInt64", "CAST(SIGN({0}) * FLOOR(ABS({0}) + 0.5) AS SIGNED)");
        m.insert("Round", "(SIGN({0}) * FLOOR(ABS({0}) + 0.5))");
        m.insert("Div", "CAST((CASE WHEN (({0}) < 0) <> (({1}) < 0) THEN CEIL(CAST({0} AS DOUBLE) / NULLIF({1}, 0)) ELSE FLOOR(CAST({0} AS DOUBLE) / NULLIF({1}, 0)) END) AS SIGNED)");
        // LENGTH counts bytes here.
        m.insert("Length", "CHAR_LENGTH(%s)");
        m.insert("StartsWith", "(SUBSTR({0}, 1, CHAR_LENGTH({1})) = {1})");
        m.insert("EndsWith", "(CHAR_LENGTH({1}) <= CHAR_LENGTH({0}) AND SUBSTR({0}, CHAR_LENGTH({0}) - CHAR_LENGTH({1}) + 1, CHAR_LENGTH({1})) = {1})");
        m.insert("Strpos", "LOCATE({1}, {0})");
        m.insert("Log", "LN(%s)");
        m.insert("DateDiffDay", "DATEDIFF({0}, {1})");
        // Levenshtein and JaroWinkler over characters (docs/language/functions.md),
        // which MySQL lacks: a recursion over the cells of the two texts' grid
        // (as deep as the texts: the preamble lifts cte_max_recursion_depth), the
        // characters compared as themselves, whatever the column's collation.
        m.insert("Levenshtein", concat!(
            "(SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 THEN synalog_m ",
            "WHEN synalog_m = 0 THEN synalog_n ELSE (WITH RECURSIVE synalog_l(i, j, r, d) AS (SELECT 1, 1, ",
            "CAST(CONCAT('[', REPEAT('0,', synalog_m), '0]') AS JSON), 0 UNION ALL SELECT CASE WHEN j = synalog_m ",
            "THEN i + 1 ELSE i END, j % synalog_m + 1, JSON_SET(r, CONCAT('$[', j, ']'), LEAST(CASE WHEN i = 1 ",
            "THEN j ELSE JSON_EXTRACT(r, CONCAT('$[', j, ']')) END + 1, CASE WHEN j = 1 THEN i ELSE ",
            "JSON_EXTRACT(r, CONCAT('$[', j - 1, ']')) END + 1, CASE WHEN j = 1 THEN i - 1 ELSE d END + CASE WHEN ",
            "SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN 0 ELSE 1 END)), CASE WHEN i = 1 THEN j ELSE ",
            "JSON_EXTRACT(r, CONCAT('$[', j, ']')) END FROM synalog_l WHERE i <= synalog_n) SELECT ",
            "CAST(JSON_EXTRACT(r, CONCAT('$[', synalog_m, ']')) AS SIGNED) FROM synalog_l WHERE i > synalog_n) ",
            "END FROM (SELECT synalog_a, synalog_b, CHAR_LENGTH(synalog_a) AS synalog_n, CHAR_LENGTH(synalog_b) ",
            "AS synalog_m FROM (SELECT CONVERT({0} USING utf8mb4) COLLATE utf8mb4_0900_bin AS synalog_a, ",
            "CONVERT({1} USING utf8mb4) COLLATE utf8mb4_0900_bin AS synalog_b) AS synalog_s) AS synalog_t)",
        ));
        m.insert("JaroWinkler", concat!(
            "(SELECT CASE WHEN synalog_a IS NULL OR synalog_b IS NULL THEN NULL WHEN synalog_n = 0 AND synalog_m ",
            "= 0 THEN CAST(1 AS DOUBLE) WHEN synalog_n = 0 OR synalog_m = 0 THEN CAST(0 AS DOUBLE) ELSE (WITH ",
            "RECURSIVE synalog_w(i, j, s, h, x) AS (SELECT 1, 1, CONCAT(REPEAT('0', synalog_m), SUBSTR(synalog_a, ",
            "1, 0)), 0, 0 UNION ALL SELECT CASE WHEN j = synalog_m THEN i + 1 ELSE i END, j % synalog_m + 1, CASE ",
            "WHEN i <= synalog_n AND h = 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND ",
            "SUBSTR(synalog_a, i, 1) = SUBSTR(synalog_b, j, 1) THEN CONCAT(SUBSTR(s, 1, j - 1), '1', SUBSTR(s, j ",
            "+ 1), SUBSTR(synalog_a, i, 1)) ELSE s END, CASE WHEN j = synalog_m THEN 0 WHEN i <= synalog_n AND h ",
            "= 0 AND ABS(i - j) <= synalog_r AND SUBSTR(s, j, 1) = '0' AND SUBSTR(synalog_a, i, 1) = ",
            "SUBSTR(synalog_b, j, 1) THEN 1 ELSE h END, x + CASE WHEN i > synalog_n AND SUBSTR(s, j, 1) = '1' AND ",
            "SUBSTR(synalog_b, j, 1) <> SUBSTR(s, synalog_m + j - CHAR_LENGTH(REPLACE(SUBSTR(s, 1, j), '1', '')), ",
            "1) THEN 1 ELSE 0 END FROM synalog_w WHERE i <= synalog_n + 1) SELECT CASE WHEN synalog_c = 0 THEN ",
            "CAST(0 AS DOUBLE) WHEN synalog_j > 0.7 THEN synalog_j + synalog_p * (1 - synalog_j) / 10 ELSE ",
            "synalog_j END FROM (SELECT synalog_c, (CAST(synalog_c AS DOUBLE) / synalog_n + CAST(synalog_c AS ",
            "DOUBLE) / synalog_m + CAST(synalog_c - x DIV 2 AS DOUBLE) / synalog_c) / 3 AS synalog_j FROM (SELECT ",
            "CHAR_LENGTH(s) - synalog_m AS synalog_c, x FROM synalog_w WHERE i > synalog_n + 1) AS synalog_e) AS ",
            "synalog_f) END FROM (SELECT synalog_a, synalog_b, synalog_n, synalog_m, GREATEST(GREATEST(synalog_n, ",
            "synalog_m) DIV 2 - 1, 0) AS synalog_r, CASE WHEN LEAST(synalog_n, synalog_m) >= 1 AND ",
            "SUBSTR(synalog_a, 1, 1) = SUBSTR(synalog_b, 1, 1) THEN 1 ELSE 0 END + CASE WHEN LEAST(synalog_n, ",
            "synalog_m) >= 2 AND SUBSTR(synalog_a, 1, 2) = SUBSTR(synalog_b, 1, 2) THEN 1 ELSE 0 END + CASE WHEN ",
            "LEAST(synalog_n, synalog_m) >= 3 AND SUBSTR(synalog_a, 1, 3) = SUBSTR(synalog_b, 1, 3) THEN 1 ELSE 0 ",
            "END + CASE WHEN LEAST(synalog_n, synalog_m) >= 4 AND SUBSTR(synalog_a, 1, 4) = SUBSTR(synalog_b, 1, ",
            "4) THEN 1 ELSE 0 END AS synalog_p FROM (SELECT synalog_a, synalog_b, CHAR_LENGTH(synalog_a) AS ",
            "synalog_n, CHAR_LENGTH(synalog_b) AS synalog_m FROM (SELECT CONVERT({0} USING utf8mb4) COLLATE ",
            "utf8mb4_0900_bin AS synalog_a, CONVERT({1} USING utf8mb4) COLLATE utf8mb4_0900_bin AS synalog_b) AS ",
            "synalog_s) AS synalog_t) AS synalog_u)",
        ));
        m.insert("AnyValue", "ANY_VALUE(%s)");
        m.insert("RegexpExtract", "REGEXP_SUBSTR({0}, {1})");
        m.insert("StringAgg", "GROUP_CONCAT(CAST({0} AS CHAR) SEPARATOR ',')");
        // Lists are JSON arrays.
        m.insert("Size", "JSON_LENGTH(%s)");
        m.insert("Element", "(CASE WHEN {1} < 0 THEN NULL ELSE JSON_EXTRACT({0}, CONCAT('$[', {1}, ']')) END)");
        m.insert("ValueOfUnnested", "{0}.value");
        m.insert("List", "JSON_ARRAYAGG(%s)");
        m.insert("Array", "JSON_ARRAYAGG(%s)");
        // Distinct, in order: the values' JSON texts joined.
        // What ArgMin and ArgMax pick, as a value of its type.
        m.insert("SynalogPicked", "{1}");
        // What an aggregate gives, which holds the values of `{0}` (`numbers_of`).
        m.insert("SynalogHeld", "{1}");
        m.insert("Set", "(CASE WHEN COUNT(*) = 0 THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_o.v AS CHAR), 'null') ORDER BY synalog_o.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT synalog_e.v, ROW_NUMBER() OVER (ORDER BY synalog_e.v IS NULL, synalog_e.v) AS n FROM (SELECT JSON_ARRAYAGG({0}) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_z, LATERAL (SELECT IF(synalog_z.v = CAST(0 AS JSON), CAST(0 AS JSON), synalog_z.v) AS v) AS synalog_e GROUP BY synalog_e.v) AS synalog_o) END)");
        // Lists of no element concatenated are an empty one; no list, null.
        m.insert("Agg++", "(CASE WHEN COUNT({0}) > 0 THEN CAST(CONCAT('[', COALESCE(GROUP_CONCAT(NULLIF(SUBSTR(CAST({0} AS CHAR), 2, CHAR_LENGTH(CAST({0} AS CHAR)) - 2), '') SEPARATOR ','), ''), ']') AS JSON) END)");
        m.insert("ArrayConcat", "JSON_MERGE_PRESERVE({0}, {1})");
        m.insert("Range", "(SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(synalog_r.n - 1 ORDER BY synalog_r.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM JSON_TABLE(CONCAT('[', REPEAT('0,', GREATEST({0}, 0)), '0]'), '$[*]' COLUMNS (n FOR ORDINALITY)) AS synalog_r WHERE synalog_r.n <= {0})");
        // SEPARATOR takes a literal alone: the separator is before each element,
        // and the first one is cut.
        m.insert("Join", "(CASE WHEN {0} IS NULL OR {1} IS NULL THEN NULL ELSE COALESCE((SELECT SUBSTRING(GROUP_CONCAT(CONCAT({1}, synalog_j.v) ORDER BY synalog_j.i SEPARATOR ''), CHAR_LENGTH({1}) + 1) FROM (SELECT {0} AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (i FOR ORDINALITY, v TEXT COLLATE utf8mb4_0900_bin PATH '$')) AS synalog_j), '') END)");
        // The text quoted as JSON, each separator the end of an element.
        m.insert("Split", "CAST(CONCAT('[', REPLACE(JSON_QUOTE({0}), SUBSTR(JSON_QUOTE({1}), 2, CHAR_LENGTH(JSON_QUOTE({1})) - 2), '\",\"'), ']') AS JSON)");
        // Null for a null list; values compared as JSON (numbers as numbers).
        // GROUP_CONCAT orders JSON's fractions wrong; ORDER BY does not.
        m.insert("Sort", "(CASE WHEN {0} IS NULL THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_o.v AS CHAR), 'null') ORDER BY synalog_o.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT synalog_e.v, ROW_NUMBER() OVER (ORDER BY synalog_e.v IS NULL, synalog_e.v) AS n FROM (SELECT {0} AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_e) AS synalog_o) END)");
        m.insert("Unique", "(CASE WHEN {0} IS NULL THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_o.v AS CHAR), 'null') ORDER BY synalog_o.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT synalog_e.v, ROW_NUMBER() OVER (ORDER BY synalog_e.v IS NULL, synalog_e.v) AS n FROM (SELECT {0} AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_z, LATERAL (SELECT IF(synalog_z.v = CAST(0 AS JSON), CAST(0 AS JSON), synalog_z.v) AS v) AS synalog_e GROUP BY synalog_e.v) AS synalog_o) END)");
        m.insert("Median", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE (CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(GROUP_CONCAT({0} ORDER BY {0} SEPARATOR ','), ',', FLOOR((COUNT({0}) + 1) / 2)), ',', -1) AS DOUBLE) + CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(GROUP_CONCAT({0} ORDER BY {0} SEPARATOR ','), ',', FLOOR(COUNT({0}) / 2) + 1), ',', -1) AS DOUBLE)) / 2 END)");
        // The `{1}` quantile, exact: between the two values around it, linearly.
        m.insert("Quantile", "(CASE WHEN COUNT({0}) = 0 THEN NULL ELSE CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(GROUP_CONCAT({0} ORDER BY {0} SEPARATOR ','), ',', FLOOR((COUNT({0}) - 1) * {1}) + 1), ',', -1) AS DOUBLE) + ((COUNT({0}) - 1) * {1} - FLOOR((COUNT({0}) - 1) * {1})) * (CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(GROUP_CONCAT({0} ORDER BY {0} SEPARATOR ','), ',', CEIL((COUNT({0}) - 1) * {1}) + 1), ',', -1) AS DOUBLE) - CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(GROUP_CONCAT({0} ORDER BY {0} SEPARATOR ','), ',', FLOOR((COUNT({0}) - 1) * {1}) + 1), ',', -1) AS DOUBLE)) END)");
        // The most frequent value, the least of those as frequent, as JSON: the
        // compiler reads it as the value's type (`json_scalar`).
        m.insert("Mode", "(SELECT synalog_m.v FROM (SELECT JSON_ARRAYAGG({0}) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_m WHERE synalog_m.v <> CAST('null' AS JSON) GROUP BY synalog_m.v ORDER BY COUNT(*) DESC, synalog_m.v LIMIT 1)");
        // The mean of integers is a DECIMAL of 4 decimals here.
        m.insert("Avg", "AVG(CAST(%s AS DOUBLE))");
        m
    }

    fn infix_operators(&self) -> HashMap<&'static str, &'static str> {
        let mut m = HashMap::new();
        // `/` divides exactly: a DECIMAL quotient here keeps 4 decimals.
        m.insert("/", "CAST(%s AS DOUBLE) / NULLIF(%s, 0)");
        m.insert("%", "MOD(%s, NULLIF(%s, 0))");
        m.insert("in", "%s MEMBER OF (%s)");
        m
    }

    fn subscript(&self, record: &str, subscript: &str, record_is_table: bool) -> String {
        if record_is_table {
            format!("{}.{}", record, self.record_field(subscript))
        } else {
            format!("JSON_EXTRACT({}, {})", record, self.str_literal(&format!("$.\"{}\"", subscript)))
        }
    }

    fn library_program(&self) -> &'static str {
        r#"
->(left:, right:) = {arg: left, value: right};
`=`(left:, right:) = right :- left == right;

ArgMin(a) = SynalogPicked(a.arg, SqlExpr(
  "JSON_EXTRACT(CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY({arg}), '$[0]') ORDER BY {value_order}, {arg_order} SEPARATOR ','), ']') AS JSON), '$[0]')",
  {arg: a.arg, value: a.value, value_order: SynalogAscending(a.value), arg_order: SynalogAscending(a.arg)}));

ArgMax(a) = SynalogPicked(a.arg, SqlExpr(
  "JSON_EXTRACT(CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY({arg}), '$[0]') ORDER BY {value_order}, {arg_order} SEPARATOR ','), ']') AS JSON), '$[0]')",
  {arg: a.arg, value: a.value, value_order: SynalogDescending(a.value), arg_order: SynalogDescending(a.arg)}));

ArgMaxK(a, l) = SynalogHeld(a.arg, SqlExpr(
  "JSON_EXTRACT(CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY({arg}), '$[0]') ORDER BY {value_order}, {arg_order} SEPARATOR ','), ']') AS JSON), CONCAT('$[0 to ', {lim} - 1, ']'))",
  {arg: a.arg, value: a.value, value_order: SynalogDescending(a.value), arg_order: SynalogDescending(a.arg), lim: l}));

ArgMinK(a, l) = SynalogHeld(a.arg, SqlExpr(
  "JSON_EXTRACT(CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY({arg}), '$[0]') ORDER BY {value_order}, {arg_order} SEPARATOR ','), ']') AS JSON), CONCAT('$[0 to ', {lim} - 1, ']'))",
  {arg: a.arg, value: a.value, value_order: SynalogAscending(a.value), arg_order: SynalogAscending(a.arg), lim: l}));

Array(a) = SynalogHeld(a.value, SqlExpr(
  "CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY({value}), '$[0]') ORDER BY {arg_order} SEPARATOR ','), ']') AS JSON)",
  {arg: a.arg, value: a.value, arg_order: SynalogAscending(a.arg)}));
"#
    }

    // JSON_TABLE takes no subquery (a list built by one, `Range`): the list
    // is named in a derived table first, inside a LATERAL one, which reads
    // the tables before it.
    fn unnest_phrase(&self) -> &'static str {
        "LATERAL (SELECT synalog_u.value FROM (SELECT {0} AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS {1}"
    }
    fn array_phrase(&self) -> &'static str { "JSON_ARRAY(%s)" }
    fn group_by_spec_by(&self) -> GroupBySpec { GroupBySpec::Index }
    fn decorate_combine_rule(&self) -> bool { false }
    fn ties_outer_aggregates(&self) -> bool { true }

    fn scalar_sql_type(&self, ty: &Type) -> String {
        match ty {
            Type::Number => "DOUBLE".to_string(),
            Type::Bool => "SIGNED".to_string(),
            Type::List(_) => "JSON".to_string(),
            _ => "CHAR".to_string(),
        }
    }

    fn row_field_type(&self, ty: &Type, _numbers: Option<&Numbers>) -> String {
        match ty {
            Type::List(_) | Type::Record { .. } => "JSON".to_string(),
            _ => self.scalar_sql_type(ty),
        }
    }

    fn typed_array(&self, array: &str, _element: &Type) -> Option<String> {
        // A null list stays null; an empty one is a JSON array.
        if array.eq_ignore_ascii_case("null") { Some("CAST(NULL AS JSON)".to_string()) } else { None }
    }

    fn record_literal(&self, fields: &[Field]) -> String {
        let pairs: Vec<String> = fields.iter()
            .map(|(k, v, ..)| format!("{}, {}", self.str_literal(k), v)).collect();
        format!("JSON_OBJECT({})", pairs.join(", "))
    }
}

#[cfg(test)]
#[path = "dialects_test.rs"]
mod dialects_test;

/// `Round(x, digits)` as a template of `{0}` and `{1}`, the same on every
/// engine: the number as its text shows it, at 15 significant digits, rounded
/// half away from zero, as a spreadsheet rounds (`Round(1.005, 2)` is 1.01,
/// though the double nearest 1.005 is below it). The half unit of the 15th
/// significant digit is added before the floor; where that digit is left of
/// the place rounded to, the number at 15 digits is the result. `+ 0` makes
/// a negative zero zero.
pub fn round_to_digits_template(dialect: &dyn Dialect) -> String {
    let v = format!("CAST(synalog_v AS {})", dialect.double_type());
    let e = format!("FLOOR({}(ABS({})))", dialect.log10_function(), v);
    let sign = format!("(CASE WHEN {} < 0 THEN -1 ELSE 1 END)", v);
    let body = format!(
        "(CASE WHEN synalog_v IS NULL OR {{1}} IS NULL THEN NULL WHEN {v} = 0 THEN {v} \
         WHEN {e} - 14 + {{1}} >= 0 THEN {sign} * FLOOR(ABS({v}) / POWER(10, {e} - 14) + 0.5) * POWER(10, {e} - 14) + 0 \
         ELSE {sign} * FLOOR(ABS({v}) * POWER(10, {{1}}) + 0.5 + 0.5 * POWER(10, {e} - 14 + {{1}})) / POWER(10, {{1}}) + 0 END)",
        v = v, e = e, sign = sign
    );
    dialect.bind_value().replace("{body}", &body)
}
