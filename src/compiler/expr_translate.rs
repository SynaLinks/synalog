// Modified from: logica/compiler/expr_translate.py
// Original authors: Evgeny Skvortsov et al. (Logica Team, Google LLC)
// Original work: Copyright 2020 Google LLC, licensed under the Apache License, Version 2.0.
// Modifications: Copyright 2025-2026 Yoan Sallami (Synalinks Team), licensed under the Apache License, Version 2.0.

use super::rule_translate::required_type;
use super::numbers::{body_variables, combine_value, in_float, is_null, numbers_of, Number, Numbers, Source, VariableTypes};
use super::dialects::{clickhouse_checked, fill, fully_known, CastType, Step, Field, is_nested, OVERFLOW, ONE_ZERO};
use std::collections::{HashMap, HashSet};
use std::sync::{Arc, Mutex, OnceLock};
use crate::parser::Json;
use crate::compiler::CompileResult;
use crate::compiler::CompileError;
use crate::compiler::dialects::Dialect;
use crate::compiler::type_inference::{built_in_restrictions, Type};

/// The type of a null given to `function` as `field`, where the function says
/// one or its other operand (`sides`) does.
fn null_operand(function: &str, field: &str, own: Type, sides: impl Iterator<Item = Type>) -> Option<Type> {
    let compared = matches!(function, "==" | "!=" | "<" | "<=" | ">" | ">=");
    let of_list = matches!((function, field), ("Element" | "Size" | "Join" | "Sort" | "Unique", "col0"));
    let known = built_in_restrictions(function, field).into_iter().chain([own]).find(fully_known);
    known.or_else(|| compared.then(|| sides.into_iter().find(fully_known).unwrap_or(Type::Number)))
        .or_else(|| of_list.then(|| Type::list(Type::String)))
}

/// The type of a record-literal field read from its value alone: a literal,
/// or a nested record. Used where no rule is at hand (the PostgreSQL types a
/// program declares); `ExprTranslator::value_type` knows a rule's variables.
fn record_field_type(expr: &Json) -> Type {
    let obj = expr.as_object();
    if let Some(rec) = obj.get("record") {
        return record_literal_type(rec);
    }
    if let Some(lit) = obj.get("literal") {
        let lo = lit.as_object();
        if let Some(rec) = lo.get("the_record") {
            return record_literal_type(rec);
        }
        if lo.contains_key("the_number") {
            return Type::Number;
        }
        if lo.contains_key("the_bool") {
            return Type::Bool;
        }
        if lo.contains_key("the_string") {
            return Type::String;
        }
    }
    Type::String
}

/// Build a `Type::Record` from a `record` AST node by typing each field value.
/// Positional (non-string) fields are skipped: only named-field records become
/// SQL records here (synthetic nodes like negation's `IsNull(Combine= …)` carry
/// a positional field and are not record literals).
pub(crate) fn record_literal_type(record: &Json) -> Type {
    let mut fields = HashMap::new();
    for fv in record.as_object()["field_value"].as_array() {
        let fo = fv.as_object();
        let Some(field) = fo.get("field").filter(|f| f.is_string()) else {
            continue;
        };
        let name = field.as_str().to_string();
        let val = &fo["value"];
        let e = val.as_object().get("expression").unwrap_or(val);
        fields.insert(name, record_field_type(e));
    }
    Type::Record { fields, is_opened: false }
}

// Remaining missing features from Python expr_translate.py:
//   - VariableMaybeTableSQLite(): SQLite table-to-record expansion using type inference.
//   - RecordAsJson() / convert_to_json mode for JSON annotation output.
//   - ExpressionIsTable() / VariableIsTable(): proper table detection.
//   - custom_udfs support in ExprTranslator.
//   - debug_undefined_variables mode (returns UNDEFINED_varname placeholder).
// Implemented: CleanOperatorsAndFunctions, BuiltInFunctionArityRange, SubIfStruct, ConvertToSqlForGroupBy.

/// Convert a snake_case or dot.separated function name to CamelCase.
/// Matches Python Logica's CamelCase conversion:
///   `array_agg` → `ArrayAgg`, `st_area` → `StArea`,
///   `hll_count.extract` → `HllCountExtract`
fn to_camel_case(s: &str) -> String {
    let s = s.replace('.', "_");
    s.split('_')
        .map(|p| {
            let mut c = p.chars();
            match c.next() {
                None => String::new(),
                Some(f) => {
                    let mut r = f.to_uppercase().to_string();
                    r.push_str(c.as_str());
                    r
                }
            }
        })
        .collect()
}

/// Bulk StandardSQL functions from processed_functions.csv, built once.
fn bulk_built_in_functions() -> &'static HashMap<String, String> {
    static BULK: OnceLock<HashMap<String, String>> = OnceLock::new();
    BULK.get_or_init(build_bulk_built_in_functions)
}

/// Bulk StandardSQL functions from processed_functions.csv.
/// Format: function,sql_function,aggregates,has_repeated_args,min_args,max_args
/// Rows starting with `$` are operators (skipped here).
fn build_bulk_built_in_functions() -> HashMap<String, String> {
    let csv_data = "\
abs,ABS
acos,ACOS
acosh,ACOSH
any_value,ANY_VALUE
array_concat,ARRAY_CONCAT
asin,ASIN
asinh,ASINH
atan,ATAN
atan2,ATAN2
atanh,ATANH
avg,AVG
ceil,CEIL
coalesce,COALESCE
cos,COS
cosh,COSH
count,COUNT
date,DATE
div,DIV
ends_with,ENDS_WITH
exp,EXP
floor,FLOOR
format,FORMAT
greatest,GREATEST
if,IF
ifnull,IFNULL
least,LEAST
length,LENGTH
ln,LN
log,LOG
log10,LOG10
lower,LOWER
lpad,LPAD
ltrim,LTRIM
max,MAX
min,MIN
mod,MOD
nullif,NULLIF
pow,POW
regexp_contains,REGEXP_CONTAINS
regexp_extract,REGEXP_EXTRACT
regexp_replace,REGEXP_REPLACE
repeat,REPEAT
replace,REPLACE
reverse,REVERSE
round,ROUND
rpad,RPAD
rtrim,RTRIM
sign,SIGN
sin,SIN
sinh,SINH
split,SPLIT
sqrt,SQRT
starts_with,STARTS_WITH
stddev_pop,STDDEV_POP
stddev_samp,STDDEV_SAMP
string_agg,STRING_AGG
strpos,STRPOS
substr,SUBSTR
sum,SUM
tan,TAN
tanh,TANH
trim,TRIM
trunc,TRUNC
upper,UPPER
var_pop,VAR_POP
var_samp,VAR_SAMP";
    let mut m = HashMap::with_capacity(270);
    for line in csv_data.lines() {
        let mut parts = line.splitn(2, ',');
        let func = match parts.next() {
            Some(f) => f,
            None => continue,
        };
        let sql_func = match parts.next() {
            Some(f) => f,
            None => continue,
        };
        let camel = to_camel_case(func);
        m.insert(camel, format!("{}(%s)", sql_func));
    }
    m
}

/// A dialect's function and infix operator templates: bulk functions, then
/// the base built-ins (overriding bulk), then the dialect's (overriding all),
/// without the ones a dialect disables with an empty template. Built once per
/// dialect: every rule's translator reads them.
#[allow(clippy::type_complexity)]
fn dialect_tables(dialect: &dyn Dialect) -> (Arc<HashMap<String, String>>, Arc<HashMap<String, String>>) {
    static TABLES: OnceLock<Mutex<HashMap<&'static str, (Arc<HashMap<String, String>>, Arc<HashMap<String, String>>)>>> = OnceLock::new();
    let cache = TABLES.get_or_init(|| Mutex::new(HashMap::new()));
    let mut cache = cache.lock().unwrap_or_else(|e| e.into_inner());
    cache.entry(dialect.name()).or_insert_with(|| {
        let mut functions = bulk_built_in_functions().clone();
        for (k, v) in base_built_in_functions() {
            functions.insert(k.to_string(), v.to_string());
        }
        for (k, v) in dialect.built_in_functions() {
            functions.insert(k.to_string(), v.to_string());
        }
        let mut infix: HashMap<String, String> = base_infix_operators()
            .into_iter()
            .map(|(k, v)| (k.to_string(), v.to_string()))
            .collect();
        for (k, v) in dialect.infix_operators() {
            infix.insert(k.to_string(), v.to_string());
        }
        // CleanOperatorsAndFunctions: remove entries with empty/None values
        // (dialect overrides can set a value to "" to disable a function)
        functions.retain(|_, v| !v.is_empty());
        infix.retain(|_, v| !v.is_empty());
        (Arc::new(functions), Arc::new(infix))
    }).clone()
}

/// The arguments of a built-in function, as the documentation names them; one
/// ending in `?` can be left out, and `...` takes any number more. None for a
/// function whose arguments are not checked.
///
/// A template ignores the arguments it has no place for: unchecked,
/// `Range(3, 5)` would run as `Range(3)`.
fn built_in_arguments(function: &str) -> Option<&'static [&'static str]> {
    Some(match function {
        "Abs" | "Acos" | "Acosh" | "Asin" | "Asinh" | "Atan" | "Atanh" | "Ceil" | "Ceiling" | "Cos" | "Cosh"
        | "Exp" | "Floor" | "IsNull" | "Ln" | "Log" | "Log10" | "Sign" | "Sin" | "Sinh" | "Sqrt" | "Tan"
        | "Tanh" | "ToFloat64" | "ToInt64" | "ToString" | "Trunc" => &["x"],
        "Length" | "Lower" | "Reverse" | "Upper" => &["s"],
        "Trim" | "Ltrim" | "Rtrim" => &["s", "characters?"],
        "Size" | "Sort" | "Unique" => &["list"],
        "Range" => &["n"],
        "FlagValue" => &["name"],
        "Round" => &["x", "digits?"],
        "ArrayConcat" | "Div" | "JaroWinkler" | "Levenshtein" | "MagicalEntangle" => &["a", "b"],
        "Atan2" => &["y", "x"],
        "Ifnull" | "Mod" | "Nullif" | "Pow" => &["x", "y"],
        "Cast" | "TryCast" => &["x", "type"],
        "DateAddDay" => &["date", "days"],
        "DateDiffDay" => &["later", "earlier"],
        "Element" => &["list", "index"],
        "Join" => &["list", "separator"],
        "Split" => &["s", "separator"],
        "Like" | "ILike" => &["s", "pattern"],
        "StartsWith" | "EndsWith" | "Strpos" => &["s", "part"],
        "RegexpContains" | "RegexpExtract" => &["s", "regexp"],
        "Repeat" => &["s", "times"],
        "Quantile" => &["x", "fraction"],
        "If" => &["condition", "then", "else"],
        "Lpad" | "Rpad" => &["s", "length", "padding"],
        "RegexpReplace" => &["s", "regexp", "by"],
        "Replace" => &["s", "part", "by"],
        "Substr" => &["s", "start", "length"],
        "CumulativeSum" | "CumulativeMax" | "CumulativeMin" => &["value", "[partition]", "[order]"],
        "WindowSum" | "WindowMax" | "WindowMin" => &["value", "[partition]", "[order]", "rows"],
        "Coalesce" | "Greatest" | "Least" => &["x", "..."],
        "Format" => &["format", "..."],
        _ => return None,
    })
}

/// Why a built-in function cannot take `count` arguments, and what it takes.
pub(crate) fn built_in_arity_error(function: &str, count: usize) -> Option<String> {
    let arguments = built_in_arguments(function)?;
    let named = arguments.iter().filter(|a| **a != "...").count();
    let least = arguments.iter().filter(|a| **a != "..." && !a.ends_with('?')).count();
    let any_more = named < arguments.len();
    if count >= least && (any_more || count <= named) {
        return None;
    }
    let takes = match (any_more, least == named) {
        (true, _) => format!("{least} or more arguments"),
        (false, true) => format!("{least} argument{}", if least == 1 { "" } else { "s" }),
        (false, false) => format!("{least} to {named} arguments"),
    };
    let shown: Vec<&str> = arguments.iter().map(|a| a.trim_end_matches('?')).collect();
    Some(format!("'{function}' takes {takes}, not {count}: write '{function}({})'", shown.join(", ")))
}

/// Built-in functions: Synalog name → SQL template.
/// These override bulk functions for Synalog-specific semantics.
// Note: SomeValue uses ANY_VALUE in Rust vs ARRAY_AGG(... IGNORE NULLS LIMIT 1)[OFFSET(0)] in Python.
pub(crate) fn base_built_in_functions() -> HashMap<&'static str, &'static str> {
    let mut m = HashMap::new();
    m.insert("ToFloat64", "CAST(%s AS FLOAT64)");
    m.insert("ToInt64", "CAST(%s AS INT64)");
    m.insert("ToString", "CAST(%s AS STRING)");
    m.insert("1", "MIN(%s)");
    m.insert("Agg+", "SUM(%s)");
    m.insert("Agg++", "ARRAY_CONCAT_AGG(%s)");
    // `Count=` counts the distinct values, exactly, on every engine.
    m.insert("Count", "COUNT(DISTINCT %s)");
    m.insert("ExactCount", "COUNT(DISTINCT %s)");
    m.insert("List", "ARRAY_AGG(%s)");
    m.insert("Set", "ARRAY_AGG(DISTINCT %s)");
    m.insert("SomeValue", "ANY_VALUE(%s)");
    m.insert("Max", "MAX(%s)");
    m.insert("Min", "MIN(%s)");
    m.insert("Avg", "AVG(%s)");
    // The rows where a condition holds, counted; whether it holds on all
    // (`LogicalAnd`) or on some (`LogicalOr`) of them, nulls left out, as
    // BOOL_AND/BOOL_OR, which not every engine has.
    m.insert("Countif", "COUNT(CASE WHEN {0} THEN 1 END)");
    m.insert("LogicalAnd", "(MIN(CASE WHEN {0} THEN 1 WHEN NOT ({0}) THEN 0 END) = 1)");
    m.insert("LogicalOr", "(MAX(CASE WHEN {0} THEN 1 WHEN NOT ({0}) THEN 0 END) = 1)");
    m.insert("Sum", "SUM(%s)");
    m.insert("Array", "ARRAY_AGG(%s)");
    // The values joined with `,`, as text; null when they all are (SQLite's
    // GROUP_CONCAT, which the other dialects follow).
    m.insert("StringAgg", "STRING_AGG(CAST({0} AS STRING), ',')");
    m.insert("!", "NOT %s");
    m.insert("-", "- %s");
    m.insert("Element", "(CASE WHEN {1} < 0 THEN NULL ELSE {0}[SAFE_OFFSET({1})] END)");
    m.insert("IsNull", "(%s IS NULL)");
    m.insert("Join", "ARRAY_TO_STRING(%s)");
    // A backslash escapes `%`, `_` and itself in a pattern on every engine;
    // without ESCAPE, only PostgreSQL and Spark would read it so.
    m.insert("Like", "({0} LIKE {1} ESCAPE '\\')");
    m.insert("ILike", "(LOWER({0}) LIKE LOWER({1}) ESCAPE '\\')");
    m.insert("Range", "GENERATE_ARRAY(0, %s - 1)");
    m.insert("Size", "ARRAY_LENGTH(%s)");
    m.insert("Sort", "(SELECT CASE WHEN synalog_l IS NOT NULL THEN ARRAY(SELECT x FROM UNNEST(synalog_l) as x ORDER BY x) END FROM (SELECT {0} AS synalog_l) AS synalog_n)");
    m.insert("Split", "SPLIT({0}, {1})");
    m.insert("Unique", "(SELECT CASE WHEN synalog_l IS NOT NULL THEN ARRAY(SELECT DISTINCT x FROM UNNEST(synalog_l) as x ORDER BY x) END FROM (SELECT {0} AS synalog_l) AS synalog_n)");
    m.insert("ValueOfUnnested", "%s");
    m.insert("MagicalEntangle", "{0}");
    m.insert("Container", "%s");
    m.insert("Constraint", "%s");
    m.insert("Aggr", "%s");
    m.insert("Abs", "ABS(%s)");
    m.insert("Exp", "EXP(%s)");
    m.insert("Log", "LOG(%s)");
    m.insert("Sin", "SIN(%s)");
    m.insert("Cos", "COS(%s)");
    m.insert("Sqrt", "SQRT(%s)");
    m.insert("Floor", "FLOOR(%s)");
    m.insert("Ceiling", "CEIL(%s)");
    m.insert("Round", "ROUND(%s)");
    m.insert("Pow", "POW({0}, {1})");
    m.insert("Length", "LENGTH(%s)");
    m.insert("Replace", "REPLACE({0}, {1}, {2})");
    m.insert("Substr", "SUBSTR({0}, {1}, {2})");
    m.insert("Upper", "UPPER(%s)");
    m.insert("Lower", "LOWER(%s)");
    m.insert("Trim", "TRIM(%s)");
    // Functions written so they run, and agree, on every engine; a dialect
    // overrides those its SQL lacks.
    m.insert("StartsWith", "(SUBSTR({0}, 1, LENGTH({1})) = {1})");
    m.insert("EndsWith", "(LENGTH({1}) <= LENGTH({0}) AND SUBSTR({0}, LENGTH({0}) - LENGTH({1}) + 1, LENGTH({1})) = {1})");
    m.insert("Strpos", "STRPOS({0}, {1})");
    m.insert("Lpad", "LPAD({0}, {1}, {2})");
    m.insert("Rpad", "RPAD({0}, {1}, {2})");
    m.insert("Repeat", "REPEAT({0}, {1})");
    m.insert("Ifnull", "COALESCE({0}, {1})");
    m.insert("RegexpContains", "REGEXP_LIKE({0}, {1})");
    m.insert("RegexpReplace", "REGEXP_REPLACE({0}, {1}, {2})");
    m.insert("RegexpExtract", "REGEXP_EXTRACT({0}, {1})");
    m.insert("Trunc", "(CASE WHEN {0} < 0 THEN CEIL({0}) ELSE FLOOR({0}) END)");
    m.insert("Div", "CAST((CASE WHEN (({0}) < 0) <> (({1}) < 0) THEN CEIL(CAST({0} AS DOUBLE) / NULLIF({1}, 0)) ELSE FLOOR(CAST({0} AS DOUBLE) / NULLIF({1}, 0)) END) AS BIGINT)");
    m
}

/// Built-in infix operators: Synalog operator → SQL template.
fn base_infix_operators() -> HashMap<&'static str, &'static str> {
    let mut m = HashMap::new();
    m.insert("==", "%s = %s");
    m.insert("!=", "%s != %s");
    m.insert("<=", "%s <= %s");
    m.insert("<", "%s < %s");
    m.insert(">=", "%s >= %s");
    m.insert(">", "%s > %s");
    m.insert("+", "(%s) + (%s)");
    m.insert("-", "(%s) - (%s)");
    m.insert("*", "(%s) * (%s)");
    // A division by zero has no value, on every engine (not an error, an
    // infinity or a NaN).
    m.insert("/", "(%s) / NULLIF(%s, 0)");
    m.insert("^", "POW(%s, %s)");
    m.insert("%", "MOD(%s, NULLIF(%s, 0))");
    m.insert("++", "CONCAT(%s, %s)");
    m.insert("||", "%s OR %s");
    m.insert("&&", "%s AND %s");
    m.insert("in", "%s IN UNNEST(%s)");
    m.insert("is", "%s IS %s");
    m.insert("is not", "%s IS NOT %s");
    m
}


/// Callback for translating subquery predicates.
pub trait SubqueryTranslator {
    fn translate_table(
        &self,
        predicate: &str,
        external_vocabulary: Option<&HashMap<String, String>>,
    ) -> CompileResult<String>;

    /// Translate a combine sub-rule to SQL (inline subquery).
    fn translate_rule(
        &self,
        rule: &Json,
        external_vocabulary: &HashMap<String, String>,
        external_types: &VariableTypes,
        is_combine: bool,
    ) -> CompileResult<String>;

    /// Translate a combine computed for many outer rows at once: a query of the
    /// value for each, `external_vocabulary` being columns of `outer_rows`.
    fn translate_rule_of_rows(
        &self,
        rule: &Json,
        external_vocabulary: &HashMap<String, String>,
        external_types: &VariableTypes,
        outer_rows: crate::compiler::rule_translate::OuterRows,
    ) -> CompileResult<String>;

    /// PostgreSQL CAST type for a combine subquery result, derived from type
    /// inference. Default: none (no CAST). Overridden by program-backed translators.
    fn combine_psql_type(&self, _combine: &Json) -> Option<String> {
        None
    }

    /// The inferred type of a predicate's column. Default: unknown.
    fn column_type(&self, _predicate: &str, _column: &str) -> Option<Type> {
        None
    }

    /// Which numbers a predicate's column, or a table's, holds. Default: unknown.
    /// Whether `predicate` is a table of the database, not one of the program.
    fn is_stored(&self, _predicate: &str) -> bool {
        false
    }

    fn column_numbers(&self, _predicate: &str, _column: &str) -> Option<Numbers> {
        None
    }

    /// Of a stored column that holds unsigned integers, the SQL type it is
    /// read as, and whether it is itself one.
    fn unsigned(&self, _table: &str, _column: &str) -> Option<(&str, bool)> {
        None
    }

    /// Note a record type a query builds, for dialects that declare record
    /// types (PostgreSQL). Default: nothing to do.
    fn register_record_type(&self, _ty: &Type) {}
}

/// Expression-to-SQL translator.
// Remaining missing fields from Python QL:
//   - debug_undefined_variables: bool (for development)
//   - convert_to_json: bool (for JSON output mode)
//   - custom_udfs: HashMap<String, String> (for UDF support)
pub struct ExprTranslator<'a> {
    pub vocabulary: HashMap<String, String>,
    pub dialect: &'a dyn Dialect,
    built_in_functions: Arc<HashMap<String, String>>,
    built_in_infix_operators: Arc<HashMap<String, String>>,
    pub flag_values: &'a HashMap<String, String>,
    pub subquery_translator: Option<&'a dyn SubqueryTranslator>,
    /// The value field name based on compilation mode ("synalog_value" or "synalog_value")
    pub value_field: &'static str,
    /// The types of the rule's variables that are known: a column of a
    /// table, an element of a list. A record built from them has their types.
    pub variable_types: VariableTypes,
    /// The type a list or record literal is expected to have where it is
    /// written, by the address of its node: an empty list has no type of its
    /// own (`[]`), nor a record holding one.
    type_hints: std::cell::RefCell<HashMap<usize, Type>>,
    /// Whether the expression is of a subquery that reads the row of the
    /// query around it (a correlated combine): a negation in it stays a
    /// subquery (ClickHouse plans no `IN` set inside a correlated subquery).
    pub within_correlated: bool,
}

impl<'a> ExprTranslator<'a> {
    pub fn new(
        vocabulary: HashMap<String, String>,
        dialect: &'a dyn Dialect,
        flag_values: &'a HashMap<String, String>,
    ) -> Self {
        Self::new_with_value_field(vocabulary, dialect, flag_values, "synalog_value")
    }

    pub fn new_with_value_field(
        vocabulary: HashMap<String, String>,
        dialect: &'a dyn Dialect,
        flag_values: &'a HashMap<String, String>,
        value_field: &'static str,
    ) -> Self {
        let (functions, infix) = dialect_tables(dialect);
        ExprTranslator {
            vocabulary,
            dialect,
            built_in_functions: functions,
            built_in_infix_operators: infix,
            variable_types: VariableTypes::default(),
            type_hints: std::cell::RefCell::new(HashMap::new()),
            flag_values,
            subquery_translator: None,
            value_field,
            within_correlated: false,
        }
    }

    /// Convert a Synalog expression AST node to an SQL string.
    /// Uses an iterative task/result stack instead of recursion.
    pub fn convert_to_sql(&self, expression: &Json) -> CompileResult<String> {
        self.convert_to_sql_expecting(expression, &Type::Any)
    }

    /// `convert_to_sql` of a value whose type the context knows (a column's).
    pub fn convert_to_sql_expecting(&self, expression: &Json, expected: &Type) -> CompileResult<String> {
        self.hint_types(expression, expected);
        // Combiner kinds that operate on pre-evaluated sub-expression results.
        enum CK {
            /// Apply a SQL template with positional args ({0}, {1} or %s).
            Template(String),
            /// Apply a SQL template and wrap result in parentheses (infix operators).
            TemplateParens(String),
            /// A calculation in whole numbers, of its operands
            /// (`Dialect::checked_arithmetic`).
            Arithmetic(Checked),
            /// `is` (true) or `is not` (false) of two values, by the dialect's
            /// null-safe template of `{0}` and `{1}`; of a side that is `null`,
            /// SQL's null test.
            NullSafe(bool, String),
            /// Format as array literal.
            ArrayLiteral(String),
            /// Format as record/struct literal with given (field name, type) pairs.
            Record(Vec<(String, Type)>, Vec<Option<Numbers>>),
            /// A null written out as one of the type: an operand, where the
            /// dialect takes no other (`Dialect::refuses_null_operands`).
            TypedNull(Type),
            /// Subscript access. sub_str=Some → pop 1; None → pop 2.
            Subscript { sub_str: Option<String>, record_is_table: bool },
            /// A value read out of a list or a record, as the type it has,
            /// where the dialect keeps them in JSON (`Dialect::json_scalar`).
            JsonScalar(Type, Option<Number>),
            /// Build CASE WHEN ... THEN ... ELSE ... END.
            Implication { has_otherwise: bool },
            /// SqlExpr: first arg is template, rest are substituted.
            /// Vec contains (positional_count, named_arg_keys) for substitution.
            SqlExpr { positional_count: usize, named_keys: Vec<String> },
            /// CAST(arg AS type) or TRY_CAST.
            Cast(String, bool),
            /// FlagValue lookup.
            FlagValue,
            /// Generic SQL function call: NAME(arg1, arg2, ...).
            FunctionCall(String),
            /// User predicate subquery.
            UserPredicate(String),
            /// Analytic/window function template.
            Analytic(String),
            /// Join N results with ", ".
            JoinComma,
            /// Lower `Format(fmt, args…)` to a `||` concatenation chain for
            /// engines without a printf-style function (PrestoDB). The first
            /// result is the format-string literal; the rest fill its `%s`
            /// placeholders.
            FormatConcat,
        }

        enum Task<'b> {
            Eval(&'b Json),
            Combine(CK, usize),
            /// SQL already written.
            Text(String),
        }

        let mut tasks: Vec<Task> = vec![Task::Eval(expression)];
        let mut results: Vec<String> = Vec::new();
        // A window's partition or order item: a literal written as in a GROUP
        // BY (`1 + 0`), as MySQL reads a bare number as a column's position.
        fn window_key<'b>(this: &ExprTranslator, e: &'b Json) -> CompileResult<Task<'b>> {
            match e.as_object().get("literal") {
                Some(l) if l.as_object().contains_key("the_number") || l.as_object().contains_key("the_string") => {
                    Ok(Task::Text(this.convert_to_sql_for_group_by(e)?))
                }
                _ => Ok(Task::Eval(e)),
            }
        }

        fn window_partition<'b>(this: &ExprTranslator, e: &'b Json, tasks: &mut Vec<Task<'b>>) -> CompileResult<()> {
            let key = window_key(this, e)?;
            if let (Task::Eval(_), Some(template)) = (&key, this.dialect.partition_key(&this.value_type(e), this.number(e))) {
                tasks.push(Task::Combine(CK::Template(template), 1));
            }
            tasks.push(key);
            Ok(())
        }

        // What a window is ordered by: a NaN then a null last, on every engine.
        fn window_order<'b>(this: &ExprTranslator, e: &'b Json, tasks: &mut Vec<Task<'b>>) -> CompileResult<()> {
            let key = window_key(this, e)?;
            if matches!(key, Task::Eval(_)) {
                let (dialect, ty) = (this.dialect, this.value_type(e));
                let mut order = match dialect.nulls_first_by_default(false) {
                    _ if is_nested(&ty) => format!("{} ASC, {} ASC", dialect.is_missing(), dialect.comparable(&ty, "{0}")),
                    true => dialect.nulls_ordered("{0}", "{0}", false),
                    false => "{0}".to_string(),
                };
                if dialect.misplaces_nan(false) && this.is_float_value(e) {
                    order = format!("{}, {order}", dialect.nan_ordered("{0}", false, false));
                }
                if order != "{0}" {
                    tasks.push(Task::Combine(CK::Template(order), 1));
                }
            }
            tasks.push(key);
            Ok(())
        }

        while let Some(task) = tasks.pop() {
            match task {
                Task::Text(sql) => results.push(sql),
                Task::Eval(expr) => {
                    if !expr.is_object() {
                        return Err(CompileError::new(
                            format!("Expected object expression, got: {}; this is a bug in synalog, please report it", expr.to_string_fmt(false)), ""));
                    }
                    let obj = expr.as_object();

                    // ── Variable ──
                    if let Some(var) = obj.get("variable") {
                        let mut sql = self.convert_variable(var)?;
                        // A null where a list is expected is a null list.
                        if sql == "null" {
                            sql = match self.type_hints.borrow().get(&node_key(expr)) {
                                Some(Type::List(element)) => self.dialect.typed_array(&sql, element),
                                Some(text) => self.dialect.typed_null(text, None),
                                None => None,
                            }.unwrap_or(sql);
                        }
                        results.push(sql);
                        continue;
                    }

                    // ── Literal ──
                    if let Some(lit) = obj.get("literal") {
                        let lo = lit.as_object();
                        if let Some(n) = lo.get("the_number") {
                            let text = if n.is_int() {
                                n.as_int().to_string()
                            } else if n.is_object() {
                                n.as_object().get("number")
                                    .map(|num| num.as_str().to_string())
                                    .unwrap_or_else(|| n.to_string_fmt(false))
                            } else {
                                n.to_string_fmt(false)
                            };
                            results.push(if text.contains('.') { self.dialect.float_literal(&text) } else { self.dialect.integer_literal(&text) });
                            continue;
                        }
                        if let Some(s) = lo.get("the_string") {
                            let str_val = if s.is_string() { s.as_str() }
                                else if s.is_object() {
                                    s.as_object().get("the_string").map(|v| v.as_str()).unwrap_or("")
                                } else { "" };
                            results.push(self.dialect.str_literal(str_val));
                            continue;
                        }
                        if let Some(b) = lo.get("the_bool") {
                            let val = if b.is_string() { b.as_str() }
                                else if b.is_object() {
                                    b.as_object().get("the_bool").map(|v| v.as_str()).unwrap_or("false")
                                } else { "false" };
                            results.push(if val == "true" { "true" } else { "false" }.to_string());
                            continue;
                        }
                        if lo.contains_key("the_null") || lo.contains_key("null") {
                            // A null where a list is expected is a null list.
                            let typed = match self.type_hints.borrow().get(&node_key(expr)) {
                                Some(Type::List(element)) => self.dialect.typed_array("null", element),
                                Some(record) => self.dialect.typed_null(record, None),
                                None => None,
                            };
                            results.push(typed.unwrap_or_else(|| "null".to_string()));
                            continue;
                        }
                        if let Some(list) = lo.get("the_list") {
                            if let Some(elements) = list.as_object().get("element").filter(|e| !e.as_array().is_empty()) {
                                let elems = elements.as_array();
                                let n = elems.len();
                                // Of nulls alone, it has no type of its own, as `[]`.
                                let hinted = match self.type_hints.borrow().get(&node_key(expr)) {
                                    Some(Type::List(element)) if elems.iter().all(is_null) && self.dialect.types_empty_lists() => {
                                        self.dialect.typed_array("{0}", element)
                                    }
                                    _ => None,
                                };
                                if let Some(template) = hinted {
                                    tasks.push(Task::Combine(CK::Template(template), 1));
                                }
                                tasks.push(Task::Combine(CK::ArrayLiteral(self.dialect.array_phrase().to_string()), n));
                                let in_floats = self.in_one_type(&elems.iter().collect::<Vec<_>>());
                                let element = self.meeting(elems, &Type::Any);
                                for (e, in_floats) in elems.iter().zip(in_floats).rev() {
                                    let item = self.as_element(e, &element).map(str::to_string);
                                    let template = match (item, in_floats) {
                                        (Some(item), Some(cast)) if self.dialect.typed_by_numbers(&element) => Some(item.replace("{0}", &cast)),
                                        (item, cast) => item.or(cast),
                                    };
                                    if let Some(template) = template {
                                        tasks.push(Task::Combine(CK::Template(template), 1));
                                    }
                                    tasks.push(Task::Eval(e));
                                }
                            } else {
                                let hinted = match self.type_hints.borrow().get(&node_key(expr)) {
                                    Some(Type::List(element)) => self.dialect.typed_array(&self.dialect.empty_array_literal(), element),
                                    _ => None,
                                };
                                results.push(hinted.unwrap_or_else(|| self.dialect.empty_array_literal()));
                            }
                            continue;
                        }
                        if let Some(pred) = lo.get("the_predicate") {
                            results.push(self.dialect.predicate_literal(
                                pred.as_object()["predicate_name"].as_str()));
                            continue;
                        }
                        if let Some(record) = lo.get("the_record") {
                            let fvs = record.as_object()["field_value"].as_array();
                            let mut fields: Vec<(String, Type)> = Vec::with_capacity(fvs.len());
                            let mut exprs: Vec<&Json> = Vec::with_capacity(fvs.len());
                            for fv in fvs {
                                let fo = fv.as_object();
                                let val = &fo["value"];
                                let e = val.as_object().get("expression").unwrap_or(val);
                                fields.push((fo["field"].as_str().to_string(), self.value_type(e)));
                                exprs.push(e);
                            }
                            self.hinted_fields(expr, &mut fields);
                            let n = exprs.len();
                            let numbers = exprs.iter().map(|e| self.numbers(e)).collect();
                            tasks.push(Task::Combine(CK::Record(fields, numbers), n));
                            for e in exprs.into_iter().rev() {
                                tasks.push(Task::Eval(e));
                            }
                            continue;
                        }
                        if let Some(sym) = lo.get("the_symbol") {
                            results.push(sym.as_object()["symbol"].as_str().to_string());
                            continue;
                        }
                        return Err(CompileError::new("Unknown literal type: this is a bug in synalog, please report it", ""));
                    }

                    // ── Call ──
                    if let Some(call) = obj.get("call") {
                        let co = call.as_object();
                        let pred_name = co["predicate_name"].as_str();

                        // A negation as an uncorrelated membership, where the dialect asks.
                        if pred_name == "IsNull" && self.dialect.negation_by_membership() {
                            let arg = co["record"].as_object()["field_value"].as_array().first()
                                .and_then(|fv| fv.as_object()["value"].as_object().get("expression"))
                                .and_then(|e| e.as_object().get("combine"));
                            if let Some(combine) = arg {
                                if let Some(sql) = self.negation_by_membership(combine)? {
                                    results.push(sql);
                                    continue;
                                }
                            }
                        }

                        // A text (by its form or its column's type) to a number.
                        if pred_name == "ToInt64" || pred_name == "ToFloat64" {
                            let arg = co["record"].as_object()["field_value"].as_array().first()
                                .and_then(|fv| fv.as_object()["value"].as_object().get("expression"));
                            let text = arg.filter(|a| is_text_expression(a) || match self.value_type(a) {
                                Type::String => true,
                                Type::Any => self.dialect.types_values() && !is_null(a),
                                _ => false,
                            });
                            if let Some(arg) = text {
                                tasks.push(Task::Combine(CK::Template(self.dialect.number_of_text(pred_name == "ToFloat64")), 1));
                                tasks.push(Task::Eval(arg));
                                continue;
                            }
                        }

                        // A boolean to a number: 1 or 0.
                        if pred_name == "ToInt64" || pred_name == "ToFloat64" {
                            let arg = co["record"].as_object()["field_value"].as_array().first()
                                .and_then(|fv| fv.as_object()["value"].as_object().get("expression"));
                            if let Some(arg) = arg.filter(|a| self.is_boolean(a)) {
                                tasks.push(Task::Combine(CK::Template(self.built_in_functions[pred_name].to_string()), 1));
                                tasks.push(Task::Combine(CK::Template(BOOLEAN_NUMBER.to_string()), 1));
                                tasks.push(Task::Eval(arg));
                                continue;
                            }
                        }

                        // A whole number to an integer: no fraction to round.
                        if pred_name == "ToInt64" {
                            if let Some(template) = self.dialect.int64_of_literal() {
                                let fvs = co["record"].as_object()["field_value"].as_array();
                                let arg = fvs.first()
                                    .and_then(|fv| fv.as_object()["value"].as_object().get("expression"));
                                if let Some(arg) = arg.filter(|a| is_whole_number_literal(a)) {
                                    tasks.push(Task::Combine(CK::Template(template.to_string()), 1));
                                    tasks.push(Task::Eval(arg));
                                    continue;
                                }
                            }
                        }

                        // The least and greatest of booleans: false before true.
                        if pred_name == "Min" || pred_name == "Max" {
                            let fvs = co["record"].as_object()["field_value"].as_array();
                            if let (1, Some((min, max))) = (fvs.len(), self.dialect.boolean_min_max()) {
                                let arg = fvs[0].as_object()["value"].as_object().get("expression");
                                if let Some(arg) = arg.filter(|a| self.value_type(a) == Type::Bool) {
                                    let template = if pred_name == "Min" { min } else { max };
                                    tasks.push(Task::Combine(CK::Template(template.to_string()), 1));
                                    tasks.push(Task::Eval(arg));
                                    continue;
                                }
                            }
                        }

                        // Greatest and Least are null when an argument is,
                        // also where the engine's skip nulls, and take a NaN
                        // for the greatest number.
                        if pred_name == "Greatest" || pred_name == "Least" {
                            let fvs = co["record"].as_object()["field_value"].as_array();
                            let args: Vec<&Json> = fvs.iter()
                                .filter_map(|fv| fv.as_object()["value"].as_object().get("expression"))
                                .collect();
                            let floats = self.dialect.nan_apart() && args.iter().any(|e| self.is_float_value(e));
                            if args.len() > 1 && (floats || self.dialect.greatest_skips_nulls()) {
                                let n = args.len();
                                let any_null = (0..n).map(|i| format!("{{{}}} IS NULL", i)).collect::<Vec<_>>().join(" OR ");
                                let nans: Vec<bool> = args.iter().map(|e| floats && self.may_be_nan(e)).collect();
                                let least = pred_name == "Least";
                                let all = (0..n)
                                    .map(|i| match least && nans[i] {
                                        true => format!("CASE WHEN {{{0}}} <> {{{0}}} THEN CAST('Infinity' AS {1}) ELSE {{{0}}} END", i, self.dialect.double_type()),
                                        false => format!("{{{}}}", i),
                                    })
                                    .collect::<Vec<_>>()
                                    .join(", ");
                                // The greatest is a NaN when one is, the least when all are.
                                let is_nan: Vec<usize> = (0..n).filter(|i| nans[*i]).collect();
                                let nan = match least {
                                    true if is_nan.len() < n => String::new(),
                                    true => format!(
                                        " WHEN {} THEN {{0}}",
                                        is_nan.iter().map(|i| format!("{{{0}}} <> {{{0}}}", i)).collect::<Vec<_>>().join(" AND ")
                                    ),
                                    false => is_nan.iter().map(|i| format!(" WHEN {{{0}}} <> {{{0}}} THEN {{{0}}}", i)).collect(),
                                };
                                let function = if least { "LEAST" } else { "GREATEST" };
                                let note = if floats { "/* NaN */ " } else { "" };
                                let template = format!("({}CASE WHEN {} THEN NULL{} ELSE {}({}) END)", note, any_null, nan, function, all);
                                tasks.push(Task::Combine(CK::Template(template), n));
                                let in_floats = self.in_one_type(&args);
                                for (arg, in_floats) in args.into_iter().zip(in_floats).rev() {
                                    if let Some(template) = in_floats {
                                        tasks.push(Task::Combine(CK::Template(template.to_string()), 1));
                                    }
                                    tasks.push(Task::Eval(arg));
                                }
                                continue;
                            }
                        }

                        if pred_name == "Round" {
                            let fvs = co["record"].as_object()["field_value"].as_array();
                            if fvs.len() == 2 {
                                let template = crate::compiler::dialects::round_to_digits_template(self.dialect);
                                let args: Vec<&Json> = fvs.iter()
                                    .filter_map(|fv| fv.as_object()["value"].as_object().get("expression"))
                                    .collect();
                                tasks.push(Task::Combine(CK::Template(template.to_string()), 2));
                                for arg in args.into_iter().rev() {
                                    tasks.push(Task::Eval(arg));
                                }
                                continue;
                            }
                        }

                        // A number as text: the same text on every engine.
                        if pred_name == "ToString" {
                            if let Some(template) = self.dialect.number_to_string() {
                                let fvs = co["record"].as_object()["field_value"].as_array();
                                let arg = fvs.first()
                                    .and_then(|fv| fv.as_object()["value"].as_object().get("expression"));
                                if let Some(arg) = arg.filter(|a| self.value_type(a) == Type::Number) {
                                    tasks.push(Task::Combine(CK::Template(template.to_string()), 1));
                                    tasks.push(Task::Eval(arg));
                                    continue;
                                }
                            }
                        }

                        // A boolean as text is "true" or "false", also where
                        // the engine stores it as 1 or 0 (SQLite).
                        if pred_name == "ToString" {
                            if let Some(template) = self.dialect.boolean_to_string() {
                                let fvs = co["record"].as_object()["field_value"].as_array();
                                let arg = fvs.first()
                                    .and_then(|fv| fv.as_object()["value"].as_object().get("expression"));
                                if let Some(arg) = arg.filter(|a| self.value_type(a) == Type::Bool) {
                                    tasks.push(Task::Combine(CK::Template(template.to_string()), 1));
                                    tasks.push(Task::Eval(arg));
                                    continue;
                                }
                            }
                        }

                        // A helper of the library, written by the type of its value.
                        if matches!(pred_name, "SynalogOrderKey" | "SynalogItem" | "SynalogAscending" | "SynalogDescending") {
                            if let Some((_, arguments)) = call_of(expr) {
                                if let Some(template) = self.dialect.library_helper(pred_name, &self.value_type(arguments[0])) {
                                    tasks.push(Task::Combine(CK::Template(template), 1));
                                    tasks.push(Task::Eval(arguments[0]));
                                    continue;
                                }
                            }
                        }

                        // What an aggregate picked: of the type of the first argument.
                        if pred_name == "SynalogPicked" {
                            if let Some((_, arguments)) = call_of(expr) {
                                let template = self.dialect.picked(&self.value_type(arguments[0]), self.number(arguments[0]));
                                tasks.push(Task::Combine(CK::Template(template), 1));
                                tasks.push(Task::Eval(arguments[1]));
                                continue;
                            }
                        }

                        // Concatenating an empty list written out changes
                        // nothing, and Trino and Presto cannot type `ARRAY[]`.
                        if pred_name == "ArrayConcat" {
                            let fvs = co["record"].as_object()["field_value"].as_array();
                            let is_empty_list = |fv: &Json| {
                                fv.as_object()["value"].as_object().get("expression")
                                    .and_then(|a| a.as_object().get("literal"))
                                    .and_then(|l| l.as_object().get("the_list"))
                                    .and_then(|l| l.as_object().get("element"))
                                    .is_some_and(|e| e.as_array().is_empty())
                            };
                            if fvs.len() == 2 && (is_empty_list(&fvs[0]) || is_empty_list(&fvs[1])) {
                                let kept = if is_empty_list(&fvs[0]) { &fvs[1] } else { &fvs[0] };
                                if let Some(e) = kept.as_object()["value"].as_object().get("expression") {
                                    tasks.push(Task::Eval(e));
                                    continue;
                                }
                            }
                        }

                        // The size of a list written out is known: `Size([])`
                        // is 0 (PostgreSQL cannot type a lone empty array).
                        if pred_name == "Size" {
                            let fvs = co["record"].as_object()["field_value"].as_array();
                            if fvs.len() == 1 {
                                let arg = fvs[0].as_object()["value"].as_object().get("expression");
                                let list = arg
                                    .and_then(|a| a.as_object().get("literal"))
                                    .and_then(|l| l.as_object().get("the_list"))
                                    .and_then(|l| l.as_object().get("element"));
                                if let Some(elements) = list {
                                    results.push(elements.as_array().len().to_string());
                                    continue;
                                }
                            }
                        }

                        // Analytic/window functions
                        if Self::is_analytic_function(pred_name) {
                            let fvs = co["record"].as_object()["field_value"].as_array();
                            // Validate: analytic functions need 3 args, Window variants need 4
                            let is_window = pred_name.starts_with("Window");
                            let expected = if is_window { 4 } else { 3 };
                            if fvs.len() != expected {
                                return Err(CompileError::new(
                                    format!(
                                        "{} requires {} arguments, got {}: write '{}({})'",
                                        pred_name, expected, fvs.len(), pred_name,
                                        if is_window { "value, [partition], [order], rows" } else { "value, [partition], [order]" }
                                    ), ""));
                            }
                            let get_expr = |idx: usize| -> CompileResult<&Json> {
                                fvs.get(idx)
                                    .and_then(|fv| fv.as_object()["value"].as_object().get("expression"))
                                    .ok_or_else(|| CompileError::new(
                                        format!("{} missing argument {}", pred_name, idx), ""))
                            };
                            let floats = self.is_float_value(get_expr(0)?);
                            let template = floats.then(|| self.dialect.of_floats(pred_name)).flatten()
                                .unwrap_or_else(|| Self::analytic_template(pred_name)).to_string();
                            let num_args = expected;
                            tasks.push(Task::Combine(CK::Analytic(template), num_args));
                            // Push in reverse arg order
                            if is_window {
                                tasks.push(Task::Eval(get_expr(3)?));
                            }
                            // arg2: order_by (list expansion)
                            {
                                let expr2 = get_expr(2)?;
                                let mut handled = false;
                                if let Some(lit) = expr2.as_object().get("literal") {
                                    if let Some(the_list) = lit.as_object().get("the_list") {
                                        if let Some(elements) = the_list.as_object().get("element") {
                                            let elems = elements.as_array();
                                            tasks.push(Task::Combine(CK::JoinComma, elems.len()));
                                            for e in elems.iter().rev() {
                                                window_order(self, e, &mut tasks)?;
                                            }
                                        } else {
                                            results.push(String::new());
                                        }
                                        handled = true;
                                    }
                                }
                                if !handled {
                                    window_order(self, expr2, &mut tasks)?;
                                }
                            }
                            // arg1: partition_by (list expansion)
                            {
                                let expr1 = get_expr(1)?;
                                let mut handled = false;
                                if let Some(lit) = expr1.as_object().get("literal") {
                                    if let Some(the_list) = lit.as_object().get("the_list") {
                                        if let Some(elements) = the_list.as_object().get("element") {
                                            let elems = elements.as_array();
                                            tasks.push(Task::Combine(CK::JoinComma, elems.len()));
                                            for e in elems.iter().rev() {
                                                window_partition(self, e, &mut tasks)?;
                                            }
                                        } else {
                                            results.push(String::new());
                                        }
                                        handled = true;
                                    }
                                }
                                if !handled {
                                    window_partition(self, expr1, &mut tasks)?;
                                }
                            }
                            // arg0: aggregant
                            tasks.push(Task::Eval(get_expr(0)?));
                            continue;
                        }

                        // Extract and sort args
                        let fvs = co["record"].as_object()["field_value"].as_array();
                        let mut indexed: Vec<(i64, &Json)> = Vec::with_capacity(fvs.len());
                        let mut named: Vec<(&str, &Json)> = Vec::new();
                        for fv in fvs {
                            let fo = fv.as_object();
                            let field = &fo["field"];
                            let value = &fo["value"];
                            let e = value.as_object().get("expression").unwrap_or(value);
                            if field.is_int() {
                                indexed.push((field.as_int(), e));
                            } else {
                                named.push((field.as_str(), e));
                            }
                        }
                        indexed.sort_by_key(|(i, _)| *i);
                        let num_args = indexed.len() + named.len();

                        // Determine combiner based on function type
                        if pred_name == "SqlExpr" {
                            // Validate: first positional arg must be a string literal template.
                            if indexed.is_empty() {
                                return Err(CompileError::new(
                                    "SqlExpr requires at least one positional argument", ""));
                            }
                            let first_arg = indexed[0].1;
                            let is_string_lit = first_arg.as_object()
                                .get("literal")
                                .and_then(|lit| lit.as_object().get("the_string"))
                                .is_some();
                            if !is_string_lit {
                                return Err(CompileError::new(
                                    "SqlExpr must have first argument be a string literal", ""));
                            }
                            // SqlExpr(template, {field1: val1, field2: val2})
                            // Python's GenericSqlExpression extracts the record fields
                            // individually and uses template.format(**args).
                            // We need to decompose the second arg's record into individual
                            // named fields rather than evaluating it as a whole record.
                            let mut sql_expr_named_keys: Vec<String> = Vec::new();
                            let mut sql_expr_evals: Vec<&Json> = Vec::new();

                            // Template is always the first indexed arg
                            if !indexed.is_empty() {
                                sql_expr_evals.push(indexed[0].1);
                            }

                            // Check if second indexed arg is a record - decompose it
                            if indexed.len() > 1 {
                                let second_arg = indexed[1].1;
                                let second_obj = if second_arg.is_object() {
                                    Some(second_arg.as_object())
                                } else {
                                    None
                                };
                                let record = second_obj.and_then(|o| o.get("record"));
                                if let Some(rec) = record {
                                    // Extract individual field values from the record
                                    if let Some(fvs_inner) = rec.as_object().get("field_value") {
                                        for fv_inner in fvs_inner.as_array() {
                                            let fo_inner = fv_inner.as_object();
                                            let field_name = fo_inner["field"].as_str().to_string();
                                            let val = &fo_inner["value"];
                                            let e = val.as_object().get("expression").unwrap_or(val);
                                            sql_expr_named_keys.push(field_name);
                                            sql_expr_evals.push(e);
                                        }
                                    }
                                } else {
                                    // Not a record - treat as positional arg
                                    sql_expr_evals.push(second_arg);
                                }
                            }

                            // Any remaining indexed args beyond index 1
                            for (_, e) in indexed.iter().skip(2) {
                                sql_expr_evals.push(e);
                            }

                            let positional_count = sql_expr_evals.len().saturating_sub(1).saturating_sub(sql_expr_named_keys.len());

                            tasks.push(Task::Combine(CK::SqlExpr {
                                positional_count,
                                named_keys: sql_expr_named_keys,
                            }, sql_expr_evals.len()));

                            // Push evaluations in reverse order
                            for e in sql_expr_evals.iter().rev() {
                                tasks.push(Task::Eval(e));
                            }
                            continue;
                        } else if pred_name == "Cast" || pred_name == "TryCast" {
                            let boolean = indexed.first().is_some_and(|(_, e)| self.is_boolean(e));
                            tasks.push(Task::Combine(CK::Cast(pred_name.to_string(), boolean), num_args));
                        } else if pred_name == "FlagValue" {
                            // Validate: FlagValue argument must be a string literal.
                            if indexed.len() != 1 {
                                return Err(CompileError::new(
                                    "FlagValue requires exactly 1 argument: write 'FlagValue(\"name\")'", ""));
                            }
                            let flag_arg = indexed[0].1;
                            let is_string_lit = flag_arg.as_object()
                                .get("literal")
                                .and_then(|lit| lit.as_object().get("the_string"))
                                .is_some();
                            if !is_string_lit {
                                return Err(CompileError::new(
                                    "FlagValue argument must be a string literal: write 'FlagValue(\"name\")'", ""));
                            }
                            tasks.push(Task::Combine(CK::FlagValue, num_args));
                        // Use IF(...) to match Python's output (required for golden tests)
                        } else if pred_name == "If" && num_args == 3 {
                            // CASE: PostgreSQL has no IF.
                            tasks.push(Task::Combine(CK::Template(
                                "(CASE WHEN {0} THEN {1} ELSE {2} END)".to_string()), 3));
                        // Handle Array with an arrow argument (ArgMin and ArgMax
                        // are the dialect library's): arrow expressions are
                        // converted to records {arg: ..., value: ...}
                        } else if pred_name == "Array"
                                  && num_args == 1
                                  && !indexed.is_empty() {
                            let first_arg = indexed[0].1;

                            // Check if first arg is a record with "arg" and "value" fields (arrow)
                            // or MagicalEntangle wrapping such a record
                            let mut arg_expr: Option<Json> = None;
                            let mut value_expr: Option<Json> = None;
                            let mut entangle_var: Option<Json> = None;

                            // Helper to extract arg/value from a record
                            fn extract_arrow_record(obj: &crate::parser::JsonObject) -> (Option<Json>, Option<Json>) {
                                let mut arg = None;
                                let mut val = None;
                                if let Some(rec) = obj.get("record") {
                                    if let Some(fvs) = rec.as_object().get("field_value") {
                                        for fv in fvs.as_array() {
                                            let fo = fv.as_object();
                                            let field = fo.get("field").map(|f| f.as_str()).unwrap_or("");
                                            if let Some(v) = fo.get("value") {
                                                let e = v.as_object().get("expression").unwrap_or(v);
                                                if field == "arg" {
                                                    arg = Some(e.clone());
                                                } else if field == "value" {
                                                    val = Some(e.clone());
                                                }
                                            }
                                        }
                                    }
                                }
                                (arg, val)
                            }

                            let first_obj = first_arg.as_object();

                            // Direct record with arg/value
                            if first_obj.contains_key("record") {
                                let (a, v) = extract_arrow_record(first_obj);
                                arg_expr = a;
                                value_expr = v;
                            }
                            // MagicalEntangle wrapping - first arg is the record
                            else if let Some(call) = first_obj.get("call") {
                                let co = call.as_object();
                                if co.get("predicate_name").map(|p| p.as_str()) == Some("MagicalEntangle") {
                                    if let Some(rec) = co.get("record") {
                                        if let Some(fvs) = rec.as_object().get("field_value") {
                                            for fv in fvs.as_array() {
                                                let fo = fv.as_object();
                                                let field_idx = fo.get("field").and_then(|f| if f.is_int() { Some(f.as_int()) } else { None });
                                                if field_idx == Some(0) {
                                                    if let Some(val) = fo.get("value") {
                                                        let expr = val.as_object().get("expression").unwrap_or(val);
                                                        let (a, v) = extract_arrow_record(expr.as_object());
                                                        arg_expr = a;
                                                        value_expr = v;
                                                    }
                                                } else if field_idx == Some(1) {
                                                    if let Some(val) = fo.get("value") {
                                                        entangle_var = Some(val.as_object().get("expression").unwrap_or(val).clone());
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            if let (Some(arg_e), Some(val_e)) = (&arg_expr, &value_expr) {
                                // Handle arrow syntax (i -> expr) for Array
                                let dialect_name = self.dialect.name();
                                let arg_sql = self.convert_to_sql(arg_e)?;
                                let value_sql = self.convert_to_sql(val_e)?;

                                let result_sql = match dialect_name {
                                    "sqlite" => {
                                    // For SQLite: Array({arg: a, value: v})
                                    // With MagicalEntangle:
                                    //   ArgMin(JSON_EXTRACT(MagicalEntangle(JSON_OBJECT('arg', a, 'value', v), cor), "$.value"),
                                    //          JSON_EXTRACT(MagicalEntangle(JSON_OBJECT('arg', a, 'value', v), cor), "$.arg"), null)
                                    // Without MagicalEntangle:
                                    //   ArgMin(v, a, null)
                                    let (final_value, final_arg) = if let Some(evar) = &entangle_var {
                                        // With correlation: use JSON_OBJECT structure
                                        let evar_sql = self.convert_to_sql(evar)?;
                                        let json_obj = format!("JSON_OBJECT('arg', {}, 'value', {})", arg_sql, value_sql);
                                        let entangled = format!("MagicalEntangle({}, {})", json_obj, evar_sql);
                                        let extract_value = format!("JSON_EXTRACT({}, \"$.value\")", entangled);
                                        let extract_arg = format!("JSON_EXTRACT({}, \"$.arg\")", entangled);
                                        (extract_value, extract_arg)
                                    } else {
                                        // No correlation: just use value and arg directly
                                        (value_sql.clone(), arg_sql.clone())
                                    };
                                    Some(format!("ArgMin({}, {}, null)", final_value, final_arg))
                                    }
                                    "bigquery" => {
                                        let item = self.dialect.as_element(&self.value_type(val_e)).unwrap_or("{0}").replace("{0}", &value_sql);
                                        let key = self.dialect.library_helper("SynalogAscending", &self.value_type(arg_e));
                                        let key = key.unwrap_or_else(|| self.built_in_functions["SynalogAscending"].clone()).replace("{0}", &arg_sql);
                                        Some(format!("ARRAY_AGG({item} order by {key})"))
                                    }
                                    "duckdb" | "psql" | "trino" | "presto" => Some(format!("ARRAY_AGG({} order by {})", value_sql, arg_sql)),
                                    // Spark/Databricks COLLECT_LIST has no in-aggregate ORDER BY,
                                    // so collect STRUCT pairs, sort by arg, project value.
                                    "databricks" => Some(format!(
                                        "TRANSFORM(ARRAY_SORT(COLLECT_LIST(STRUCT({} AS arg, {} AS value))), s -> s.value)",
                                        arg_sql, value_sql
                                    )),
                                    // groupArray skips nulls: the pairs are collected
                                    // in tuples, sorted by their key.
                                    "clickhouse" => Some(format!("if(count() = 0, NULL, arrayMap(synalog_t -> synalog_t.2, arraySort(synalog_t -> synalog_t.1, groupArray(tuple({}, {})))))", arg_sql, value_sql)),
                                    _ => None,
                                };
                                if let Some(sql) = result_sql {
                                    results.push(sql);
                                    continue;
                                }
                                // Fall through for other dialects
                            }
                            // Fall through to default handling if not arrow or not SQLite
                            if let Some(tmpl) = self.built_in_functions.get(pred_name) {
                                tasks.push(Task::Combine(CK::Template(tmpl.clone()), num_args));
                            } else {
                                tasks.push(Task::Combine(CK::FunctionCall(pred_name.to_string()), num_args));
                            }
                            for (_, e) in indexed.iter().rev() {
                                tasks.push(Task::Eval(e));
                            }
                            continue;
                        } else if num_args == 2 && (pred_name == "is" || pred_name == "is not") {
                            // `x is y` compares two values as values: a null
                            // is a null, and differs from any other value
                            // (`x is null` is SQL's null test). `==` keeps
                            // SQL's meaning, under which a null equals nothing.
                            let sides: Vec<&Json> = named.iter().map(|(_, e)| *e).chain(indexed.iter().map(|(_, e)| *e)).collect();
                            let ty = sides.iter()
                                .map(|e| self.value_type(e))
                                .find(|t| *t != Type::Any)
                                .unwrap_or(Type::Any);
                            let template = match (pred_name == "is", self.dialect.same_nested(&ty)) {
                                (true, Some(same)) => same,
                                (false, Some(same)) => format!("NOT ({same})"),
                                (true, None) => self.dialect.equal_values(&ty).to_string(),
                                (false, None) => self.dialect.distinct_values(&ty).to_string(),
                            };
                            let template = self.constants_apart(self.beside_nan(self.keys_with_one_zero(pred_name, &template, sides[0], sides[1]), &sides), &sides);
                            tasks.push(Task::Combine(CK::NullSafe(pred_name == "is", template), 2));
                        } else if let Some(value) = (self.dialect.name() == "clickhouse").then(|| Arithmetic::constant(expr)).flatten() {
                            // Each step is of a larger unsigned type there, up to
                            // one that has none in common with a signed one.
                            results.push(self.dialect.integer_literal(&value.to_string()));
                            continue;
                        } else if let Some((arithmetic, operands)) =
                            self.dialect.checks_overflow().then(|| {
                                // A product of decimals has a check of its own.
                                let apart = |e: &Json| call_of(e).is_some_and(|(name, _)| self.dialect.of_decimals(name).is_some())
                                    && self.number(e) == Some(Number::Decimal);
                                Arithmetic::to_check(expr, |e| self.number(e), &apart)
                            }).flatten()
                        {
                            tasks.push(Task::Combine(CK::Arithmetic(arithmetic), operands.len()));
                            tasks.extend(operands.into_iter().rev().map(Task::Eval));
                            continue;
                        } else if num_args == 2 && self.built_in_infix_operators.contains_key(pred_name) {
                            // When we have exactly 2 args and the predicate is an infix operator,
                            // prefer the infix template (e.g. `-` with left/right should be
                            // subtraction, not unary negation).
                            let sides: Vec<&Json> = indexed.iter().map(|(_, e)| *e).chain(named.iter().map(|(_, e)| *e)).collect();
                            let tmpl = &self.compared_with_nan(pred_name, sides[0], sides[1])
                                .map_or_else(|| self.keys_with_one_zero(pred_name, &self.built_in_infix_operators[pred_name], sides[0], sides[1]), str::to_string);
                            let tmpl = &match pred_name {
                                "==" | "!=" | "<" | "<=" | ">" | ">=" => self.constants_apart(self.beside_nan(tmpl.clone(), &sides), &sides),
                                _ => tmpl.clone(),
                            };
                            // A list sought in a list of lists.
                            let sought = self.value_type(sides[0]);
                            let nested = (pred_name == "in" && is_nested(&sought)).then(|| self.dialect.of_nested("in", &sought, None)).flatten();
                            let tmpl = &match self.dialect.as_element(&sought) {
                                _ if nested.is_some() => self.sought_in_one_type(nested.unwrap_or_default(), sides[0], sides[1]),
                                Some(element) if pred_name == "in" && self.dialect.name() == "psql" => tmpl.replace("{0}", element),
                                _ => tmpl.clone(),
                            };
                            // `null = ANY('{}')` is false: null, as elsewhere. An
                            // array that has a value says so itself, and is
                            // left to the indexes.
                            let has_value = || written_elements(sides[1]).iter().any(|e| e.as_object().contains_key("literal") && !is_null(e));
                            let tmpl = &match pred_name == "in" && self.dialect.name() == "psql" && !has_value() {
                                true => format!("CASE WHEN {{0}} IS NOT NULL THEN {tmpl} END"),
                                false => tmpl.clone(),
                            };
                            let tmpl = &match self.dialect.remainder_of_fractions() {
                                Some(of_fractions) if pred_name == "%" && !sides.iter().all(|e| self.number(e) == Some(Number::Int)) => {
                                    match self.number(expr).is_some_and(in_float) {
                                        true => format!("CAST({of_fractions} AS {})", self.dialect.double_type()),
                                        false => of_fractions.to_string(),
                                    }
                                }
                                _ => tmpl.clone(),
                            };
                            let of_fractions = match self.number(expr) {
                                Some(Number::Decimal) => self.dialect.of_decimals(pred_name),
                                Some(number) if in_float(number) => self.dialect.of_floats(pred_name),
                                _ => None,
                            };
                            let tmpl = &of_fractions.map_or_else(|| tmpl.clone(), str::to_string);
                            tasks.push(Task::Combine(CK::TemplateParens(self.of_null_lists(pred_name, &sides, tmpl.clone())), 2));
                        } else if pred_name == "Format" && self.dialect.format_uses_concat() {
                            // PrestoDB has no FORMAT/printf function; lower
                            // `Format("…%s…", a, …)` to a `||` concat chain.
                            tasks.push(Task::Combine(CK::FormatConcat, num_args));
                        } else if let Some(tmpl) = self.built_in_functions.get(pred_name) {
                            // Validate arity range for built-in functions.
                            if let Some(reason) = built_in_arity_error(pred_name, num_args) {
                                return Err(CompileError::new(reason, ""));
                            }
                            let given: Vec<&Json> = indexed.iter().map(|(_, e)| *e).collect();
                            if pred_name == "Quantile" {
                                quantile_fraction(indexed.get(1).map(|(_, e)| *e))?;
                            }
                            if matches!(pred_name, "Element" | "ValueOfUnnested" | "Mode") {
                                tasks.push(Task::Combine(CK::JsonScalar(self.value_type(expr), self.number(expr)), 1));
                            }
                            if pred_name == "Element" {
                                if let Some(template) = self.dialect.of_element(&self.value_type(expr), self.number(expr)) {
                                    tasks.push(Task::Combine(CK::Template(template), 1));
                                }
                            }
                            if let Some(template) = indexed.first().and_then(|(_, e)| self.of_nested(pred_name, e)) {
                                tasks.push(Task::Combine(CK::Template(self.of_null_lists(pred_name, &given, template)), indexed.len()));
                                tasks.extend(indexed.iter().rev().map(|(_, e)| Task::Eval(e)));
                                continue;
                            }
                            let floats = indexed.first().is_some_and(|(_, e)| self.is_float_value(e));
                            let whole = indexed.iter().all(|(_, e)| self.number(e) == Some(Number::Int));
                            let tmpl = match (pred_name, indexed.len()) {
                                ("Div", 2) if whole => self.dialect.whole_division(),
                                // The opposite, and not the difference of two.
                                ("-", 1) => tmpl,
                                // As it is: the engine's own may go through a float.
                                ("Floor" | "Ceil" | "Ceiling" | "Trunc" | "Round", 1) if whole => "{0}",
                                _ if floats => self.dialect.of_floats(pred_name).unwrap_or(tmpl),
                                _ if self.number(expr) == Some(Number::Decimal) => self.dialect.of_decimals(pred_name).unwrap_or(tmpl),
                                _ => tmpl,
                            };
                            let tmpl = match indexed.first() {
                                Some((_, e)) if self.dialect.zeros_apart(pred_name) => {
                                    tmpl.replace("%s", "{0}").replace("{0}", &self.one_zero(pred_name, e, "{0}"))
                                }
                                _ => tmpl.to_string(),
                            };
                            tasks.push(Task::Combine(CK::Template(self.of_null_lists(pred_name, &given, tmpl)), num_args));
                        } else if self.built_in_infix_operators.contains_key(pred_name) {
                            if pred_name.chars().next().map(|c| c.is_ascii_uppercase()).unwrap_or(false) {
                                tasks.push(Task::Combine(CK::FunctionCall(pred_name.to_ascii_uppercase()), num_args));
                            } else {
                                return Err(CompileError::new(
                                    format!("Unknown function or predicate: {}; define it with a rule, or fix its name", pred_name), ""));
                            }
                        } else if let Some(translator) = self.subquery_translator {
                            if let Ok(table) = translator.translate_table(pred_name, Some(&self.vocabulary)) {
                                if fvs.is_empty() {
                                    results.push(format!("(SELECT {} FROM {})", self.value_field, table));
                                    continue;
                                }
                                tasks.push(Task::Combine(CK::UserPredicate(table), num_args));
                            } else if pred_name.chars().next().map(|c| c.is_ascii_uppercase()).unwrap_or(false) {
                                tasks.push(Task::Combine(CK::FunctionCall(pred_name.to_ascii_uppercase()), num_args));
                            } else {
                                return Err(CompileError::new(
                                    format!("Unknown function or predicate: {}; define it with a rule, or fix its name", pred_name), ""));
                            }
                        } else if pred_name.chars().next().map(|c| c.is_ascii_uppercase()).unwrap_or(false) {
                            tasks.push(Task::Combine(CK::FunctionCall(pred_name.to_ascii_uppercase()), num_args));
                        } else {
                            return Err(CompileError::new(
                                format!("Unknown function or predicate: {}; define it with a rule, or fix its name", pred_name), ""));
                        }

                        // Push arg evaluations in reverse order (first arg evaluated first)
                        let operand = |field: &str, e: &Json| {
                            let sides = || named.iter().map(|(_, e)| *e).chain(indexed.iter().map(|(_, e)| *e)).map(|e| self.value_type(e));
                            self.dialect.refuses_null_operands().then(|| null_operand(pred_name, field, self.value_type(e), sides())).flatten()
                        };
                        for (field, e) in named.iter().rev() {
                            if let Some(ty) = operand(field, e) {
                                tasks.push(Task::Combine(CK::TypedNull(ty), 1));
                            }
                            tasks.push(Task::Eval(e));
                        }
                        let in_floats = match pred_name {
                            "Coalesce" | "Ifnull" | "Greatest" | "Least" | "ArrayConcat" => {
                                self.in_one_type(&indexed.iter().map(|(_, e)| *e).collect::<Vec<_>>())
                            }
                            _ => vec![None; indexed.len()],
                        };
                        for (i, ((_, e), in_floats)) in indexed.iter().zip(in_floats).enumerate().rev() {
                            if let Some(template) = in_floats {
                                tasks.push(Task::Combine(CK::Template(template.to_string()), 1));
                            }
                            if let Some(ty) = operand(&format!("col{i}"), e) {
                                tasks.push(Task::Combine(CK::TypedNull(ty), 1));
                            }
                            tasks.push(Task::Eval(e));
                        }
                        continue;
                    }

                    // ── Record ──
                    if let Some(record) = obj.get("record") {
                        let fvs = record.as_object()["field_value"].as_array();
                        let mut fields: Vec<(String, Type)> = Vec::with_capacity(fvs.len());
                        let mut exprs: Vec<&Json> = Vec::with_capacity(fvs.len());
                        for fv in fvs {
                            let fo = fv.as_object();
                            let val = &fo["value"];
                            let e = val.as_object().get("expression").unwrap_or(val);
                            fields.push((fo["field"].as_str().to_string(), self.value_type(e)));
                            exprs.push(e);
                        }
                        self.hinted_fields(expr, &mut fields);
                        let n = exprs.len();
                        let numbers = exprs.iter().map(|e| self.numbers(e)).collect();
                        tasks.push(Task::Combine(CK::Record(fields, numbers), n));
                        for e in exprs.into_iter().rev() {
                            tasks.push(Task::Eval(e));
                        }
                        continue;
                    }

                    // ── Subscript ──
                    if let Some(sub) = obj.get("subscript") {
                        let so = sub.as_object();
                        let subscript = &so["subscript"];
                        let record_expr = &so["record"];

                        let sub_str = if subscript.is_object() {
                            subscript.as_object().get("literal").and_then(|lit| {
                                let lo = lit.as_object();
                                if let Some(s) = lo.get("the_string") {
                                    Some(s.as_str().to_string())
                                } else if let Some(n) = lo.get("the_number") {
                                    Some(n.as_int().to_string())
                                } else if let Some(sym) = lo.get("the_symbol") {
                                    Some(sym.as_object()["symbol"].as_str().to_string())
                                } else {
                                    None
                                }
                            })
                        } else {
                            Some(subscript.as_str().to_string())
                        };

                        // Optimization 1: if subscripting a record literal, return the field directly.
                        // Matches Python's optimization in ConvertToSql subscript handling.
                        if let Some(ref sub_field) = sub_str {
                            if let Some(rec) = record_expr.as_object().get("record") {
                                if let Some(fvs) = rec.as_object().get("field_value") {
                                    let mut found = false;
                                    for fv in fvs.as_array() {
                                        let fo = fv.as_object();
                                        if fo["field"].as_str() == sub_field {
                                            tasks.push(Task::Eval(
                                                fo["value"].as_object().get("expression")
                                                    .unwrap_or(&fo["value"])
                                            ));
                                            found = true;
                                            break;
                                        }
                                    }
                                    if found {
                                        continue;
                                    }
                                }
                            }

                            // Optimization 2: SubIfStruct — push subscript into implication branches.
                            // If all consequences are records, extract the field from each branch.
                            if let Some(impl_expr) = record_expr.as_object().get("implication") {
                                if let Some(new_expr) = sub_if_struct(impl_expr, sub_field) {
                                    tasks.push(Task::Eval(
                                        // Leak is safe: expression lives for duration of convert_to_sql
                                        Box::leak(Box::new(new_expr))
                                    ));
                                    continue;
                                }
                            }
                        }

                        // record_is_table is true only if:
                        // 1. record_expr is a simple variable
                        // 2. That variable is in the vocabulary
                        // 3. The vocabulary value is a simple table reference (no dot),
                        //    NOT a column reference like "table.column"
                        let record_is_table = record_expr.as_object().get("variable")
                            .and_then(|v| self.vocabulary.get(v.as_object()["var_name"].as_str()))
                            .map(|sql_ref| !sql_ref.contains('.'))
                            .unwrap_or(false);

                        if !record_is_table {
                            tasks.push(Task::Combine(CK::JsonScalar(self.value_type(expr), self.number(expr)), 1));
                        }
                        if sub_str.is_some() {
                            tasks.push(Task::Combine(CK::Subscript { sub_str, record_is_table }, 1));
                            tasks.push(Task::Eval(record_expr));
                        } else {
                            tasks.push(Task::Combine(CK::Subscript { sub_str: None, record_is_table }, 2));
                            tasks.push(Task::Eval(subscript));
                            tasks.push(Task::Eval(record_expr));
                        }
                        continue;
                    }

                    // ── Implication ──
                    if let Some(imp) = obj.get("implication") {
                        let io = imp.as_object();
                        let conditions = io["if_then"].as_array();
                        let has_otherwise = io.contains_key("otherwise");
                        let num_args = 2 * conditions.len() + if has_otherwise { 1 } else { 0 };
                        tasks.push(Task::Combine(CK::Implication { has_otherwise }, num_args));
                        // A branch reading a value of no known type out of a
                        // list or a record reads it as the implication's type.
                        let ty = self.value_type(expr);
                        let reads_json = |e: &Json| -> bool {
                            if ty == Type::Any || !e.is_object() {
                                return false;
                            }
                            let eo = e.as_object();
                            let element = eo.get("call").and_then(|c| c.as_object().get("predicate_name"))
                                .is_some_and(|n| matches!(n.as_str(), "Element" | "ValueOfUnnested"));
                            (element || eo.contains_key("subscript")) && self.value_type(e) == Type::Any
                        };
                        let branches: Vec<&Json> = conditions.iter().map(|c| &c.as_object()["consequence"]).chain(io.get("otherwise")).collect();
                        let in_floats = self.in_one_type(&branches);
                        if let Some(otherwise) = io.get("otherwise") {
                            if let Some(Some(template)) = in_floats.last() {
                                tasks.push(Task::Combine(CK::Template(template.to_string()), 1));
                            }
                            if reads_json(otherwise) {
                                tasks.push(Task::Combine(CK::JsonScalar(ty.clone(), self.number(expr)), 1));
                            }
                            tasks.push(Task::Eval(otherwise));
                        }
                        for (ct, in_floats) in conditions.iter().zip(&in_floats).rev() {
                            let cto = ct.as_object();
                            if let Some(template) = in_floats {
                                tasks.push(Task::Combine(CK::Template(template.to_string()), 1));
                            }
                            if reads_json(&cto["consequence"]) {
                                tasks.push(Task::Combine(CK::JsonScalar(ty.clone(), self.number(expr)), 1));
                            }
                            tasks.push(Task::Eval(&cto["consequence"]));
                            tasks.push(Task::Eval(&cto["condition"]));
                        }
                        continue;
                    }

                    // ── Aggregation ──
                    if let Some(agg) = obj.get("aggregation") {
                        if let Some(inner) = agg.as_object().get("expression") {
                            tasks.push(Task::Eval(inner));
                            continue;
                        }
                    }

                    // ── Combine ──
                    if let Some(combine) = obj.get("combine") {
                        results.push(self.convert_combine(combine)?);
                        continue;
                    }

                    // ── Unknown ──
                    let meaningful: Vec<&String> = obj.keys()
                        .filter(|k| *k != "expression_heritage" && *k != "type")
                        .collect();
                    if meaningful.is_empty() {
                        return Err(CompileError::new("Empty expression: this is a bug in synalog, please report it", ""));
                    }
                    return Err(CompileError::new(
                        format!("Unknown expression type: {:?}; this is a bug in synalog, please report it", meaningful), ""));
                }

                Task::Combine(kind, n) => {
                    let start = results.len() - n;
                    let args: Vec<String> = results.drain(start..).collect();
                    match kind {
                        CK::Template(template) => {
                            results.push(apply_template(&template, &args));
                        }
                        CK::TypedNull(ty) => {
                            let typed = args[0].eq_ignore_ascii_case("null").then(|| self.dialect.typed_null(&ty, None)).flatten();
                            results.push(typed.unwrap_or_else(|| args[0].clone()));
                        }
                        CK::NullSafe(is, template) => {
                            let r = if let Some(i) = args.iter().position(|a| a.eq_ignore_ascii_case("null")) {
                                // `x is null`, `x is not null` (or `null is x`,
                                // a null inlined): SQL's null test.
                                let op = if is { "IS" } else { "IS NOT" };
                                format!("{} {} {}", args[1 - i], op, args[i])
                            } else {
                                apply_template(&template, &args)
                            };
                            results.push(format!("({})", r));
                        }
                        CK::Arithmetic(arithmetic) => results.push(arithmetic.sql(&args, self.dialect)),
                        CK::TemplateParens(template) => {
                            let r = if template.contains("{left}") || template.contains("{right}") {
                                fill(&template, &["{left}", "{right}"], &args)
                            } else {
                                apply_template(&template, &args)
                            };
                            results.push(format!("({})", r));
                        }
                        // Note: PostgreSQL type suffixes (::type[]) are handled via type inference
                        // when enabled. The convert_to_json mode uses JSON array format.
                        CK::ArrayLiteral(array_phrase) => {
                            let items_str = args.join(", ");
                            results.push(if args.is_empty() {
                                self.dialect.empty_array_literal()
                            } else if array_phrase.contains("%s") {
                                array_phrase.replace("%s", &items_str)
                            } else if array_phrase.is_empty() {
                                format!("[{}]", items_str)
                            } else {
                                format!("{}({})", array_phrase, items_str)
                            });
                        }
                        // Note: PostgreSQL ROW type casting is handled via type inference.
                        // JSON_OBJECT style output is dialect-specific (handled in Dialect trait).
                        CK::Record(fields, numbers) => {
                            let mut pairs: Vec<Field> = fields.iter()
                                .zip(&numbers)
                                .zip(args.iter())
                                .map(|(((f, t), n), v)| (f.as_str(), v.as_str(), t, n.as_ref()))
                                .collect();
                            // By name on every engine: records are equal, and
                            // in order, whatever order their fields are written in.
                            pairs.sort_by_key(|(f, ..)| *f);
                            if let Some(st) = self.subquery_translator {
                                st.register_record_type(&Type::Record {
                                    fields: fields.iter().cloned().collect(),
                                    is_opened: false,
                                });
                            }
                            results.push(self.dialect.record_literal(&pairs));
                        }
                        // Subscript optimizations (record literal extraction, SubIfStruct) are in Eval phase above.
                        CK::Subscript { sub_str, record_is_table } => {
                            let (record_sql, sub_final) = if let Some(s) = sub_str {
                                (&args[0], s)
                            } else {
                                (&args[0], args[1].clone())
                            };
                            results.push(self.dialect.subscript(record_sql, &sub_final, record_is_table));
                        }
                        CK::JsonScalar(ty, number) => {
                            let sql = &args[0];
                            results.push(self.dialect.json_scalar(sql, &ty, number).unwrap_or_else(|| sql.clone()));
                        }
                        CK::Implication { has_otherwise } => {
                            let mut sql = "CASE".to_string();
                            let cond_count = if has_otherwise { n - 1 } else { n };
                            for i in (0..cond_count).step_by(2) {
                                sql.push_str(&format!(" WHEN {} THEN {}", args[i], args[i + 1]));
                            }
                            if has_otherwise {
                                sql.push_str(&format!(" ELSE {}", args[n - 1]));
                            }
                            sql.push_str(" END");
                            results.push(sql);
                        }
                        // Validation in Eval phase checks first arg is string literal.
                        CK::SqlExpr { positional_count, named_keys } => {
                            if args.is_empty() {
                                return Err(CompileError::new(
                                    "SqlExpr requires at least one argument", ""));
                            }
                            // Strip an optional DuckDB E'...' escape-string prefix before
                            // un-quoting, so SqlExpr templates aren't treated as data literals.
                            let template_src = args[0].strip_prefix('E').unwrap_or(&args[0]);
                            let template = template_src.trim_matches('\'').trim_matches('"');
                            // A quote of the template, doubled in its literal
                            // where the dialect escapes one so, is one quote.
                            let template = if self.dialect.str_literal("'") == "''''" {
                                template.replace("''", "'")
                            } else {
                                template.to_string()
                            };
                            // {0}, {1}, ... then {name}, ...: the arguments'
                            // layout, after the template.
                            let holes: Vec<String> = (0..positional_count).map(|i| i.to_string())
                                .chain(named_keys)
                                .map(|key| format!("{{{key}}}"))
                                .collect();
                            results.push(fill(&template, &holes, &args[1..]));
                        }
                        CK::Cast(func, boolean) => {
                            if args.len() != 2 {
                                return Err(CompileError::new(
                                    format!("{func} requires 2 arguments: write '{func}(value, \"TYPE\")'"), ""));
                            }
                            let type_name = args[1].trim_matches('\'').trim_matches('"');
                            // The type is pasted in unquoted: it must be a plain
                            // type name, proved unable to escape the CAST (the
                            // verifier reports this too, but a host may compile
                            // without verifying).
                            if !synalog_verified::cast::accepts(&type_name.chars().collect()) {
                                return Err(CompileError::new(
                                    format!("{}: '{}' is not a type name: write a type of letters, digits, '_', spaces and balanced '()<>'", func, type_name), ""));
                            }
                            let to = CastType::of(type_name);
                            let type_name = self.dialect.cast_type(type_name);
                            let value = match to {
                                CastType::Int(..) | CastType::Decimal(..) | CastType::Float if boolean => BOOLEAN_NUMBER.replace("{0}", &args[0]),
                                CastType::Text if boolean => self.dialect.boolean_to_string().unwrap_or("{0}").replace("{0}", &args[0]),
                                _ => args[0].clone(),
                            };
                            results.push(if func == "TryCast" {
                                self.dialect.try_cast(to, &type_name).replace("{0}", &value)
                            } else {
                                format!("CAST({} AS {})", value, type_name)
                            });
                        }
                        // Validation in Eval phase checks arg is string literal.
                        CK::FlagValue => {
                            if args.is_empty() {
                                return Err(CompileError::new(
                                    "FlagValue requires an argument: write 'FlagValue(\"name\")'", ""));
                            }
                            let flag_name = args[0].trim_matches('\'').trim_matches('"');
                            if let Some(value) = self.flag_values.get(flag_name) {
                                results.push(self.dialect.str_literal(value));
                            } else {
                                return Err(CompileError::new(
                                    format!("Undefined flag: {}; define it with @DefineFlag(\"{}\", value)", flag_name, flag_name), ""));
                            }
                        }
                        CK::FunctionCall(sql_name) => {
                            results.push(format!("{}({})", sql_name, args.join(", ")));
                        }
                        CK::UserPredicate(table) => {
                            let conditions: Vec<String> = args.iter().enumerate()
                                .map(|(i, a)| format!("col{} = {}", i, a))
                                .collect();
                            results.push(format!("(SELECT {} FROM {} WHERE {})",
                                self.value_field, table, conditions.join(" AND ")));
                        }
                        CK::Analytic(template) => {
                            results.push(fill_numbered(&template, &args));
                        }
                        CK::JoinComma => {
                            results.push(args.join(", "));
                        }
                        CK::FormatConcat => {
                            // args[0] is the format-string literal; args[1..]
                            // are the SQL expressions for its placeholders.
                            let fmt_sql = &args[0];
                            let values = &args[1..];
                            if !(fmt_sql.len() >= 2
                                && fmt_sql.starts_with('\'')
                                && fmt_sql.ends_with('\''))
                            {
                                return Err(CompileError::new(
                                    "Format on this engine requires a literal format string: write it in the call, 'Format(\"%s\", x)', or join the texts with '++'",
                                    "",
                                ));
                            }
                            // Strip the surrounding quotes and undo SQL '' escaping.
                            let inner = fmt_sql[1..fmt_sql.len() - 1].replace("''", "'");
                            let pieces = format_pieces(&inner).map_err(|e| CompileError::new(e, ""))?;
                            let wanted = pieces.iter().filter(|p| matches!(p, FormatPiece::Spec { .. })).count();
                            if wanted != values.len() {
                                return Err(CompileError::new(
                                    format!(
                                        "Format expects {} argument(s) for its placeholders, got {}: give one value per placeholder",
                                        wanted,
                                        values.len()
                                    ),
                                    "",
                                ));
                            }
                            let mut parts: Vec<String> = Vec::new();
                            let mut next = values.iter();
                            for piece in &pieces {
                                match piece {
                                    FormatPiece::Text(text) => parts.push(self.dialect.str_literal(text)),
                                    FormatPiece::Spec { .. } => {
                                        let value = next.next().expect("counted");
                                        parts.push(piece.render(value, self.dialect));
                                    }
                                }
                            }
                            results.push(if parts.is_empty() {
                                self.dialect.str_literal("")
                            } else {
                                parts.join(" || ")
                            });
                        }
                    }
                }
            }
        }

        debug_assert_eq!(results.len(), 1);
        Ok(results.pop().unwrap_or_default())
    }

    fn convert_variable(&self, var: &Json) -> CompileResult<String> {
        let var_name = var.as_object()["var_name"].as_str();
        if let Some(sql) = self.vocabulary.get(var_name) {
            Ok(sql.clone())
        } else {
            Err(CompileError::new(
                format!("Undefined variable: {}; give it a value in the body, with a predicate ('P(column: {})') or 'in'", var_name, var_name), var_name))
        }
    }

    /// Convert a combine (subquery) expression to SQL.
    ///
    /// PostgreSQL requires aggregating (combine) subqueries to be explicitly CAST to
    /// their result type, matching logica's `combine_psql_type` behavior
    /// (see logica compiler/expr_translate.py). The type is derived from the
    /// aggregation operator and its operand.
    fn convert_combine(&self, combine: &Json) -> CompileResult<String> {
        let translator = self.subquery_translator.ok_or_else(|| {
            CompileError::new("Combine expressions require a subquery translator: this is a bug in synalog, please report it", "")
        })?;
        if let Some(sql) = self.combine_of_lists(combine)? {
            return Ok(sql);
        }
        let sql = translator.translate_rule(combine, &self.vocabulary, &self.variable_types, true)?;
        if self.dialect.correlated_count_may_be_null() && combine_aggregate(combine).is_some_and(|a| a == "Count" || a == "ExactCount") {
            return Ok(format!("coalesce(({}), 0)", sql));
        }
        if self.dialect.name() == "psql" {
            if let Some(ty) = translator.combine_psql_type(combine) {
                return Ok(format!("CAST(({}) AS {})", sql, ty));
            }
        }
        Ok(format!("({})", sql))
    }

    /// A negation (`IsNull` of `combine Min= 1 :- body`) as an uncorrelated
    /// membership (`Dialect::negation_by_membership`): the outer values the
    /// body reads are keys, `(keys) NOT IN (SELECT ...)` of the body's rows.
    /// A key is the inner side of an `is` or `==` conjunct whose other side
    /// is a value of the outer row, or an outer value the body reads elsewhere,
    /// renamed to a variable of the body's own. A key compared by `=` (not
    /// `is`) matches no null, as `=` does: the outer value is not null. None
    /// when the body reads no outer value, or reads one it does not bind
    /// (`w > v`): the subquery stays correlated.
    fn negation_by_membership(&self, combine: &Json) -> CompileResult<Option<String>> {
        let Some(translator) = self.subquery_translator else { return Ok(None) };
        if self.within_correlated || combine_aggregate(combine).as_deref() != Some("Min") {
            return Ok(None);
        }
        // Their negation, a condition that is null being false, as no row.
        if let Some(conditions) = conditions_alone(combine) {
            let sql: CompileResult<Vec<String>> = conditions.iter().map(|c| self.convert_to_sql(c)).collect();
            if let Ok(sql) = sql {
                return Ok(Some(format!("NOT coalesce(({}), false)", sql.join(") AND ("))));
            }
        }
        let Some((rule, keys)) = self.membership(combine) else { return Ok(None) };
        let Ok(sql) = translator.translate_rule(&rule, &HashMap::new(), &self.variable_types, true) else {
            return Ok(None);
        };
        let mut values: Vec<String> = Vec::new();
        for (_, value, _) in &keys {
            values.push(self.convert_to_sql(value)?);
        }
        let guards: Vec<String> = keys.iter().zip(&values)
            .filter(|((_, _, is), _)| !is)
            .map(|(_, v)| format!("{} IS NOT NULL", v))
            .collect();
        // A key is compared as its text: `IN` converts the set's values to
        // the type of the outer one, which fails for a narrower type (UInt16
        // to UInt8) or a column of nulls only (Nothing). A number's text is
        // the same whatever its type (1 of UInt8, 1.0 of Float64: `1`).
        // The text of -0.0 is `-0`.
        let text = |v: &str| format!(
            "if(toTypeName({0}) LIKE '%Float%' AND CAST({0} AS Nullable(String)) = '-0', '0', CAST({0} AS Nullable(String)))", v);
        let outer: Vec<String> = values.iter().map(|v| text(v)).collect();
        let inner: Vec<String> = (0..keys.len()).map(|i| text(&format!("synalog_k{}", i))).collect();
        let tuple = if outer.len() == 1 { outer[0].clone() } else { format!("({})", outer.join(", ")) };
        let member = format!("{} IN (SELECT {} FROM ({}) AS synalog_m)", tuple, inner.join(", "), sql);
        Ok(Some(if guards.is_empty() {
            format!("NOT ({})", member)
        } else {
            format!("NOT ({} AND {})", guards.join(" AND "), member)
        }))
    }

    /// Whether a negation, `IsNull(combine Min= 1 :- body)`, is compiled as a
    /// subquery that reads the outer row, where the dialect asks for a
    /// membership: none is one of its rows.
    pub fn negation_stays_correlated(&self, combine: &Json) -> bool {
        !self.dialect.negation_by_membership() || (conditions_alone(combine).is_none() && self.membership(combine).is_none())
    }

    /// The rows of a negation's body and their keys, each its expression in
    /// the body, the outer value it equals, and whether a null equals a null.
    /// None when the body reads no outer value, or one it gives no value to.
    fn membership(&self, combine: &Json) -> Option<(Json, Vec<(Json, Json, bool)>)> {
        let co = combine.as_object();
        let conjuncts = conjuncts_of(combine)?;
        let outer = |e: &Json| -> Option<Json> { self.outer_value(e).then(|| e.clone()) };
        // (inner expression, outer value, null-safe)
        let mut keys: Vec<(Json, Json, bool)> = Vec::new();
        let mut renamed: Vec<(Json, String)> = Vec::new();
        let mut body: Vec<Json> = Vec::new();
        for conjunct in conjuncts.iter() {
            let pair = conjunct.as_object().get("predicate")
                .filter(|p| matches!(p.as_object()["predicate_name"].as_str(), "is" | "=="))
                .and_then(|p| {
                    let fvs = p.as_object()["record"].as_object()["field_value"].as_array();
                    let side = |i: usize| fvs.get(i).and_then(|fv| fv.as_object()["value"].as_object().get("expression")).cloned();
                    Some((p.as_object()["predicate_name"].as_str() == "is", side(0)?, side(1)?))
                });
            if let Some((is, left, right)) = pair {
                let found = match (outer(&left), outer(&right)) {
                    (None, Some(v)) if !self.mentions_vocabulary(&left) => Some((left, v)),
                    (Some(v), None) if !self.mentions_vocabulary(&right) => Some((right, v)),
                    _ => None,
                };
                if let Some((inner, variable)) = found {
                    keys.push((inner, variable, is));
                    continue;
                }
            }
            body.push(self.rename_vocabulary(conjunct, &mut renamed));
        }
        for (value, name) in &renamed {
            let inner = crate::json_obj! { "variable" => crate::json_obj! { "var_name" => name.clone() } };
            keys.push((inner, value.clone(), false));
        }
        if keys.is_empty() {
            return None;
        }
        let fields: Vec<Json> = keys.iter().enumerate().map(|(i, (inner, _, _))| crate::json_obj! {
            "field" => format!("synalog_k{}", i),
            "value" => crate::json_obj! { "expression" => inner.clone() },
        }).collect();
        let mut rule = co.clone();
        rule.insert("head".into(), crate::json_obj! {
            "predicate_name" => "Combine",
            "record" => crate::json_obj! { "field_value" => Json::Array(fields.into()) },
        });
        rule.insert("body".into(), crate::json_obj! {
            "conjunction" => crate::json_obj! { "conjunct" => Json::Array(body.into()) },
        });
        let rule = Json::Object(rule);
        let given = crate::verifier::VarCollector::positive_vars(&rule);
        renamed.iter().all(|(_, name)| given.contains(name)).then_some((rule, keys))
    }

    /// Whether an expression is a value of the outer row: a variable of the
    /// vocabulary, an element it unnests (`ValueOfUnnested(x)`), or what is
    /// computed of those alone (`i + 1`).
    fn outer_value(&self, expr: &Json) -> bool {
        let Json::Object(o) = expr else { return false };
        if o.contains_key("call") && self.mentions_vocabulary(expr) && self.reads_outer_alone(expr) {
            return true;
        }
        if let Some(v) = o.get("variable") {
            return self.vocabulary.contains_key(v.as_object()["var_name"].as_str());
        }
        o.get("call")
            .filter(|c| c.as_object()["predicate_name"].as_str() == "ValueOfUnnested")
            .and_then(|c| c.as_object()["record"].as_object()["field_value"].as_array().first().cloned())
            .and_then(|fv| fv.as_object()["value"].as_object().get("expression").cloned())
            .is_some_and(|e| self.outer_value(&e))
    }

    /// Whether every variable of an expression is of the vocabulary, and no
    /// rows of its own are read.
    fn reads_outer_alone(&self, expr: &Json) -> bool {
        match expr {
            Json::Object(o) => match o.get("variable") {
                Some(v) => self.vocabulary.contains_key(v.as_object()["var_name"].as_str()),
                None => !o.contains_key("combine") && o.values().all(|v| self.reads_outer_alone(v)),
            },
            Json::Array(a) => a.iter().all(|v| self.reads_outer_alone(v)),
            _ => true,
        }
    }

    /// Whether an expression reads a variable of the vocabulary (the outer row's).
    fn mentions_vocabulary(&self, expr: &Json) -> bool {
        match expr {
            Json::Object(o) => {
                if let Some(v) = o.get("variable") {
                    if self.vocabulary.contains_key(v.as_object()["var_name"].as_str()) {
                        return true;
                    }
                }
                o.values().any(|v| self.mentions_vocabulary(v))
            }
            Json::Array(a) => a.iter().any(|v| self.mentions_vocabulary(v)),
            _ => false,
        }
    }

    /// `expr` with each value of the outer row (`outer_value`) renamed to a
    /// variable of its own (`synalog_o0`, ...), the renamings added to
    /// `renamed`.
    fn rename_vocabulary(&self, expr: &Json, renamed: &mut Vec<(Json, String)>) -> Json {
        match expr {
            Json::Object(o) => {
                if self.outer_value(expr) {
                    let key = expr.to_string_fmt(false);
                    let fresh = match renamed.iter().find(|(v, _)| v.to_string_fmt(false) == key) {
                        Some((_, f)) => f.clone(),
                        None => {
                            let f = format!("synalog_o{}", renamed.len());
                            renamed.push((expr.clone(), f.clone()));
                            f
                        }
                    };
                    return crate::json_obj! { "variable" => crate::json_obj! { "var_name" => fresh } };
                }
                let mut copy = o.clone();
                for (k, v) in o.iter() {
                    copy.insert(k.clone(), self.rename_vocabulary(v, renamed));
                }
                Json::Object(copy)
            }
            Json::Array(a) => Json::Array(a.iter().map(|v| self.rename_vocabulary(v, renamed)).collect::<Vec<_>>().into()),
            _ => expr.clone(),
        }
    }

    /// This translator with variables of a lambda added to its vocabulary.
    pub fn scoped(&self, names: &[(String, String)]) -> ExprTranslator<'a> {
        let mut vocabulary = self.vocabulary.clone();
        for (variable, sql) in names {
            vocabulary.insert(variable.clone(), sql.clone());
        }
        ExprTranslator {
            vocabulary,
            dialect: self.dialect,
            built_in_functions: self.built_in_functions.clone(),
            built_in_infix_operators: self.built_in_infix_operators.clone(),
            variable_types: self.variable_types.clone(),
            type_hints: std::cell::RefCell::new(self.type_hints.borrow().clone()),
            flag_values: self.flag_values,
            subquery_translator: self.subquery_translator,
            value_field: self.value_field,
            within_correlated: self.within_correlated,
        }
    }

    /// Whether a combine is compiled as a subquery that reads the outer row.
    pub fn is_correlated(&self, combine: &Json) -> CompileResult<bool> {
        let mut read = std::collections::HashSet::new();
        crate::compiler::rule_translate::all_mentioned_variables_impl(combine, &mut read, true);
        Ok(read.iter().any(|v| self.vocabulary.contains_key(v)) && self.combine_of_lists(combine)?.is_none())
    }

    /// A combine over the elements of lists of the enclosing rule's row
    /// (`combine Max= y :- y in l, y > 1`), on Trino, Presto and Spark: a
    /// subquery unnesting a column of the outer query and filtering it is not
    /// supported on Trino and Presto ("Given correlated subquery is not
    /// supported"), nor on Spark an aggregate of both the outer row and the
    /// elements (`ArgMax= i -> Element(l, i)`). Its values are an array built
    /// with lambdas: `FILTER` for the conditions, `TRANSFORM` (and `FLATTEN`
    /// for several lists) for the values. Trino aggregates the array in a
    /// subquery that unnests it unfiltered, which it supports; Presto supports
    /// none, and applies array functions (as Trino and Spark do for ArgMax,
    /// ArgMin and Array). None when the combine reads a table or aggregates
    /// otherwise, as any other on Spark does.
    fn combine_of_lists(&self, combine: &Json) -> CompileResult<Option<String>> {
        let engine = self.dialect.name();
        if engine != "trino" && engine != "presto" && engine != "databricks" && engine != "clickhouse" {
            return Ok(None);
        }
        let co = combine.as_object();
        let Some(body) = co.get("body") else { return Ok(None) };
        let Some(conjuncts) = body.as_object().get("conjunction")
            .and_then(|c| c.as_object().get("conjunct")) else { return Ok(None) };
        let basis = Self::basis_functions(self.dialect);
        let mut lists: Vec<(String, Json)> = Vec::new();
        let mut conditions: Vec<Json> = Vec::new();
        for conjunct in conjuncts.as_array().iter() {
            let c = conjunct.as_object();
            if let Some(inclusion) = c.get("inclusion") {
                let io = inclusion.as_object();
                let variable = io.get("element")
                    .and_then(|e| e.as_object().get("variable"))
                    .map(|v| v.as_object()["var_name"].as_str().to_string());
                match variable {
                    Some(v) if !self.vocabulary.contains_key(&v) && lists.iter().all(|(w, _)| *w != v) => {
                        lists.push((v, io["list"].clone()));
                    }
                    _ => return Ok(None),
                }
            } else if let Some(predicate) = c.get("predicate") {
                let name = predicate.as_object()["predicate_name"].as_str().to_string();
                if !basis.contains(&name) {
                    return Ok(None);
                }
                conditions.push(crate::json_obj! { "call" => predicate.clone() });
            } else {
                return Ok(None);
            }
        }
        if lists.is_empty() {
            return Ok(None);
        }
        let head = co["head"].as_object();
        let fields = head["record"].as_object()["field_value"].as_array();
        if fields.len() != 1 {
            return Ok(None);
        }
        let Some(call) = fields[0].as_object()["value"].as_object().get("aggregation")
            .and_then(|a| a.as_object().get("expression"))
            .and_then(|e| e.as_object().get("call")) else { return Ok(None) };
        let aggregate = call.as_object()["predicate_name"].as_str().to_string();
        let arguments = call.as_object()["record"].as_object()["field_value"].as_array();
        if arguments.len() != 1 {
            return Ok(None);
        }
        let argument = arguments[0].as_object()["value"].as_object()["expression"].clone();
        // The argument's parts: `key -> value` for ArgMax, ArgMin and Array.
        let paired = matches!(aggregate.as_str(), "ArgMax" | "ArgMin" | "Array");
        let parts: Vec<Json> = if paired {
            let Some(arrow) = argument.as_object().get("call")
                .filter(|c| c.as_object()["predicate_name"].as_str() == "->") else { return Ok(None) };
            arrow.as_object()["record"].as_object()["field_value"].as_array().iter()
                .map(|fv| fv.as_object()["value"].as_object()["expression"].clone())
                .collect()
        } else if matches!(aggregate.as_str(), "Agg+" | "Avg" | "Max" | "Min" | "Count" | "List" | "Set") {
            vec![argument.clone()]
        } else {
            return Ok(None);
        };

        let names: Vec<(String, String)> = lists.iter().enumerate()
            .map(|(i, (v, _))| (v.clone(), format!("synalog_u{}", i)))
            .collect();
        let mut scoped = self.scoped(&names);
        for (variable, list) in &lists {
            if let Some(numbers) = scoped.numbers(list) {
                scoped.variable_types.numbers.insert(variable.clone(), numbers);
            }
            if let Type::List(element) = scoped.value_type(list) {
                scoped.variable_types.insert(variable.clone(), *element);
            }
        }
        let mut list_sql = Vec::new();
        let value = crate::json_obj! { "call" => call.clone() };
        for (variable, list) in &lists {
            let element = required_type(&value, variable).unwrap_or(Type::String);
            list_sql.push(scoped.array_of(list, &scoped.convert_to_sql(list)?, &element));
        }
        let mut condition_sql = Vec::new();
        for condition in &conditions {
            condition_sql.push(scoped.convert_to_sql(condition)?);
        }
        let n = lists.len();
        if engine == "clickhouse" {
            return Ok(Some(clickhouse_combine_of_lists(&aggregate, &names, &list_sql, &condition_sql, &{
                let mut parts_sql = Vec::new();
                for part in &parts {
                    parts_sql.push(scoped.one_zero(&aggregate, part, &scoped.convert_to_sql(part)?));
                }
                parts_sql
            }, &parts.iter().map(|p| scoped.value_type(p)).collect::<Vec<_>>(), self.dialect)));
        }
        let spark = engine == "databricks";
        let array = |items: &str| if spark { format!("ARRAY({})", items) } else { format!("ARRAY[{}]", items) };
        let empty = array("");
        let values = |value: &str| -> String {
            let last = &names[n - 1].1;
            let source = format!("COALESCE({}, {})", list_sql[n - 1], empty);
            let filtered = if condition_sql.is_empty() {
                source
            } else {
                format!("FILTER({}, {} -> {})", source, last, condition_sql.join(" AND "))
            };
            let mut sql = format!("TRANSFORM({}, {} -> {})", filtered, last, value);
            for i in (0..n - 1).rev() {
                sql = format!("FLATTEN(TRANSFORM(COALESCE({}, {}), {} -> {}))", list_sql[i], empty, names[i].1, sql);
            }
            sql
        };
        let mut arrays = Vec::new();
        for part in &parts {
            arrays.push(values(&scoped.convert_to_sql(part)?));
        }

        let picks_nested = matches!(aggregate.as_str(), "Max" | "Min") && is_nested(&scoped.value_type(&parts[0]));
        if spark && !paired && !picks_nested {
            return Ok(None); // joined (`Dialect::joins_subquery`)
        }
        if engine != "presto" && !paired && !picks_nested {
            // The aggregate of the unnested array, as in any combine.
            let columns: Vec<String> = (0..arrays.len()).map(|i| format!("synalog_c{}", i)).collect();
            let variables: Vec<(String, String)> = columns.iter()
                .map(|c| (format!("{} # array", c), format!("synalog_p.{}", c)))
                .collect();
            let variable = |i: usize| crate::json_obj! {
                "variable" => crate::json_obj! { "var_name" => variables[i].0.clone() }
            };
            let argument = variable(0);
            let aggregation = crate::json_obj! { "call" => crate::json_obj! {
                "predicate_name" => aggregate.clone(),
                "record" => crate::json_obj! { "field_value" => Json::Array(vec![
                    crate::json_obj! { "field" => 0i64, "value" => crate::json_obj! { "expression" => argument } },
                ].into()) },
            } };
            let mut unnested = self.scoped(&variables);
            unnested.variable_types.insert(variables[0].0.clone(), scoped.value_type(&parts[0]));
            if let Some(numbers) = scoped.numbers(&parts[0]) {
                unnested.variable_types.numbers.insert(variables[0].0.clone(), numbers);
            }
            let sql = unnested.convert_to_sql(&aggregation)?;
            // In rows of one column: a record is its columns otherwise.
            let rows: Vec<String> = arrays.iter().map(|a| match scoped.value_type(&parts[0]) {
                Type::Record { .. } => format!("TRANSFORM({}, synalog_e -> ROW(synalog_e))", a),
                _ => a.clone(),
            }).collect();
            return Ok(Some(format!(
                "(SELECT {} FROM UNNEST({}) AS synalog_p({}))",
                sql, rows.join(", "), columns.join(", "))));
        }

        // Presto, and a key with its value elsewhere: array functions, each
        // array bound once to a lambda's parameter.
        let bind = |items: &str, name: &str, body: String| -> String {
            format!("ELEMENT_AT(TRANSFORM({}, {} -> {}), 1)", array(items), name, body)
        };
        let known = |array: &str| format!("FILTER({}, synalog_v -> synalog_v IS NOT NULL)", array);
        let sql = match aggregate.as_str() {
            "Agg+" => bind(&known(&arrays[0]), "synalog_a", "IF(CARDINALITY(synalog_a) = 0, NULL, ARRAY_SUM(synalog_a))".to_string()),
            "Avg" => bind(&known(&arrays[0]), "synalog_a", "IF(CARDINALITY(synalog_a) = 0, NULL, ARRAY_AVERAGE(synalog_a))".to_string()),
            "Max" | "Min" if picks_nested => {
                let sorted = self.dialect.of_nested("Sort", &scoped.value_type(&parts[0]), None).unwrap_or("{0}".to_string());
                bind(&sorted.replace("{0}", &known(&arrays[0])), "synalog_a", format!(
                    "IF(CARDINALITY(synalog_a) = 0, NULL, ELEMENT_AT(synalog_a, {}))", if aggregate == "Max" { "-1" } else { "1" }
                ))
            }
            "Max" => format!("ARRAY_MAX({})", known(&arrays[0])),
            "Min" => format!("ARRAY_MIN({})", known(&arrays[0])),
            "Count" => format!("CARDINALITY(ARRAY_DISTINCT({}))", known(&arrays[0])),
            "List" => bind(&arrays[0], "synalog_a", "IF(CARDINALITY(synalog_a) = 0, NULL, synalog_a)".to_string()),
            "Set" => bind(&arrays[0], "synalog_a", format!(
                "IF(CARDINALITY(synalog_a) = 0, NULL, {})",
                match scoped.value_type(&parts[0]) {
                    ty if is_nested(&ty) => self.dialect.of_nested("Unique", &ty, None),
                    _ => None,
                }.unwrap_or("ARRAY_SORT(ARRAY_DISTINCT({0}))".to_string()).replace("{0}", "synalog_a"),
            )),
            _ => {
                // The positions of the values sorted by the key: descending
                // for ArgMax, nulls last. Of equal keys, by the value.
                let (before, after) = if aggregate == "ArgMax" { (">", "<") } else { ("<", ">") };
                let (key, value) = if aggregate == "Array" { ("synalog_a", "synalog_b") } else { ("synalog_b", "synalog_a") };
                // A NaN is the greatest number, equal to itself.
                let comes = |i: &str, operator: &str, j: &str| match self.dialect.compared_with_nan(operator, true, true) {
                    Some(template) => fill(template, &["{0}", "{1}"], &[i, j]),
                    None => format!("{} {} {}", i, operator, j),
                };
                // Trino and Presto compare no records nor lists that hold a
                // null: those of a type not known stay in the list's order.
                let attempt = |sql: String, ty: &Type| if spark || *ty != Type::Any { sql } else { format!("TRY({})", sql) };
                let part_types = [scoped.value_type(&parts[0]), scoped.value_type(&parts[1])];
                let ordered = |of: &str, equal: String| {
                    let (i, j) = (format!("ELEMENT_AT({}, synalog_i)", of), format!("ELEMENT_AT({}, synalog_j)", of));
                    let ty = &part_types[usize::from(of == "synalog_b")];
                    let (b, a) = if is_nested(ty) {
                        let (i, j) = (self.dialect.comparable(ty, &i), self.dialect.comparable(ty, &j));
                        (format!("{i} {before} {j}"), format!("{i} {after} {j}"))
                    } else {
                        (comes(&i, before, &j), comes(&i, after, &j))
                    };
                    let (b, a) = if of == key { (b, a) } else { (attempt(b, ty), attempt(a, ty)) };
                    format!(
                        "IF({i} IS NULL AND {j} IS NOT NULL, 1, IF({i} IS NOT NULL AND {j} IS NULL, -1, \
                         IF({b}, -1, IF({a}, 1, {equal}))))")
                };
                let equal = if aggregate == "Array" { "0".to_string() } else { ordered(value, "0".to_string()) };
                let order = format!("ARRAY_SORT(SEQUENCE(1, CARDINALITY({})), (synalog_i, synalog_j) -> {})", key, ordered(key, equal));
                let picked = if aggregate == "Array" {
                    format!("TRANSFORM({}, synalog_i -> ELEMENT_AT({}, synalog_i))", order, value)
                } else {
                    format!("ELEMENT_AT({}, ELEMENT_AT({}, 1))", value, order)
                };
                bind(&arrays[0], "synalog_a", bind(&arrays[1], "synalog_b",
                    format!("IF(CARDINALITY(synalog_a) = 0, NULL, {})", picked)))
            }
        };
        Ok(Some(sql))
    }

    /// Convert expression to SQL for GROUP BY context.
    /// Wraps string literals with `|| ''` and number literals with `+ 0`
    /// to satisfy PostgreSQL/DuckDB GROUP BY constraints.
    /// Matches Python's ConvertToSqlForGroupBy().
    pub fn convert_to_sql_for_group_by(&self, expression: &Json) -> CompileResult<String> {
        if let Some(lit) = expression.as_object().get("literal") {
            if lit.as_object().contains_key("the_string") {
                return Ok(format!("({} || '')", self.convert_to_sql(expression)?));
            }
            if lit.as_object().contains_key("the_number") {
                return Ok(format!("{} + 0", self.convert_to_sql(expression)?));
            }
            if lit.as_object().contains_key("the_null") || lit.as_object().contains_key("the_bool") {
                return Ok(self.dialect.string_cast(&self.convert_to_sql(expression)?));
            }
            if lit.as_object().contains_key("the_list") {
                return Ok(self.array_of(expression, &self.convert_to_sql(expression)?, &Type::String));
            }
        }
        Ok(self.dialect.group_key(&self.value_type(expression), &self.convert_to_sql(expression)?))
    }

    fn is_analytic_function(name: &str) -> bool {
        matches!(name,
            "CumulativeSum" | "CumulativeMax" | "CumulativeMin" |
            "WindowSum" | "WindowMax" | "WindowMin"
        )
    }

    fn analytic_template(name: &str) -> &'static str {
        match name {
            "CumulativeSum" =>
                "SUM({0}) OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)",
            "CumulativeMax" =>
                "MAX({0}) OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)",
            "CumulativeMin" =>
                "MIN({0}) OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)",
            "WindowSum" =>
                "SUM({0}) OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN {3} PRECEDING AND CURRENT ROW)",
            "WindowMax" =>
                "MAX({0}) OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN {3} PRECEDING AND CURRENT ROW)",
            "WindowMin" =>
                "MIN({0}) OVER (PARTITION BY {1} ORDER BY {2} ROWS BETWEEN {3} PRECEDING AND CURRENT ROW)",
            _ => unreachable!(),
        }
    }

    /// Return the set of all "basis" function names that the ExprTranslator can
    /// handle natively (without needing subquery translation), built once per
    /// dialect. Matches Python's `QL.BasisFunctions()`.
    pub fn basis_functions(dialect: &dyn Dialect) -> Arc<HashSet<String>> {
        static BASIS: OnceLock<Mutex<HashMap<&'static str, Arc<HashSet<String>>>>> = OnceLock::new();
        let cache = BASIS.get_or_init(|| Mutex::new(HashMap::new()));
        let mut cache = cache.lock().unwrap_or_else(|e| e.into_inner());
        cache.entry(dialect.name()).or_insert_with(|| Arc::new(Self::build_basis_functions(dialect))).clone()
    }

    fn build_basis_functions(dialect: &dyn Dialect) -> HashSet<String> {
        let mut names = HashSet::new();
        // Bulk functions
        for k in bulk_built_in_functions().keys() {
            names.insert(k.clone());
        }
        // Base built-in functions
        for k in base_built_in_functions().keys() {
            names.insert(k.to_string());
        }
        // Dialect-specific built-in functions
        for (k, _) in dialect.built_in_functions() {
            names.insert(k.to_string());
        }
        // Base infix operators
        for k in base_infix_operators().keys() {
            names.insert(k.to_string());
        }
        // Dialect-specific infix operators
        for (k, _) in dialect.infix_operators() {
            names.insert(k.to_string());
        }
        // Analytic functions
        names.insert("CumulativeSum".to_string());
        names.insert("CumulativeMax".to_string());
        names.insert("CumulativeMin".to_string());
        names.insert("WindowSum".to_string());
        names.insert("WindowMax".to_string());
        names.insert("WindowMin".to_string());
        // Special predicates handled inline
        names.insert("SqlExpr".to_string());
        names.insert("Cast".to_string());
        names.insert("TryCast".to_string());
        names.insert("FlagValue".to_string());
        names.insert("If".to_string());
        names.insert("Container".to_string());
        names.insert("In".to_string());
        names.insert("ValueOfUnnested".to_string());
        names.insert("MagicalEntangle".to_string());
        // Note: `=` is NOT a built-in function. It's a library predicate defined as
        // `=(left:, right:) = right :- left == right;` and must be inlined via
        // inline_predicate_values (like Python's InlinePredicateValues).
        names
    }
}

/// Apply a SQL template with positional arguments.
/// Supports `%s` (single substitution) and `{0}`, `{1}` (indexed).
/// The fraction of a `Quantile`, its second argument: a number literal from
/// 0 to 1, as the engines take it (ClickHouse's a constant parameter).
fn quantile_fraction(fraction: Option<&Json>) -> CompileResult<()> {
    let p = fraction.and_then(|f| f.as_object().get("literal"))
        .and_then(|l| l.as_object().get("the_number"))
        .map(|n| if n.is_int() {
            n.as_int() as f64
        } else if n.is_object() {
            n.as_object().get("number").and_then(|t| t.as_str().parse().ok()).unwrap_or(f64::NAN)
        } else {
            n.to_string_fmt(false).parse().unwrap_or(f64::NAN)
        });
    match p {
        Some(p) if (0.0..=1.0).contains(&p) => Ok(()),
        _ => Err(CompileError::new(
            "Quantile's fraction is a number from 0 to 1, written as a literal: `P90(x) = Quantile(x, 0.9);`",
            "",
        )),
    }
}

/// `template` with `{0}`, `{1}`, ... filled with `args`.
/// The type of values that have one: the first known whole, or known in part
/// (a null, and `[]`, tell less than the others).
fn first_known(types: impl Iterator<Item = Type>) -> Type {
    types.fold(Type::Any, merged)
}

/// The type `a`, completed by `b` where it says nothing (an empty list).
fn merged(a: Type, b: Type) -> Type {
    match (a, b) {
        (Type::Any, other) => other,
        (Type::List(a), Type::List(b)) => Type::List(Box::new(merged(*a, *b))),
        (Type::Record { mut fields, is_opened }, Type::Record { fields: others, .. }) => {
            for (name, ty) in fields.iter_mut() {
                if let Some(other) = others.get(name) {
                    *ty = merged(ty.clone(), other.clone());
                }
            }
            Type::Record { fields, is_opened }
        }
        (a, _) => a,
    }
}

fn fill_numbered(template: &str, args: &[String]) -> String {
    let holes: Vec<String> = (0..args.len()).map(|i| format!("{{{i}}}")).collect();
    fill(template, &holes, args)
}

fn apply_template(template: &str, args: &[String]) -> String {
    if template.contains("{0}") || template.contains("{1}") || template.contains("{2}") {
        fill_numbered(template, args)
    } else {
        // %s substitution: like Python's `f % ', '.join(args_list)`
        // If there's exactly one %s, join all args with ", " (Python behavior).
        // If there are multiple %s, replace one at a time.
        let pct_s_count = template.matches("%s").count();
        if pct_s_count == 1 && args.len() > 1 {
            // Single %s with multiple args: join all args
            template.replacen("%s", &args.join(", "), 1)
        } else {
            let mut result = String::with_capacity(template.len() + args.iter().map(|a| a.len()).sum::<usize>());
            let mut arg_idx = 0;
            let mut chars = template.chars().peekable();
            while let Some(c) = chars.next() {
                if c == '%' && chars.peek() == Some(&'s') {
                    chars.next(); // consume 's'
                    if arg_idx < args.len() {
                        result.push_str(&args[arg_idx]);
                        arg_idx += 1;
                    } else {
                        result.push_str("%s");
                    }
                } else {
                    result.push(c);
                }
            }
            result
        }
    }
}

/// SubIfStruct: optimize subscript of an implication.
/// If all consequences (and the otherwise) are syntactic records, push the subscript
/// into each branch and return a new implication expression. Returns None if not all
/// branches are records.
/// Matches Python's SubIfStruct() in expr_translate.py.
fn sub_if_struct(implication: &Json, subscript: &str) -> Option<Json> {
    let impl_obj = implication.as_object();
    let if_thens = impl_obj.get("if_then")?.as_array();
    let otherwise = impl_obj.get("otherwise")?;

    // Check that all consequences are records
    for if_then in if_thens {
        if !if_then.as_object().get("consequence")?.as_object().contains_key("record") {
            return None;
        }
    }
    if !otherwise.as_object().contains_key("record") {
        return None;
    }

    // Helper to extract a field value from a record's field_value array
    let get_field = |record_expr: &Json| -> Option<Json> {
        let fvs = record_expr.as_object().get("record")?
            .as_object().get("field_value")?.as_array();
        for fv in fvs {
            let fo = fv.as_object();
            if fo["field"].as_str() == subscript {
                return fo["value"].as_object().get("expression").cloned();
            }
        }
        None
    };

    // Build new if_thens with the field extracted from each consequence
    let mut new_if_thens = Vec::new();
    for if_then in if_thens {
        let ito = if_then.as_object();
        let consequence = ito.get("consequence")?;
        let field_expr = get_field(consequence)?;
        let mut new_it = crate::parser::JsonObject::new();
        new_it.insert("condition".into(), ito["condition"].clone());
        new_it.insert("consequence".into(), field_expr);
        new_if_thens.push(Json::Object(new_it));
    }

    let new_otherwise = get_field(otherwise)?;

    let mut new_impl = crate::parser::JsonObject::new();
    new_impl.insert("if_then".into(), Json::Array(new_if_thens));
    new_impl.insert("otherwise".into(), new_otherwise);

    let mut result = crate::parser::JsonObject::new();
    result.insert("implication".into(), Json::Object(new_impl));
    Some(Json::Object(result))
}

#[cfg(test)]
#[path = "expr_translate_test.rs"]
mod expr_translate_test;

/// A part of a printf-style format string: text, or a placeholder.
#[derive(Debug, PartialEq)]
enum FormatPiece {
    Text(String),
    /// `%[-0][width][.precision](s|d|f)`.
    Spec { left: bool, zero: bool, width: usize, precision: Option<usize>, conversion: char },
}

/// The pieces of a format string, for an engine without printf, which
/// renders each placeholder in SQL: `%s`, `%d`, `%f`, with a width, `0` or
/// `-` padding and a precision, and `%%`.
fn format_pieces(format: &str) -> Result<Vec<FormatPiece>, String> {
    let mut pieces = Vec::new();
    let mut text = String::new();
    let mut chars = format.chars().peekable();
    while let Some(c) = chars.next() {
        if c != '%' {
            text.push(c);
            continue;
        }
        if chars.peek() == Some(&'%') {
            chars.next();
            text.push('%');
            continue;
        }
        let (mut left, mut zero) = (false, false);
        while let Some(&f) = chars.peek() {
            match f {
                '-' => left = true,
                '0' => zero = true,
                _ => break,
            }
            chars.next();
        }
        let mut width = 0;
        while let Some(d) = chars.peek().and_then(|c| c.to_digit(10)) {
            width = width * 10 + d as usize;
            chars.next();
        }
        let mut precision = None;
        if chars.peek() == Some(&'.') {
            chars.next();
            let mut p = 0;
            while let Some(d) = chars.peek().and_then(|c| c.to_digit(10)) {
                p = p * 10 + d as usize;
                chars.next();
            }
            precision = Some(p);
        }
        let conversion = match chars.next() {
            Some(c @ ('s' | 'd' | 'f')) => c,
            other => {
                return Err(format!(
                    "Format on this engine supports %s, %d and %f placeholders (with a width, 0 or - padding and a precision), not %{}: write one of them",
                    other.map(String::from).unwrap_or_default()
                ))
            }
        };
        if !text.is_empty() {
            pieces.push(FormatPiece::Text(std::mem::take(&mut text)));
        }
        pieces.push(FormatPiece::Spec { left, zero: zero && !left, width, precision, conversion });
    }
    if !text.is_empty() {
        pieces.push(FormatPiece::Text(text));
    }
    Ok(pieces)
}

impl FormatPiece {
    /// The SQL text of a placeholder applied to `value`.
    fn render(&self, value: &str, dialect: &dyn Dialect) -> String {
        let FormatPiece::Spec { left, zero, width, precision, conversion } = self else {
            return String::new();
        };
        let literal = |t: &str| dialect.str_literal(t);
        let (integer, text_type, length) = dialect.format_types();
        let text = match conversion {
            'd' => format!("CAST(CAST({} AS {}) AS {})", value, integer, text_type),
            'f' => {
                let p = precision.unwrap_or(6);
                // The cast rounds to the precision, and keeps its zeros.
                format!("CAST(CAST({v} AS DECIMAL(38, {p})) AS {t})", v = value, p = p, t = text_type)
            }
            _ => value.to_string(),
        };
        if *width == 0 {
            return text;
        }
        // Padded to the width, never cut: LPAD and RPAD truncate.
        let pad = |padded: String| format!("(CASE WHEN {l}({t}) >= {w} THEN {t} ELSE {padded} END)", l = length, t = text, w = width, padded = padded);
        if *left {
            pad(format!("RPAD({}, {}, {})", text, width, literal(" ")))
        } else if *zero && *conversion != 's' {
            // Zeros go after the sign: -0042.
            pad(format!(
                "(CASE WHEN {v} < 0 THEN {minus} || LPAD(SUBSTR({t}, 2), {w1}, {zero}) ELSE LPAD({t}, {w}, {zero}) END)",
                v = value, t = text, w = width, w1 = width - 1, minus = literal("-"), zero = literal("0")
            ))
        } else {
            pad(format!("LPAD({}, {}, {})", text, width, literal(" ")))
        }
    }
}

#[cfg(test)]
mod format_tests {
    use super::*;

    #[test]
    fn format_pieces_read_every_placeholder() {
        let pieces = format_pieces("%s-%05d|%-3s|%.2f%%").unwrap();
        assert_eq!(pieces.len(), 8, "{:?}", pieces);
        assert_eq!(pieces[0], FormatPiece::Spec { left: false, zero: false, width: 0, precision: None, conversion: 's' });
        assert_eq!(pieces[2], FormatPiece::Spec { left: false, zero: true, width: 5, precision: None, conversion: 'd' });
        assert_eq!(pieces[4], FormatPiece::Spec { left: true, zero: false, width: 3, precision: None, conversion: 's' });
        assert_eq!(pieces[6], FormatPiece::Spec { left: false, zero: false, width: 0, precision: Some(2), conversion: 'f' });
        assert_eq!(pieces[7], FormatPiece::Text("%".to_string()));
    }

    #[test]
    fn format_pieces_refuse_other_conversions() {
        assert!(format_pieces("%x").is_err());
    }
}

impl<'a> ExprTranslator<'a> {
    /// The type of a value, from its form and the types of the rule's
    /// variables: a typed dialect declares a record's field types
    /// (`CAST(ROW(x) AS ROW(a double))`), and a number declared text comes
    /// back as text. `Any` when unknown.
    /// Which numbers `expr` holds, when it is known.
    pub fn numbers(&self, expr: &Json) -> Option<Numbers> {
        let columns = |predicate: &str, column: &str| self.subquery_translator.and_then(|t| t.column_numbers(predicate, column));
        numbers_of(expr, &self.variable_types.numbers, &columns)
    }

    /// The number `expr` is, or that the elements of a list are.
    pub fn number(&self, expr: &Json) -> Option<Number> {
        self.numbers(expr)?.number()
    }

    fn is_float_value(&self, expr: &Json) -> bool {
        self.number(expr) == Some(Number::Float)
    }

    /// Whether `expr` may be a NaN, next to a value that holds floats.
    fn may_be_nan(&self, expr: &Json) -> bool {
        !is_null(expr) && matches!(self.number(expr), None | Some(Number::Float))
    }

    /// The template that writes `e`, of type `ty`, in floats, next to values
    /// that are floats.
    pub fn in_floats(&self, e: &Json, ty: &Type) -> Option<&'static str> {
        // A small literal goes with a float as it is.
        let small = e.as_object().get("literal").and_then(|l| l.as_object().get("the_number"))
            .is_some_and(|n| n.to_string_fmt(false).trim_matches('"').parse::<u32>().is_ok());
        if small || is_null(e) || self.number(e).is_some_and(in_float) {
            return None;
        }
        self.dialect.in_floats(ty)
    }

    /// The templates that write the values one expression takes in one type: in
    /// floats if one is a float, records with the numbers they all hold.
    fn in_one_type(&self, values: &[&Json]) -> Vec<Option<String>> {
        let floats = values.iter().any(|e| self.number(e).is_some_and(in_float));
        let all = Numbers::of_all(values.iter().map(|e| self.numbers(e)));
        if values.iter().any(|e| matches!(self.value_type(e), Type::List(_))) {
            let casts = self.list_casts(values, None);
            if casts.iter().any(Option::is_some) {
                return casts;
            }
        }
        values.iter().map(|e| match floats {
            true => self.in_floats(e, &self.value_type(e)).map(str::to_string),
            false => self.as_record_of(e, &self.value_type(e), all.as_ref()),
        }).collect()
    }

    /// The templates that write the lists `values`, which meet, in one type
    /// (`Dialect::types_lists`); `element` is a value they may hold.
    fn list_casts(&self, values: &[&Json], element: Option<&Json>) -> Vec<Option<String>> {
        let of_element = element.map(|e| Type::List(Box::new(self.value_type(e))));
        let ty = match first_known(values.iter().map(|e| self.value_type(e)).chain(of_element)) {
            Type::Any => Type::List(Box::new(Type::Any)),
            ty => ty,
        };
        let numbers = Numbers::of_all(values.iter().copied().chain(element).map(|e| self.numbers(e)));
        values.iter()
            .map(|e| self.as_list(e, &ty, numbers.as_ref()).or_else(|| self.as_record_of(e, &ty, numbers.as_ref())))
            .collect()
    }

    /// The template that writes `e` as a list of type `ty` that holds `numbers`,
    /// if these are known: a cast to a guess would round decimals. A list that
    /// holds no value has no type of its own (`Dialect::types_empty_lists`).
    pub fn as_list(&self, e: &Json, ty: &Type, numbers: Option<&Numbers>) -> Option<String> {
        fn known(ty: &Type, numbers: Option<&Numbers>) -> bool {
            match ty {
                _ if numbers == Some(&Numbers::Nothing) => true,
                Type::Any => false,
                Type::Number => numbers.and_then(Numbers::number).is_some_and(|n| n != Number::Decimal),
                Type::List(inner) => known(inner, numbers),
                Type::Record { fields, .. } => fields.iter().all(|(name, ty)| known(ty, numbers.and_then(|n| n.field(name)))),
                _ => true,
            }
        }
        let own = self.value_type(e);
        let written = e.as_object().get("literal").is_some();
        let empty = self.dialect.types_empty_lists() && (written || !fully_known(&own)) && self.numbers(e) == Some(Numbers::Nothing);
        if !(empty || self.dialect.types_lists() && known(ty, numbers)) || !matches!(ty, Type::List(_)) {
            return None;
        }
        // `[]` and `null` are typed as they are written.
        let written = match e.as_object().get("literal").and_then(|l| l.as_object().get("the_list")) {
            Some(l) => l.as_object().get("element").is_none_or(|e| e.as_array().is_empty()).then(|| self.dialect.empty_array_literal()),
            None => is_null(e).then(|| "null".into()),
        };
        Some(match (ty, written) {
            (Type::List(element), Some(written)) if !self.dialect.types_lists() => {
                let element = if **element == Type::Any { &Type::String } else { element };
                self.dialect.typed_array(&written, element).unwrap_or_else(|| self.dialect.written_as_row_field(ty, numbers))
            }
            _ => self.dialect.as_row_field(ty, numbers),
        })
    }

    /// `template`, of `arguments`, null when one of those at `lists` is
    /// (`Dialect::of_null_lists`), which are given in one type.
    fn with_lists(&self, template: &str, lists: &[usize], arguments: &[&Json], element: Option<&Json>) -> Option<String> {
        let values: Vec<&Json> = lists.iter().filter_map(|i| arguments.get(*i).copied()).collect();
        let meet = values.len() > 1 || !values.iter().all(|e| fully_known(&self.value_type(e)));
        let casts = if meet { self.list_casts(&values, element) } else { Vec::new() };
        let bound = self.dialect.of_null_lists(template, lists);
        if bound.is_none() && casts.iter().all(Option::is_none) {
            return None;
        }
        let bound = bound.unwrap_or(template.to_string());
        let places: Vec<String> = lists.iter().map(|i| format!("{{{i}}}")).collect();
        let given: Vec<String> = places.iter().enumerate()
            .map(|(i, place)| casts.get(i).cloned().flatten().map_or(place.clone(), |c| c.replace("{0}", place)))
            .collect();
        Some(fill(&bound, &places, &given))
    }

    /// `sql`, the list `e`, as an array (`Dialect::list_or_empty`): of `element`s
    /// where its own type is not known.
    pub fn array_of(&self, e: &Json, sql: &str, element: &Type) -> String {
        let ty = Type::List(Box::new(element.clone()));
        let cast = if fully_known(&self.value_type(e)) { None } else { self.as_list(e, &ty, self.numbers(e).as_ref()) };
        match cast {
            Some(cast) => self.dialect.list_or_empty(&cast.replace("{0}", sql)),
            None if may_be_null_list(e) => self.dialect.list_or_empty(sql),
            None => sql.to_string(),
        }
    }

    /// The template that writes `e`, records of type `ty`, as records of
    /// `numbers`, when it holds others.
    pub fn as_record_of(&self, e: &Json, ty: &Type, numbers: Option<&Numbers>) -> Option<String> {
        if !self.dialect.typed_by_numbers(ty) || is_null(e) || !fully_known(ty) {
            return None;
        }
        let own = self.dialect.row_field_type(ty, self.numbers(e).as_ref());
        let of_all = self.dialect.row_field_type(ty, numbers);
        (own != of_all).then(|| self.dialect.as_row_field(ty, numbers))
    }

    /// The template that writes `e`, an element of a list of `ty`s written
    /// out, as the dialect holds it.
    fn as_element(&self, e: &Json, ty: &Type) -> Option<&'static str> {
        let literal = e.as_object().get("literal");
        // SQLite's JSON is still JSON when it was just written.
        if literal.is_some() && self.dialect.name() == "sqlite" {
            return None;
        }
        let template = self.dialect.as_element(ty)?;
        let empty = literal.and_then(|l| l.as_object().get("the_list"))
            .is_some_and(|l| l.as_object().get("element").is_none_or(|e| e.as_array().is_empty()));
        Some(match self.dialect.name() {
            "psql" if empty => "CAST('[]' AS jsonb)",
            "psql" if is_null(e) => "CAST(null AS jsonb)",
            _ => template,
        })
    }

    /// Whether an expression is a boolean, by its form or its type.
    fn is_boolean(&self, expr: &Json) -> bool {
        is_boolean_expression(expr) || self.value_type(expr) == Type::Bool
    }

    /// The template of a function of lists, null when one it is given is
    /// (`Dialect::of_null_lists`): a list written out never is.
    fn of_null_lists(&self, function: &str, arguments: &[&Json], template: String) -> String {
        let of_lists: &[usize] = match function {
            "Size" | "Element" | "Sort" | "Unique" | "Join" => &[0],
            "ArrayConcat" => &[0, 1],
            "in" => &[1],
            _ => return template,
        };
        let as_is = |e: &&Json| !may_be_null_list(e) && fully_known(&self.value_type(e));
        if of_lists.iter().filter_map(|i| arguments.get(*i)).all(as_is) {
            return template;
        }
        // A lone `%s` stands for all arguments (`apply_template`).
        let all = (0..arguments.len()).map(|i| format!("{{{i}}}")).collect::<Vec<_>>();
        let numbered = match template.matches("%s").count() {
            1 => template.replace("%s", &all.join(", ")),
            _ => all.iter().fold(template.clone(), |t, place| t.replacen("%s", place, 1)),
        };
        let element = (function == "in").then(|| arguments[0]);
        self.with_lists(&numbered, of_lists, arguments, element).unwrap_or(template)
    }

    /// The template of `function` over lists or records, given by `argument`:
    /// one of them, or a list of them.
    fn of_nested(&self, function: &str, argument: &Json) -> Option<String> {
        let ty = match (function, self.value_type(argument)) {
            ("List" | "Set" | "Max" | "Min" | "Count", ty) => ty,
            ("Sort" | "Unique" | "Element", Type::List(inner)) => *inner,
            _ => return None,
        };
        is_nested(&ty).then(|| self.dialect.of_nested(function, &ty, self.number(argument))).flatten()
    }

    /// `sql`, the values of `expr` that `function` reads, where -0.0 is 0.0.
    pub fn one_zero(&self, function: &str, expr: &Json, sql: &str) -> String {
        let fraction = matches!(self.number(expr), Some(Number::Float | Number::Finite | Number::Decimal))
            && expr.as_object().get("literal").is_none_or(|l| l.as_object().contains_key("the_list"));
        if !fraction || !self.dialect.zeros_apart(function) {
            return sql.to_string();
        }
        match self.value_type(expr) {
            _ if function == "Unique" => return self.dialect.list_with_one_zero().replace("{0}", sql),
            Type::List(inner) if is_nested(&inner) => return sql.to_string(),
            Type::List(_) => {
                let template = self.dialect.list_with_one_zero();
                return self.with_lists(&template, &[0], &[expr], None).unwrap_or(template).replace("{0}", sql);
            }
            Type::Record { .. } => return sql.to_string(),
            _ => {}
        }
        ONE_ZERO.replace("{0}", sql)
    }

    /// The template of `{0} op {1}`, which a join may hash. Not of a literal:
    /// the filter keeps its index.
    fn keys_with_one_zero(&self, op: &str, template: &str, left: &Json, right: &Json) -> String {
        let keys = self.keys_of_known_types(op, template, left, right);
        let ty = first_known([left, right].iter().map(|e| self.value_type(e)));
        if !is_nested(&ty) || is_null(left) || is_null(right) {
            return keys;
        }
        let casts = match ty {
            // ClickHouse has no comparison of a whole number in a record and a float.
            _ if self.dialect.types_lists() => {
                let all = Numbers::of_all([left, right].iter().map(|e| self.numbers(e)));
                [left, right].iter().map(|e| self.as_record_of(e, &ty, all.as_ref())).collect()
            }
            Type::List(_) => self.list_casts(&[left, right], None),
            _ => return keys,
        };
        let given: Vec<String> = casts.into_iter().enumerate()
            .map(|(i, cast)| cast.unwrap_or("{0}".to_string()).replace("{0}", &format!("{{{i}}}")))
            .collect();
        fill(&keys.replacen("%s", "{0}", 1).replacen("%s", "{1}", 1), &["{0}", "{1}"], &[&given[0], &given[1]])
    }

    fn keys_of_known_types(&self, op: &str, template: &str, left: &Json, right: &Json) -> String {
        let lists = [left, right].iter().any(|e| matches!(self.value_type(e), Type::List(_)));
        if lists && self.dialect.types_lists() && !is_null(left) && !is_null(right) {
            let ty = first_known([left, right].iter().map(|e| self.value_type(e)));
            let equal = self.dialect.equal_nested(&ty).or_else(|| self.with_lists("{0} = {1}", &[0, 1], &[left, right], None));
            if let Some(equal) = equal.filter(|_| matches!(op, "==" | "!=" | "is" | "is not")) {
                let equal = match op {
                    "is" | "is not" => format!("ifNull({equal}, isNull({{0}}) AND isNull({{1}}))"),
                    _ => equal,
                };
                return if matches!(op, "==" | "is") { equal } else { format!("NOT ({equal})") };
            }
        }
        if let "==" | "!=" = op {
            let ty = first_known([left, right].iter().map(|e| self.value_type(e)).filter(is_nested));
            let equal = is_nested(&ty).then(|| self.dialect.equal_nested(&ty)).flatten();
            if let Some(equal) = equal {
                return if op == "==" { equal } else { format!("NOT ({equal})") };
            }
        }
        if let Some(key) = self.list_key(op, left, right) {
            return template.replacen("%s", "{0}", 1).replacen("%s", "{1}", 1)
                .replace("{0}", &key)
                .replace("{1}", &key.replace("{0}", "{1}"));
        }
        if [left, right].iter().any(|e| e.as_object().contains_key("literal")) {
            return template.to_string();
        }
        template.replacen("%s", "{0}", 1).replacen("%s", "{1}", 1)
            .replace("{0}", &self.one_zero(op, left, "{0}"))
            .replace("{1}", &self.one_zero(op, right, "{1}"))
    }

    /// The key two lists are compared by in PostgreSQL, which has no operator
    /// between arrays of two types (`integer[]` and `numeric[]`): their JSON.
    fn list_key(&self, op: &str, left: &Json, right: &Json) -> Option<String> {
        if self.dialect.name() != "psql" {
            return None;
        }
        let (Type::List(left), Type::List(right)) = (self.value_type(left), self.value_type(right)) else { return None };
        let of = |t: &Type| matches!(t, Type::Any | Type::Number | Type::String | Type::Bool);
        (of(&left) && of(&right) && matches!(op, "==" | "!=" | "is" | "is not")).then(|| "to_jsonb({0})".to_string())
    }

    /// `template`, which seeks the list `{0}` in the list `{1}`, both given in
    /// one type where they hold other numbers and must (`Dialect::types_lists`).
    fn sought_in_one_type(&self, template: String, sought: &Json, list: &Json) -> String {
        let (own, held) = (self.numbers(sought), self.numbers(list));
        let ty = self.value_type(sought);
        if !self.dialect.types_lists() || !matches!(ty, Type::List(_)) || own == held {
            return template;
        }
        let all = Numbers::of_all([own, held]);
        let cast = |e, ty, place: &str| self.as_list(e, ty, all.as_ref()).map_or(place.to_string(), |cast| cast.replace("{0}", place));
        let given = [cast(sought, &ty, "{0}"), self.dialect.list_or_empty(&cast(list, &Type::list(ty.clone()), "{1}"))];
        fill(&template, &["{0}", "{1}"], &given)
    }

    /// `template`, a comparison of `sides`, each that is a constant list or
    /// record of floats in a subquery (`Dialect::hides_nested_constants`).
    fn constants_apart(&self, template: String, sides: &[&Json]) -> String {
        let constant = |e: &Json| {
            let mut read = HashSet::new();
            crate::compiler::rule_translate::all_mentioned_variables_impl(e, &mut read, true);
            read.is_empty() && is_nested(&self.value_type(e)) && self.numbers(e).is_some_and(|n| n.holds_float())
        };
        if !self.dialect.hides_nested_constants() || !sides.iter().any(|e| constant(e)) {
            return template;
        }
        let given: Vec<&str> = sides.iter().zip(["{0}", "{1}"]).zip(["(SELECT {0})", "(SELECT {1})"])
            .map(|((e, plain), apart)| if constant(e) { apart } else { plain })
            .collect();
        fill(&template.replacen("%s", "{0}", 1).replacen("%s", "{1}", 1), &["{0}", "{1}"], &given)
    }

    /// A comparison's template, a whole number beside what may be a NaN
    /// written as the dialect needs it.
    fn beside_nan(&self, template: String, sides: &[&Json]) -> String {
        let Some(whole) = self.dialect.whole_beside_nan() else {
            return template;
        };
        let written = sides.iter().any(|e| e.as_object().contains_key("literal"));
        (0..2).filter(|i| !written && self.number(sides[*i]) == Some(Number::Int) && self.is_float_value(sides[1 - i])).fold(template, |t, i| {
            let side = format!("{{{i}}}");
            t.replace(&side, &whole.replace("{0}", &side))
        })
    }

    /// A comparison `{0} op {1}` of floats under which a NaN is the greatest
    /// number and equal to itself, where the engine does not compare it so;
    /// None where SQL's says the same. Not `NOT ({0} <= {1})`, which
    /// ClickHouse reads as `>`. A column of unknown numbers is compared as it
    /// is: a check would cost each join and filter its index
    /// (`SynalogProgram::know_types` says which it holds in a database).
    fn compared_with_nan(&self, op: &str, left: &Json, right: &Json) -> Option<&'static str> {
        if !(self.is_float_value(left) || self.is_float_value(right)) {
            return None;
        }
        if op == "in" {
            return self.dialect.in_with_nan();
        }
        self.dialect.compared_with_nan(op, self.may_be_nan(left), self.may_be_nan(right))
    }

    pub fn value_type(&self, expr: &Json) -> Type {
        if !expr.is_object() {
            return Type::Any;
        }
        let o = expr.as_object();
        // What is written says less than its place, of an empty list in it.
        let in_place = |ty: Type| match self.type_hints.borrow().get(&node_key(expr)) {
            Some(expected) => merged(ty, expected.clone()),
            None => ty,
        };
        if let Some(rec) = o.get("record") {
            return in_place(self.record_type(rec));
        }
        if let Some(lit) = o.get("literal") {
            let lo = lit.as_object();
            if let Some(rec) = lo.get("the_record") {
                return in_place(self.record_type(rec));
            }
            if let Some(list) = lo.get("the_list") {
                let element = list.as_object().get("element").map(|e| first_known(e.as_array().iter().map(|x| self.value_type(x))));
                return in_place(Type::List(Box::new(element.unwrap_or(Type::Any))));
            }
            if lo.contains_key("the_number") {
                return Type::Number;
            }
            if lo.contains_key("the_bool") {
                return Type::Bool;
            }
            if lo.contains_key("the_string") {
                return Type::String;
            }
            return Type::Any;
        }
        if let Some(v) = o.get("variable") {
            let n = &v.as_object()["var_name"];
            let name = if n.is_string() { n.as_str().to_string() } else { n.to_string() };
            return self.variable_types.get(&name).cloned().unwrap_or(Type::Any);
        }
        if let Some(sub) = o.get("subscript") {
            let so = sub.as_object();
            let field = so.get("subscript")
                .filter(|s| s.is_object())
                .and_then(|s| s.as_object().get("literal"))
                .and_then(|l| l.as_object().get("the_symbol"))
                .map(|s| s.as_object()["symbol"].as_str().to_string());
            if let (Some(field), Some(record)) = (field, so.get("record")) {
                if let Type::Record { fields, .. } = self.value_type(record) {
                    return fields.get(&field).cloned().unwrap_or(Type::Any);
                }
            }
            return Type::Any;
        }
        if let Some(imp) = o.get("implication") {
            let io = imp.as_object();
            let branches = io.get("if_then").map(|b| b.as_array().clone()).unwrap_or_default();
            let consequences = branches
                .iter()
                .filter_map(|b| b.as_object().get("consequence").cloned())
                .chain(io.get("otherwise").cloned());
            return first_known(consequences.map(|c| self.value_type(&c)));
        }
        if let Some(combine) = o.get("combine") {
            let mut scope = self.scoped(&[]);
            for (variable, source) in body_variables(combine) {
                let ty = match source {
                    Source::Element(list) => match scope.value_type(list) {
                        Type::List(inner) => *inner,
                        _ => Type::Any,
                    },
                    Source::Value(value) => scope.value_type(value),
                    Source::Column(predicate, column) => {
                        self.subquery_translator.and_then(|t| t.column_type(predicate, &column)).unwrap_or(Type::Any)
                    }
                };
                scope.variable_types.insert(variable, ty);
            }
            return combine_value(combine).map_or(Type::Any, |value| scope.value_type(value));
        }
        if is_boolean_expression(expr) {
            return Type::Bool;
        }
        if is_text_expression(expr) {
            return Type::String;
        }
        // Of `key -> value`.
        let part = |i: usize| call_of(expr)
            .and_then(|(_, arguments)| call_of(arguments.first()?))
            .filter(|(name, _)| *name == "->")
            .and_then(|(_, parts)| parts.get(i).map(|e| self.value_type(e)))
            .unwrap_or(Type::Any);
        let Some(call) = o.get("call").filter(|c| c.is_object()) else { return Type::Any };
        let name = call.as_object()["predicate_name"].as_str().to_string();
        match name.as_str() {
            "ArgMax" | "ArgMin" => part(0),
            "ArgMaxK" | "ArgMinK" => Type::List(Box::new(part(0))),
            "Array" => Type::List(Box::new(part(1))),
            "List" | "Set" => Type::List(Box::new(
                call_of(expr).and_then(|(_, a)| a.first().map(|e| self.value_type(e))).unwrap_or(Type::Any),
            )),
            "Sort" | "Unique" | "ArrayConcat" => match first_known(call_of(expr).into_iter().flat_map(|(_, a)| a).map(|e| self.value_type(e))) {
                // A list, of whatever it holds.
                Type::Any => Type::List(Box::new(Type::Any)),
                ty => ty,
            },
            "Coalesce" | "Ifnull" | "Least" | "Greatest" | "ValueOfUnnested" | "Mode" | "Max" | "Min" | "AnyValue" | "SomeValue"
            | "CumulativeMax" | "CumulativeMin" | "WindowMax" | "WindowMin" => call.as_object()
                .get("record")
                .and_then(|r| r.as_object().get("field_value"))
                .map(|fvs| {
                    first_known(fvs.as_array().iter()
                        .filter_map(|fv| fv.as_object()["value"].as_object().get("expression").cloned())
                        .map(|e| self.value_type(&e)))
                })
                .unwrap_or(Type::Any),
            // A value tied to a combine's rows: the value's type.
            "MagicalEntangle" => call.as_object()
                .get("record")
                .and_then(|r| r.as_object().get("field_value"))
                .and_then(|fvs| fvs.as_array().first().cloned())
                .and_then(|fv| fv.as_object()["value"].as_object().get("expression").cloned())
                .map(|e| self.value_type(&e))
                .unwrap_or(Type::Any),
            "Element" => match call.as_object()
                .get("record")
                .and_then(|r| r.as_object().get("field_value"))
                .and_then(|fvs| fvs.as_array().first().cloned())
                .and_then(|fv| fv.as_object()["value"].as_object().get("expression").cloned())
                .map(|e| self.value_type(&e))
            {
                Some(Type::List(inner)) => *inner,
                _ => Type::Any,
            },
            _ => built_in_restrictions(&name, "synalog_value").unwrap_or(Type::Any),
        }
    }

    /// Note the type each list and record literal inside `expr` is expected
    /// to have: `expected` for `expr` itself, the field types of the record a
    /// value is in, the other list of an `ArrayConcat`, text for `Join`.
    fn hint_types(&self, expr: &Json, expected: &Type) {
        if !expr.is_object() {
            return;
        }
        let o = expr.as_object();
        let literal = o.get("literal").filter(|l| l.is_object()).map(|l| l.as_object());
        let record = o.get("record").or_else(|| literal.and_then(|l| l.get("the_record")));
        let null = literal.is_some_and(|l| l.contains_key("the_null") || l.contains_key("null"));
        let is_list_variable = (o.contains_key("variable") || null) && matches!(expected, Type::List(_))
            || null && matches!(expected, Type::Record { .. });
        // A null of no type is a whole number: no text goes with it.
        let text = (o.contains_key("variable") || null) && *expected == Type::String && self.dialect.refuses_null_operands();
        if literal.is_some_and(|l| l.contains_key("the_list")) || record.is_some() || is_list_variable || text {
            if *expected != Type::Any {
                self.type_hints.borrow_mut().entry(node_key(expr)).or_insert_with(|| expected.clone());
            }
        }
        if let Some(rec) = record {
            let fields = match expected {
                Type::Record { fields, .. } => Some(fields),
                _ => None,
            };
            for fv in rec.as_object()["field_value"].as_array() {
                let fo = fv.as_object();
                let val = &fo["value"];
                let e = val.as_object().get("expression").unwrap_or(val);
                let t = fo.get("field").filter(|f| f.is_string())
                    .and_then(|f| fields.and_then(|fs| fs.get(f.as_str())))
                    .cloned().unwrap_or(Type::Any);
                self.hint_types(e, &t);
            }
            return;
        }
        if let Some(list) = literal.and_then(|l| l.get("the_list")) {
            let element = match expected {
                Type::List(e) => (**e).clone(),
                _ => Type::Any,
            };
            if let Some(elements) = list.as_object().get("element") {
                let element = self.meeting(elements.as_array(), &element);
                for e in elements.as_array() {
                    self.hint_types(e, &element);
                }
            }
            return;
        }
        if let Some(call) = o.get("call").filter(|c| c.is_object()) {
            let c = call.as_object();
            let name = c.get("predicate_name").filter(|n| n.is_string()).map(|n| n.as_str()).unwrap_or("");
            let args: Vec<&Json> = c.get("record")
                .and_then(|r| r.as_object().get("field_value"))
                .map(|fvs| fvs.as_array().iter().map(|fv| {
                    let val = &fv.as_object()["value"];
                    val.as_object().get("expression").unwrap_or(val)
                }).collect())
                .unwrap_or_default();
            let text_list = Type::List(Box::new(Type::String));
            let together = match name {
                "==" | "!=" | "is" | "is not" => self.meeting(args.iter().copied(), &Type::Any),
                "Coalesce" => self.meeting(args.iter().copied(), expected),
                _ => Type::Any,
            };
            for (i, a) in args.iter().enumerate() {
                let t = match name {
                    // A list given with another takes the other's type.
                    "ArrayConcat" => {
                        let other = args.get(1 - i.min(1)).map(|x| self.value_type(x));
                        match other {
                            Some(Type::List(e)) if *e != Type::Any => Type::List(e),
                            _ if matches!(expected, Type::List(_)) => expected.clone(),
                            _ => text_list.clone(),
                        }
                    }
                    "Join" if i == 0 => text_list.clone(),
                    // Any list will do: its size or an element of none.
                    "Size" | "Element" if i == 0 => first_known([self.value_type(a), text_list.clone()].into_iter()),
                    // `l is null` tests for a null of any type.
                    _ if !is_null(a) => together.clone(),
                    _ => Type::Any,
                };
                self.hint_types(a, &t);
            }
            return;
        }
        if let Some(imp) = o.get("implication").filter(|i| i.is_object()) {
            let io = imp.as_object();
            let branches = io.get("if_then").map(|b| b.as_array().as_slice()).unwrap_or_default().iter();
            let values: Vec<&Json> = branches.filter_map(|b| b.as_object().get("consequence")).chain(io.get("otherwise")).collect();
            let expected = self.meeting(values.iter().copied(), expected);
            for value in values {
                self.hint_types(value, &expected);
            }
        }
    }

    /// The type of values that meet, where one of type `expected` is.
    fn meeting<'j>(&self, values: impl IntoIterator<Item = &'j Json>, expected: &Type) -> Type {
        first_known(std::iter::once(expected.clone()).chain(values.into_iter().map(|e| self.value_type(e))))
    }

    /// The field types of a record literal, completed by the type its place
    /// expects where its own say nothing (an empty list).
    fn hinted_fields(&self, expr: &Json, fields: &mut [(String, Type)]) {
        if let Some(Type::Record { fields: expected, .. }) = self.type_hints.borrow().get(&node_key(expr)) {
            for (name, t) in fields.iter_mut() {
                if let Some(e) = expected.get(name) {
                    *t = merged(t.clone(), e.clone());
                }
            }
        }
    }

    fn record_type(&self, record: &Json) -> Type {
        let mut fields = HashMap::new();
        for fv in record.as_object()["field_value"].as_array() {
            let fo = fv.as_object();
            let Some(field) = fo.get("field").filter(|f| f.is_string()) else { continue };
            let val = &fo["value"];
            let e = val.as_object().get("expression").unwrap_or(val);
            fields.insert(field.as_str().to_string(), self.value_type(e));
        }
        Type::Record { fields, is_opened: false }
    }
}

/// The key of an expression node among type hints: its address.
fn node_key(expr: &Json) -> usize {
    expr as *const Json as usize
}

/// Whether an expression is a number literal without a fraction (`65536`).
pub(crate) fn is_whole_number_literal(expr: &Json) -> bool {
    whole_number_literal(expr).is_some()
}

fn whole_number_literal(expr: &Json) -> Option<String> {
    if !expr.is_object() {
        return None;
    }
    let number = expr.as_object().get("literal")?.as_object().get("the_number")?;
    let number = if number.is_object() { number.as_object()["number"].as_str().to_string() } else { number.to_string() };
    number.trim_start_matches('-').bytes().all(|b| b.is_ascii_digit()).then_some(number)
}

/// The function a call names and its arguments, in order.
pub(crate) fn call_of(expr: &Json) -> Option<(&str, Vec<&Json>)> {
    let call = expr.as_object().get("call")?.as_object();
    let arguments = call["record"].as_object()["field_value"].as_array().iter()
        .map(|fv| fv.as_object()["value"].as_object().get("expression"))
        .collect::<Option<_>>()?;
    Some((call["predicate_name"].as_str(), arguments))
}

/// `+`, `-` and `*` of operands that are not, by their places.
enum Arithmetic {
    Operand(usize),
    Negated(Box<Arithmetic>),
    Of(char, Box<Arithmetic>, Box<Arithmetic>),
}

impl Arithmetic {
    /// The calculation `expr` is and its operands, when it may overflow: a
    /// step in whole numbers, unless all are written out and fit. What is
    /// `apart` is an operand.
    fn to_check<'b>(
        expr: &'b Json,
        number: impl Fn(&Json) -> Option<Number>,
        apart: &dyn Fn(&Json) -> bool,
    ) -> Option<(Checked, Vec<&'b Json>)> {
        let mut operands = Vec::new();
        let read = Self::read(expr, &mut operands, apart);
        let whole: Vec<Option<bool>> = operands.iter()
            .map(|o| if is_float(o) { Some(false) } else if is_whole_number_literal(o) { Some(true) } else { number(o).map(|n| n == Number::Int) })
            .collect();
        let overflows = !read.steps(&whole).is_empty() && read.value(&operands).is_none();
        overflows.then_some((Checked { calculation: read, whole }, operands))
    }

    /// The result of a calculation of whole numbers written out.
    fn constant(expr: &Json) -> Option<i64> {
        let mut operands = Vec::new();
        let read = Self::read(expr, &mut operands, &|_| false);
        if matches!(read, Self::Operand(_)) { None } else { read.value(&operands) }
    }

    fn read<'b>(expr: &'b Json, operands: &mut Vec<&'b Json>, apart: &dyn Fn(&Json) -> bool) -> Arithmetic {
        match call_of(expr).filter(|_| !apart(expr)) {
            Some((op @ ("+" | "-" | "*"), arguments)) if arguments.len() == 2 => {
                let left = Self::read(arguments[0], operands, apart);
                let right = Self::read(arguments[1], operands, apart);
                Self::Of(op.chars().next().unwrap(), Box::new(left), Box::new(right))
            }
            Some(("-", arguments)) if arguments.len() == 1 => {
                Self::Negated(Box::new(Self::read(arguments[0], operands, apart)))
            }
            _ => {
                operands.push(expr);
                Self::Operand(operands.len() - 1)
            }
        }
    }

    /// The result, when the operands are whole numbers written out and no
    /// step is past 64 bits.
    fn value(&self, operands: &[&Json]) -> Option<i64> {
        match self {
            Self::Operand(i) => whole_number_literal(operands[*i])?.parse().ok(),
            Self::Negated(value) => value.value(operands)?.checked_neg(),
            Self::Of(op, left, right) => {
                let (left, right) = (left.value(operands)?, right.value(operands)?);
                match op {
                    '+' => left.checked_add(right),
                    '-' => left.checked_sub(right),
                    _ => left.checked_mul(right),
                }
            }
        }
    }

    /// The operands, by their places.
    fn operands(&self) -> Vec<usize> {
        match self {
            Self::Operand(i) => vec![*i],
            Self::Negated(value) => value.operands(),
            Self::Of(_, left, right) => [left.operands(), right.operands()].concat(),
        }
    }

    /// The steps to check, given whether each operand is a whole number (None:
    /// not known). A step overflows in whole numbers only, and shows in what is
    /// computed of it when all of that is in whole numbers: a float hides it.
    fn steps(&self, whole: &[Option<bool>]) -> Vec<&Self> {
        let within = match self {
            Self::Operand(_) => return vec![],
            Self::Negated(value) => value.steps(whole),
            Self::Of(_, left, right) => [left.steps(whole), right.steps(whole)].concat(),
        };
        let operands = self.operands();
        if operands.iter().all(|i| whole[*i] == Some(true)) {
            vec![self]
        } else if operands.iter().any(|i| whole[*i] == Some(false)) {
            within
        } else {
            [vec![self], within].concat()
        }
    }

    fn write(&self, operands: &[String]) -> String {
        match self {
            Self::Operand(i) => operands[*i].clone(),
            Self::Negated(value) => format!("- ({})", value.write(operands)),
            Self::Of(op, left, right) => format!("({}) {} ({})", left.write(operands), op, right.write(operands)),
        }
    }

}

/// A calculation, with whether each of its operands is a whole number.
struct Checked {
    calculation: Arithmetic,
    whole: Vec<Option<bool>>,
}

impl Checked {
    /// The calculation, an error when it overflows. An operand that holds a
    /// check itself is named: written again in each check around it, it would
    /// grow with every level.
    fn sql(&self, operands: &[String], dialect: &dyn Dialect) -> String {
        let nested: Vec<usize> = (0..operands.len()).filter(|i| operands[*i].contains(OVERFLOW)).collect();
        let mut named = operands.to_vec();
        for i in &nested {
            named[*i] = format!("synalog_o{i}");
        }
        let floats: Vec<String> = named.iter().map(|o| format!("toFloat64({o})")).collect();
        let steps: Vec<Step> = self.calculation.steps(&self.whole).iter()
            .map(|step| Step {
                exact: step.write(&named),
                float: step.write(&floats),
                operands: step.operands().into_iter().map(|i| named[i].clone()).collect(),
            })
            .collect();
        let checked = dialect.checked_arithmetic(&self.calculation.write(&named), &steps);
        let bound: Vec<(&str, &str)> = nested.iter().map(|i| (named[*i].as_str(), operands[*i].as_str())).collect();
        if bound.is_empty() { checked } else { dialect.bind_values(&bound, &checked) }
    }
}

/// `{0}`, a boolean, as a number.
const BOOLEAN_NUMBER: &str = "(CASE WHEN {0} THEN 1 WHEN NOT {0} THEN 0 END)";

fn is_number_literal(expr: &Json) -> bool {
    expr.as_object().get("literal").is_some_and(|l| l.as_object().contains_key("the_number"))
}

/// Whether an expression is a float by its form.
fn is_float(expr: &Json) -> bool {
    (is_number_literal(expr) && !is_whole_number_literal(expr))
        || call_of(expr).is_some_and(|(name, _)| {
            matches!(name, "/" | "ToFloat64" | "Sqrt" | "Exp" | "Log" | "Sin" | "Cos" | "Tan" | "Asin" | "Acos" | "Atan"
                | "Atan2" | "Pi" | "Avg")
        })
}

/// Whether an expression is a boolean by its form: a boolean literal, a
/// comparison, a connective, a membership or a null test.
fn is_boolean_expression(expr: &Json) -> bool {
    if !expr.is_object() {
        return false;
    }
    let o = expr.as_object();
    if let Some(literal) = o.get("literal") {
        return literal.is_object() && literal.as_object().contains_key("the_bool");
    }
    let Some(call) = o.get("call").filter(|c| c.is_object()) else { return false };
    call.as_object().get("predicate_name").is_some_and(|name| {
        matches!(
            name.as_str(),
            "==" | "!=" | "<" | ">" | "<=" | ">=" | "&&" | "||" | "!" | "in" | "is" | "is not" | "IsNull" | "Like"
                | "ILike" | "StartsWith" | "EndsWith" | "RegexpContains"
        )
    })
}

/// The elements of a list written out.
fn written_elements(list: &Json) -> &[Json] {
    list.as_object().get("literal")
        .and_then(|l| l.as_object().get("the_list"))
        .and_then(|l| l.as_object().get("element"))
        .map_or(&[], |e| e.as_array().as_slice())
}

/// Whether a list may be null by its form.
pub(crate) fn may_be_null_list(list: &Json) -> bool {
    !list.as_object().get("literal").is_some_and(|l| l.as_object().contains_key("the_list"))
        && call_of(list).is_none_or(|(name, _)| name != "Range")
}

/// Whether an expression is text by its form: a string literal, or a call
/// of a function returning text.
fn is_text_expression(expr: &Json) -> bool {
    if !expr.is_object() {
        return false;
    }
    let o = expr.as_object();
    if let Some(literal) = o.get("literal") {
        return literal.is_object() && literal.as_object().contains_key("the_string");
    }
    let Some(call) = o.get("call").filter(|c| c.is_object()) else { return false };
    call.as_object().get("predicate_name").is_some_and(|name| {
        matches!(name.as_str(), "Substr" | "ToString" | "++" | "Upper" | "Lower" | "Format" | "Join"
            | "Replace" | "Trim" | "Lpad" | "Rpad" | "Repeat"
            | "RegexpExtract" | "RegexpReplace" | "FlagValue")
    })
}

/// The aggregate of a combine's single value (`combine Count= x :- ...`).
pub(crate) fn combine_aggregate(combine: &Json) -> Option<String> {
    Some(aggregate_call(combine)?["predicate_name"].as_str().to_string())
}

fn aggregate_call(combine: &Json) -> Option<&crate::parser::JsonObject> {
    let head = combine.as_object().get("head")?.as_object();
    let fields = head.get("record")?.as_object().get("field_value")?.as_array();
    let value = fields.first()?.as_object().get("value")?.as_object();
    Some(value.get("aggregation")?.as_object().get("expression")?.as_object().get("call")?.as_object())
}

/// What a combine aggregates.
pub(crate) fn aggregated_value(combine: &Json) -> Option<&Json> {
    aggregate_call(combine)?["record"].as_object()["field_value"].as_array().first()
}

/// The conditions and the predicates of a combine's body.
pub(crate) fn conjuncts_of(combine: &Json) -> Option<&crate::parser::JsonArray> {
    combine.as_object().get("body")
        .and_then(|b| b.as_object().get("conjunction"))
        .and_then(|c| c.as_object().get("conjunct"))
        .map(|c| c.as_array())
}

/// The body of a combine of conditions only, on values of the outer row
/// (`~IsNull(x)`). A condition is a comparison: a function's name may be a
/// predicate's.
fn conditions_alone(combine: &Json) -> Option<Vec<Json>> {
    const CONDITIONS: &[&str] = &["IsNull", "<", "<=", ">", ">=", "==", "!=", "is", "is not"];
    conjuncts_of(combine)?.iter().map(|c| {
        c.as_object().get("predicate")
            .filter(|p| CONDITIONS.contains(&p.as_object()["predicate_name"].as_str()))
            .map(|p| crate::json_obj! { "call" => p.clone() })
    }).collect::<Option<Vec<Json>>>().filter(|c| !c.is_empty())
}

/// `combine_of_lists` on ClickHouse, which decorrelates no subquery that
/// unnests a column of the outer row: the values are an array built with
/// lambdas (`arrayFilter` for the conditions, `arrayMap` for the values,
/// `arrayFlatten` for several lists), aggregated with array functions.
fn clickhouse_combine_of_lists(
    aggregate: &str,
    names: &[(String, String)],
    lists: &[String],
    conditions: &[String],
    parts: &[String],
    types: &[Type],
    dialect: &dyn Dialect,
) -> String {
    let n = lists.len();
    let values = |value: &str| -> String {
        let last = &names[n - 1].1;
        let filtered = if conditions.is_empty() {
            lists[n - 1].clone()
        } else {
            format!("arrayFilter({} -> {}, {})", last, conditions.join(" AND "), lists[n - 1])
        };
        let mut sql = format!("arrayMap({} -> {}, {})", last, value, filtered);
        for i in (0..n - 1).rev() {
            sql = format!("arrayFlatten(arrayMap({} -> {}, {}))", names[i].1, sql, lists[i]);
        }
        sql
    };
    let arrays: Vec<String> = parts.iter().map(|p| values(p)).collect();
    let bind = |items: &str, name: &str, body: String| -> String {
        format!("arrayElement(arrayMap({} -> {}, [{}]), 1)", name, body, items)
    };
    // The values known, of a type that is not nullable (arraySum and arrayAvg take no other).
    let known = |array: &str| format!("arrayMap(synalog_v -> assumeNotNull(synalog_v), arrayFilter(synalog_v -> synalog_v IS NOT NULL, {}))", array);
    let of_known = |f: &str| bind(&known(&arrays[0]), "synalog_a", format!("if(length(synalog_a) = 0, NULL, {}(synalog_a))", f));
    let of_values = |result: String| format!("if(length(synalog_a) = 0, NULL, {result})");
    let first_of = |at: &str| of_values(format!("arrayElement(synalog_a, {at})"));
    match aggregate {
        "Max" | "Min" if is_nested(&types[0]) => bind(
            &format!("arraySort(synalog_v -> {}, {})", dialect.comparable(&types[0], "synalog_v"), known(&arrays[0])),
            "synalog_a",
            first_of(if aggregate == "Max" { "-1" } else { "1" }),
        ),
        "Agg+" => bind(&known(&arrays[0]), "synalog_a", format!(
            "if(length(synalog_a) = 0, NULL, {})",
            clickhouse_checked("arraySum(synalog_a)", "arraySum(synalog_v -> toFloat64(synalog_v), synalog_a)"),
        )),
        "Avg" => of_known("arrayAvg"),
        // Both leave a NaN out, the greatest number.
        "Max" => bind(&known(&arrays[0]), "synalog_a", "if(length(synalog_a) = 0, NULL, if(arrayExists(synalog_v -> synalog_v <> synalog_v, synalog_a), \
            arrayFirst(synalog_v -> synalog_v <> synalog_v, synalog_a), arrayMax(synalog_a)))".to_string()),
        "Min" => bind(&known(&arrays[0]), "synalog_a", "if(length(synalog_a) = 0, NULL, if(arrayExists(synalog_v -> synalog_v = synalog_v, synalog_a), \
            arrayMin(arrayFilter(synalog_v -> synalog_v = synalog_v, synalog_a)), arrayMin(synalog_a)))".to_string()),
        "Count" => format!("length(arrayDistinct({}))", known(&arrays[0])),
        "List" => bind(&arrays[0], "synalog_a", of_values("synalog_a".to_string())),
        // In tuples: arrayDistinct leaves a null out.
        "Set" => bind(&arrays[0], "synalog_a", of_values(format!(
            "arraySort({}arrayMap(t -> t.1, arrayDistinct(arrayMap(x -> tuple(x), synalog_a))))",
            if is_nested(&types[0]) { format!("synalog_v -> {}, ", dialect.comparable(&types[0], "synalog_v")) } else { String::new() },
        ))),
        _ => {
            // The values sorted by their keys (nulls last), descending for ArgMax.
            let (keys, vals) = if aggregate == "Array" { (&arrays[0], &arrays[1]) } else { (&arrays[1], &arrays[0]) };
            let sort = if aggregate == "ArgMax" { "arrayReverseSort" } else { "arraySort" };
            // Whether the key is known, then whether it is a NaN: neither is ordered.
            let known_first = if aggregate == "ArgMax" { "isNotNull" } else { "isNull" };
            let (key_type, value_type) = if aggregate == "Array" { (&types[0], &types[1]) } else { (&types[1], &types[0]) };
            let rank = |v: &str, ty: &Type| if is_nested(ty) {
                format!("{known_first}({v}), 0, {}", dialect.comparable(ty, v))
            } else {
                format!("{known_first}({v}), ifNull({v} <> {v}, 0), if(ifNull({v} <> {v}, 0), NULL, {v})")
            };
            // Of equal keys, by the value.
            let by_value = if aggregate == "Array" { String::new() } else { format!(", {}", rank("synalog_x", value_type)) };
            let sorted = format!("{sort}((synalog_x, synalog_k) -> tuple({}{by_value}), {vals}, {keys})", rank("synalog_k", key_type));
            if aggregate == "Array" {
                bind(&sorted, "synalog_a", of_values("synalog_a".to_string()))
            } else {
                bind(&sorted, "synalog_a", first_of("1"))
            }
        }
    }
}
