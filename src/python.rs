// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Python bindings for synalog (PyO3).
//!
//! Exposed as the `_synalog` extension module, wrapped by the `synalog`
//! Python package in `python/synalog/__init__.py`.

use std::collections::{BTreeMap, HashMap};

use pyo3::exceptions::PyValueError;
use pyo3::prelude::*;

use crate::clingo::{limits, limits_fix, with_callers, outside, render::render, solve::solve, Fact};
use crate::compiler::annotations::{declared_engine as program_declared_engine, engine_for};
use crate::compiler::dialects;
use crate::compiler::universe::{SynalogProgram, Pagination, PlanStep};
use crate::parser::{front_matter as read_front_matter, parse_file, DeclaredType, Json, PredicateNames, SpanString};
use crate::prover::Beside;
use crate::verifier::{assertions_beside, builtin_function_names, column_types, dependencies as program_dependencies, reserved_predicate_names, assertion_check, validate, AssertionStatus};

fn map_err<E: std::fmt::Display>(e: E) -> PyErr {
    PyValueError::new_err(e.to_string())
}

/// An error that names predicates as they were written, not as imports renamed them.
fn written_err<E: std::fmt::Display>(names: &PredicateNames) -> impl Fn(E) -> PyErr + '_ {
    move |e| PyValueError::new_err(names.written(&e.to_string()))
}

fn parse_source(
    source: &str,
    file_name: Option<&str>,
    import_root: Option<Vec<String>>,
) -> PyResult<Json> {
    parse_file(source, file_name, &import_root.unwrap_or_default()).map_err(map_err)
}

/// Validate the engine argument against the known SQL dialects.
///
/// Produces a clear, self-contained error (not a "Compile error", since this is
/// also reached from the non-compiling `parse`/`check` entry points) listing the
/// supported engines.
fn check_engine(engine: Option<&str>) -> PyResult<()> {
    match engine {
        None => Ok(()),
        Some(engine) if dialects::SUPPORTED_ENGINES.contains(&engine) => Ok(()),
        Some(engine) => Err(PyValueError::new_err(format!(
            "Unsupported engine '{}'. Supported engines: {}; pass one of them.",
            engine,
            dialects::SUPPORTED_ENGINES.join(", ")
        ))),
    }
}

/// Build a program for `engine`, else for the engine its deprecated
/// `@Engine` names, else for duckdb.
fn build_program(parsed: &Json, engine: Option<&str>) -> PyResult<SynalogProgram> {
    SynalogProgram::new(
        &with_callers(parsed),
        HashMap::new(),
        HashMap::new(),
        &engine_for(parsed, engine),
    )
    .map_err(map_err)
}

type Types = HashMap<String, HashMap<String, Held>>;

/// The type of a column, and of one that holds unsigned integers the SQL type
/// it is read as: those of the language are all signed.
#[derive(Clone, FromPyObject, IntoPyObject)]
enum Held {
    Type(String),
    Signed(String, String),
}

/// The types a database has of its tables' columns, as a program would
/// declare them.
fn know_types(program: &mut SynalogProgram, types: Option<Types>) -> PyResult<()> {
    let mut known = HashMap::new();
    for (table, columns) in types.unwrap_or_default() {
        let mut of = HashMap::new();
        for (column, held) in columns {
            let text = match held {
                Held::Type(text) => text,
                Held::Signed(text, sql_type) => {
                    let alone = text == "Int" || text == "Required(Int)";
                    program.unsigned.insert((table.clone(), format!("`{column}`")), (sql_type.clone(), alone));
                    program.unsigned.insert((table.clone(), column.clone()), (sql_type, alone));
                    text
                }
            };
            let type_ = DeclaredType::parse(&SpanString::new(text)).map_err(|e| PyValueError::new_err(e.to_string()))?;
            // A program may write any column in backticks, and some only so.
            of.insert(format!("`{column}`"), type_.clone());
            of.insert(column, type_);
        }
        known.insert(table, of);
    }
    program.know_types(&known).map_err(map_err)
}

/// Parse a Synalog program and return its AST as a JSON string.
///
/// `file_name` is used in error messages. `engine` is the SQL dialect the
/// program is for (default: duckdb). `import_root` lists directories where
/// `import` statements look up `.l` files (default: the current directory).
/// Raises ValueError on syntax errors.
#[pyfunction]
#[pyo3(signature = (source, file_name=None, engine=None, import_root=None))]
fn parse(
    source: &str,
    file_name: Option<&str>,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
) -> PyResult<String> {
    check_engine(engine)?;
    let parsed = parse_source(source, file_name, import_root)?;
    Ok(parsed.to_string_fmt(true))
}

/// Compile one predicate of a Synalog program to SQL.
///
/// `limit`/`offset` paginate the final result; `limit` is combined with the
/// program's `@Limit` annotation as min(limit, @Limit). `engine` is the SQL
/// dialect to compile for (default: duckdb). `import_root` lists directories
/// where `import` statements look up `.l` files (default: the current
/// directory). Raises ValueError on syntax or compilation errors.
///
/// The GIL is released while compiling: threads compile side by side.
#[pyfunction]
#[pyo3(signature = (source, predicate, limit=None, offset=None, engine=None, import_root=None, types=None))]
#[allow(clippy::too_many_arguments)]
fn compile(
    py: Python<'_>,
    source: &str,
    predicate: &str,
    limit: Option<u64>,
    offset: Option<u64>,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    types: Option<Types>,
) -> PyResult<String> {
    py.detach(|| {
        let mut sql = compile_predicates(source, &[predicate], limit, offset, engine, import_root, types)?;
        Ok(sql.remove(predicate).unwrap_or_default())
    })
}

/// Compile several predicates of one program to SQL, each exactly as `compile`
/// gives it: the program is parsed and built once for all of them. Returns
/// {predicate: sql}. Raises ValueError on syntax or compilation errors, the
/// first predicate that fails naming it.
///
/// The GIL is released while compiling.
#[pyfunction]
#[pyo3(signature = (source, predicates, limit=None, offset=None, engine=None, import_root=None, types=None))]
#[allow(clippy::too_many_arguments)]
fn compile_many(
    py: Python<'_>,
    source: &str,
    predicates: Vec<String>,
    limit: Option<u64>,
    offset: Option<u64>,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    types: Option<Types>,
) -> PyResult<HashMap<String, String>> {
    let predicates: Vec<&str> = predicates.iter().map(String::as_str).collect();
    py.detach(|| compile_predicates(source, &predicates, limit, offset, engine, import_root, types))
}

/// `compile` for each of `predicates`, the program parsed and built once.
fn compile_predicates(
    source: &str,
    predicates: &[&str],
    limit: Option<u64>,
    offset: Option<u64>,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    types: Option<Types>,
) -> PyResult<HashMap<String, String>> {
    check_engine(engine)?;
    let parsed = parse_source(source, None, import_root)?;
    let names = PredicateNames::of(&parsed);
    let mut program = build_program(&parsed, engine)?;
    know_types(&mut program, types)?;
    let pagination = Pagination { limit, offset };
    let mut out = HashMap::new();
    for predicate in predicates {
        let sql = program
            .formatted_predicate_sql_with_pagination(&names.internal(predicate), &pagination)
            .map_err(written_err(&names))?;
        out.insert(predicate.to_string(), sql);
    }
    Ok(out)
}

/// Compile a predicate to SQL that keeps only rows where some column matches
/// the regular expression `pattern` (the conditions are OR-ed across every
/// column, each cast to text). `limit`/`offset` paginate exactly as `compile`.
///
/// The regex is evaluated by the target engine's native operator (`~` on
/// PostgreSQL, `REGEXP` on SQLite, `regexp_matches` on DuckDB, `REGEXP_LIKE`
/// elsewhere) — it is *not* a SQL `LIKE` pattern.
///
/// `engine` is the SQL dialect to compile for (default: duckdb).
/// `import_root` lists directories where `import` statements look up `.l` files.
/// Raises ValueError on syntax or compilation errors.
#[pyfunction]
#[pyo3(signature = (source, predicate, pattern, limit=None, offset=None, engine=None, import_root=None, types=None))]
#[allow(clippy::too_many_arguments)]
fn search(
    py: Python<'_>,
    source: &str,
    predicate: &str,
    pattern: &str,
    limit: Option<u64>,
    offset: Option<u64>,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    types: Option<Types>,
) -> PyResult<String> {
    py.detach(|| {
        check_engine(engine)?;
        let parsed = parse_source(source, None, import_root)?;
        let names = PredicateNames::of(&parsed);
        let mut program = build_program(&parsed, engine)?;
        know_types(&mut program, types)?;
        let pagination = Pagination { limit, offset };
        program
            .formatted_predicate_sql_with_search(&names.internal(predicate), pattern, &pagination)
            .map_err(written_err(&names))
    })
}

/// Compile every defined predicate to SQL; returns {predicate_name: sql}.
///
/// `engine` is the SQL dialect to compile for (default: duckdb).
/// Raises ValueError on syntax or compilation errors.
#[pyfunction]
#[pyo3(signature = (source, engine=None, import_root=None, types=None))]
fn compile_all(
    py: Python<'_>,
    source: &str,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    types: Option<Types>,
) -> PyResult<HashMap<String, String>> {
    py.detach(|| {
        check_engine(engine)?;
        let parsed = parse_source(source, None, import_root)?;
        let mut program = build_program(&parsed, engine)?;
        know_types(&mut program, types)?;
        let mut out = HashMap::new();
        let pagination = Pagination { limit: None, offset: None };
        for name in program.user_defined_predicates() {
            let sql = program
                .formatted_predicate_sql_with_pagination(&name, &pagination)
                .map_err(map_err)?;
            out.insert(name, sql);
        }
        Ok(out)
    })
}

/// Validate a Synalog program; returns `(errors, warnings)`, two lists of
/// messages.
///
/// The program is valid when `errors` is empty. Warnings do not make it
/// invalid: they report assertions that are well-formed but cannot be checked
/// against a database.
///
/// `engine` is the SQL dialect to compile for (default: duckdb).
/// Raises ValueError on syntax errors.
#[pyfunction]
#[pyo3(signature = (source, engine=None, import_root=None))]
fn check(
    py: Python<'_>,
    source: &str,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
) -> PyResult<(Vec<String>, Vec<String>)> {
    py.detach(|| {
        check_engine(engine)?;
        let parsed = parse_source(source, None, import_root)?;
        let names = PredicateNames::of(&parsed);
        let result = validate(&parsed);
        let errors = result
            .errors
            .iter()
            .map(|e| crate::errors::tagged("Verification", &names.written(&e.to_string())))
            .collect();
        let warnings = result.warnings.iter().map(|w| names.written(w)).collect();
        Ok((errors, warnings))
    })
}

/// Every `@Assert` of a program and where it stands.
///
/// Returns one dict per assertion, in source order, with the keys `predicate`,
/// `name`, `statement`, `status`, `detail` and `predicates` (the predicates the
/// statement names, as written; empty when it does not parse):
///
/// - `"pending"`: a predicate the assertion is about is not defined yet (`detail`
///   names what it waits for);
/// - `"unchecked"`: the statement can be checked against a database, see
///   `counterexamples`;
/// - `"unsupported"`: the statement is well-formed but cannot be checked
///   against a database (`detail` says why).
///
/// Invalid assertions (a statement that does not parse, a duplicate, ...) are
/// reported by `check`, not here. Raises ValueError on syntax errors.
#[pyfunction]
#[pyo3(signature = (source, engine=None, import_root=None))]
fn assertions(
    py: Python<'_>,
    source: &str,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
) -> PyResult<Vec<Py<PyAny>>> {
    let (names, found) = py.detach(|| {
        check_engine(engine)?;
        let parsed = parse_source(source, None, import_root)?;
        PyResult::Ok((PredicateNames::of(&parsed), validate(&parsed).assertions))
    })?;
    found
        .into_iter()
        .map(|assertion| {
            let dict = pyo3::types::PyDict::new(py);
            dict.set_item("predicate", names.written(&assertion.predicate))?;
            dict.set_item("name", assertion.name)?;
            dict.set_item("statement", assertion.statement)?;
            dict.set_item("status", assertion.status.to_string())?;
            dict.set_item("detail", assertion.detail.map(|detail| names.written(&detail)))?;
            let predicates: Vec<String> = assertion.predicates.iter().map(|p| names.written(p)).collect();
            dict.set_item("predicates", predicates)?;
            Ok(dict.into_any().unbind())
        })
        .collect()
}

/// The types a program declares of its tables' columns: for each, a dict of
/// `predicate`, which declares the table, `table`, `column` and `type`
/// (`"Required(Int)"`). Raises ValueError on syntax errors.
#[pyfunction]
#[pyo3(signature = (source, import_root=None))]
fn declared_types(py: Python<'_>, source: &str, import_root: Option<Vec<String>>) -> PyResult<Vec<Py<PyAny>>> {
    let (names, found) = py.detach(|| {
        let parsed = parse_source(source, None, import_root)?;
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        PyResult::Ok((PredicateNames::of(&parsed), column_types(&rules)))
    })?;
    found
        .into_iter()
        .map(|column| {
            let dict = pyo3::types::PyDict::new(py);
            dict.set_item("predicate", names.written(&column.predicate))?;
            dict.set_item("table", column.table)?;
            dict.set_item("column", column.column)?;
            dict.set_item("type", column.of.to_string())?;
            Ok(dict.into_any().unbind())
        })
        .collect()
}

/// What each predicate of a program depends on.
///
/// Returns `{predicate: [dependencies]}` for every predicate the program
/// defines, names as written, sorted: the predicates and tables its bodies
/// read, the predicates its `@Assert` statements name, and for a functor's
/// result the functor and its arguments. Built-ins and the predicate itself
/// are left out. A host keeping its own dependency graph takes its edges
/// from here. Raises ValueError on syntax errors.
#[pyfunction]
#[pyo3(signature = (source, import_root=None))]
fn dependencies(
    py: Python<'_>,
    source: &str,
    import_root: Option<Vec<String>>,
) -> PyResult<BTreeMap<String, Vec<String>>> {
    py.detach(|| {
        let parsed = parse_source(source, None, import_root)?;
        let names = PredicateNames::of(&parsed);
        let rules: Vec<&Json> = parsed.as_object().get("rule").map(|r| r.as_array().iter().collect()).unwrap_or_default();
        Ok(program_dependencies(&rules)
            .into_iter()
            .map(|(name, refs)| {
                let mut refs: Vec<String> = refs.iter().map(|r| names.written(r)).collect();
                refs.sort();
                (names.written(&name), refs)
            })
            .collect())
    })
}

/// Compile the search for the counterexamples of an assertion to SQL.
///
/// The assertion `name` of `predicate` holds on a database when this query returns
/// no row there; each row it returns is a counterexample, one column per
/// universally quantified variable of the statement. `limit`/`offset` paginate
/// as in `compile`.
///
/// Raises ValueError if there is no such assertion, if it is pending or cannot be
/// checked, and on syntax or compilation errors.
#[pyfunction]
#[pyo3(signature = (source, predicate, name, limit=None, offset=None, engine=None, import_root=None, types=None))]
#[allow(clippy::too_many_arguments)]
fn counterexamples(
    py: Python<'_>,
    source: &str,
    predicate: &str,
    name: &str,
    limit: Option<u64>,
    offset: Option<u64>,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    types: Option<Types>,
) -> PyResult<String> {
    py.detach(|| {
        check_engine(engine)?;
        let parsed = parse_source(source, None, import_root.clone())?;
        let names = PredicateNames::of(&parsed);
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        let translation = assertion_check(&rules, &names.internal(predicate), name).map_err(written_err(&names))?;
        // The counterexamples are a predicate of the program like any other.
        let extended = format!("{}\n{}\n", source, translation.rules);
        let parsed = parse_source(&extended, None, import_root)?;
        let mut program = build_program(&parsed, engine)?;
        know_types(&mut program, types)?;
        let pagination = Pagination { limit, offset };
        program
            .formatted_predicate_sql_with_pagination(&translation.predicate, &pagination)
            .map_err(map_err)
    })
}

/// Compile the search for the counterexamples of several assertions to SQL;
/// returns {(predicate, name): sql}.
///
/// As `counterexamples` for each, but the program is parsed and built once
/// for them all, not once per assertion. `assertions` lists the
/// `(predicate, name)` pairs to compile, by default every assertion that can
/// be checked (`assertions` reports it "unchecked").
///
/// Raises ValueError if a listed assertion does not exist, is pending or
/// cannot be checked, and on syntax or compilation errors.
#[pyfunction]
#[pyo3(signature = (source, assertions=None, limit=None, offset=None, engine=None, import_root=None, types=None))]
#[allow(clippy::too_many_arguments)]
fn counterexamples_all(
    py: Python<'_>,
    source: &str,
    assertions: Option<Vec<(String, String)>>,
    limit: Option<u64>,
    offset: Option<u64>,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    types: Option<Types>,
) -> PyResult<HashMap<(String, String), String>> {
    py.detach(|| {
        check_engine(engine)?;
        let parsed = parse_source(source, None, import_root.clone())?;
        let names = PredicateNames::of(&parsed);
        let assertions = match assertions {
            Some(assertions) => assertions,
            None => validate(&parsed)
                .assertions
                .into_iter()
                .filter(|assertion| assertion.status == AssertionStatus::Unchecked)
                .map(|assertion| (names.written(&assertion.predicate), assertion.name))
                .collect(),
        };
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        let mut extended = format!("{}\n", source);
        let mut checks = Vec::new();
        for (predicate, name) in assertions {
            let translation = assertion_check(&rules, &names.internal(&predicate), &name).map_err(written_err(&names))?;
            extended.push_str(&translation.rules);
            extended.push('\n');
            checks.push(((predicate, name), translation.predicate));
        }
        let parsed = parse_source(&extended, None, import_root)?;
        let mut program = build_program(&parsed, engine)?;
        know_types(&mut program, types)?;
        let pagination = Pagination { limit, offset };
        checks
            .into_iter()
            .map(|(key, predicate)| {
                let sql = program.formatted_predicate_sql_with_pagination(&predicate, &pagination).map_err(map_err)?;
                Ok((key, sql))
            })
            .collect()
    })
}

/// The longest search: Z3 counts its milliseconds in 32 bits.
const MAX_SECONDS: f64 = u32::MAX as f64 / 1000.0;

/// Refuse a time that Z3 cannot be given. Raises ValueError.
#[pyfunction]
fn check_seconds(seconds: f64) -> PyResult<()> {
    if seconds > 0.0 && seconds <= MAX_SECONDS {
        return Ok(());
    }
    Err(PyValueError::new_err(format!(
        "seconds must be a positive number, {MAX_SECONDS:.0} at most, not {seconds}: give the time Z3 may take"
    )))
}

/// Whether an assertion holds whatever the data, by its rules alone.
///
/// Returns a dict: `proved`; `given`, the assertions the proof takes as axioms
/// (`"Order.positive"`), of those about fewer predicates, for the data to
/// confirm; `assuming`, what it takes for granted of the tables' columns
/// (`"orders.amount holds 64-bit integers"`), and `types`, the same for a
/// program to check: what the columns hold (`integer`, `number`, `text`,
/// `boolean`, `value`) and their tables and names; and `detail`, why there is
/// no proof and what to do about it, None with one. Without a proof
/// the assertion may still hold: `counterexamples` checks it on the data. Z3
/// searches for `seconds` at most. The proof is about the queries of `engine`
/// (duckdb, the default, or sqlite).
///
/// Raises ValueError as `counterexamples` does.
#[pyfunction]
#[pyo3(signature = (source, predicate, name, engine=None, import_root=None, seconds=10.0, types=None))]
#[allow(clippy::too_many_arguments)]
fn prove(
    py: Python<'_>,
    source: &str,
    predicate: &str,
    name: &str,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    seconds: f64,
    types: Option<Types>,
) -> PyResult<Py<PyAny>> {
    check_seconds(seconds)?;
    let (names, axioms, proof) = py.detach(|| {
        check_engine(engine)?;
        let parsed = parse_source(source, None, import_root.clone())?;
        let names = PredicateNames::of(&parsed);
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        let translation = assertion_check(&rules, &names.internal(predicate), name).map_err(written_err(&names))?;
        let (axioms, beside): (Vec<_>, Vec<_>) = assertions_beside(&rules, &names.internal(predicate), name)
            .into_iter()
            .filter_map(|(predicate, name, axiom)| {
                let translation = assertion_check(&rules, &predicate, &name).ok()?;
                Some((format!("{predicate}.{name}"), Beside { translation, axiom }))
            })
            .unzip();
        let checks: Vec<&str> =
            std::iter::once(&translation).chain(beside.iter().map(|b| &b.translation)).map(|t| t.rules.as_str()).collect();
        let parsed = parse_source(&format!("{}\n{}\n", source, checks.join("\n")), None, import_root)?;
        // What the program itself does wrong is raised as by the search.
        know_types(&mut build_program(&parsed, engine)?, types.clone())?;
        let build = |parsed: &Json| {
            let build = || {
                let mut program = build_program(parsed, engine)?;
                know_types(&mut program, types.clone())?;
                PyResult::Ok(program)
            };
            build().map_err(|e| e.to_string())
        };
        let proof = crate::prover::prove(&parsed, &build, &translation, &beside, seconds);
        PyResult::Ok((names, axioms, proof))
    })?;
    let dict = pyo3::types::PyDict::new(py);
    dict.set_item("proved", proof.proved)?;
    dict.set_item("given", proof.given.iter().map(|i| names.written(&axioms[*i])).collect::<Vec<_>>())?;
    dict.set_item("assuming", proof.assuming.iter().map(|a| names.written(&a.said)).collect::<Vec<_>>())?;
    dict.set_item("types", proof.assuming.into_iter().map(|a| (a.digits.map_or(a.kind.to_string(), |digits| format!("{} {digits}", a.kind)), a.columns)).collect::<Vec<_>>())?;
    dict.set_item("detail", proof.detail.map(|detail| names.written(&detail)))?;
    Ok(dict.into_any().unbind())
}

/// Whether a program can name the table so: a dotted path of names, or one in
/// backticks, whose parts may hold spaces and any letter.
#[pyfunction]
fn is_table_name(table: &str) -> bool {
    crate::compiler::universe::is_table_name(table)
}

/// A table as the SQL of `engine` names it, from its name in a program: what
/// needs quotes there has them. Raises ValueError for one that names no table.
#[pyfunction]
fn table_reference(table: &str, engine: &str) -> PyResult<String> {
    let dialect = dialects::get(engine).map_err(map_err)?;
    crate::compiler::universe::table_reference(table, dialect.as_ref()).map_err(map_err)
}

/// A name unique to a plan, among the plans of every process: `r`, the
/// time it starts (Unix seconds, 7 digits in base 36), then 6 digits from the
/// time's nanoseconds, the process and a counter. A runner reads the time
/// back to drop the tables of a run long dead (`synalog.runners`).
fn run_tag() -> String {
    use std::sync::atomic::{AtomicU64, Ordering};
    static COUNTER: AtomicU64 = AtomicU64::new(0);
    fn base36(mut n: u64, width: usize) -> String {
        let digits = b"0123456789abcdefghijklmnopqrstuvwxyz";
        let mut out = vec![b'0'; width];
        for slot in out.iter_mut().rev() {
            *slot = digits[(n % 36) as usize];
            n /= 36;
        }
        String::from_utf8(out).unwrap()
    }
    let now = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default();
    let counter = COUNTER.fetch_add(1, Ordering::Relaxed);
    let mixed = (now.subsec_nanos() as u64)
        .wrapping_mul(0x9E37_79B9_7F4A_7C15)
        ^ (std::process::id() as u64).wrapping_mul(0xC2B2_AE3D_27D4_EB4F)
        ^ counter.wrapping_mul(0x1656_67B1_9E37_79F9);
    format!("r{}{}", base36(now.as_secs(), 7), base36(mixed % 36u64.pow(6), 6))
}

/// The steps that compute a predicate, for a runner that executes them.
///
/// Each step is a dict: `{"kind": "setup", "sql": ...}` (the engine's setup, a
/// script), `{"kind": "sql", "sql": ...}` (one statement; the last step's rows
/// are the predicate's), or `{"kind": "loop", "body": [...], "repetitions": n,
/// "changed": ...}`: a deep recursion's iteration, whose `body` statements run
/// again, at most `repetitions` times, until the `changed` query returns 0.
/// `synalog.execute` runs plans; `compile` writes the loops out instead.
///
/// A plan that calls `Clingo(...)` starts with `{"kind": "clingo", "source": ...,
/// "import_root": ...}`: the function to have on the session, `_synalog.clingo`
/// of that program. On another engine than duckdb, whose queries cannot call it,
/// the plan is `{"kind": "models", "calls": [...], "plan": {...}}` alone: the
/// calls to run first, and the arguments of this function to call again with
/// their `models` (`synalog.runners` does both).
///
/// With `assertion`, the plan computes the counterexamples of the assertion of
/// that name of `predicate`; with `pattern`, the predicate's rows matching it,
/// as `search`. `limit`/`offset` paginate as in `compile`. `types` are those the
/// database has of its tables' columns, as a program declares them (`{"orders":
/// {"amount": "Float"}}`): a comparison of floats takes a NaN into account.
#[pyfunction]
#[pyo3(signature = (source, predicate, limit=None, offset=None, engine=None, import_root=None, pattern=None, assertion=None, types=None, models=None))]
#[allow(clippy::too_many_arguments)]
fn plan(
    py: Python<'_>,
    source: &str,
    predicate: &str,
    limit: Option<u64>,
    offset: Option<u64>,
    engine: Option<&str>,
    import_root: Option<Vec<String>>,
    pattern: Option<&str>,
    assertion: Option<&str>,
    types: Option<Types>,
    models: Option<BTreeMap<usize, String>>,
) -> PyResult<Vec<Py<PyAny>>> {
    let (waiting, steps) = py.detach(|| {
        check_engine(engine)?;
        let (source, predicate) = match assertion {
            Some(name) => {
                let parsed = parse_source(source, None, import_root.clone())?;
                let names = PredicateNames::of(&parsed);
                let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
                let translation =
                    assertion_check(&rules, &names.internal(predicate), name).map_err(written_err(&names))?;
                (format!("{}\n{}\n", source, translation.rules), translation.predicate)
            }
            None => (source.to_string(), predicate.to_string()),
        };
        let mut parsed = with_callers(&parse_source(&source, None, import_root.clone())?);
        let names = PredicateNames::of(&parsed);
        if engine_for(&parsed, engine) != "duckdb" {
            let rules = parsed.as_object_mut().get_mut("rule").expect("a program has rules").as_array_mut();
            let models = models.clone().unwrap_or_default();
            let waiting = outside::take_out(rules, &names.internal(&predicate), &models).map_err(written_err(&names))?;
            if !waiting.is_empty() {
                return Ok((waiting, vec![]));
            }
        }
        let mut program = build_program(&parsed, engine)?;
        know_types(&mut program, types.clone())?;
        // The tables a plan computes are its run's: concurrent runs of programs
        // grounding the same predicate must not share them.
        program.annotations.session_tables = true;
        program.annotations.run_tag = Some(run_tag());
        let pagination = Pagination { limit, offset };
        program
            .formatted_predicate_plan(&names.internal(&predicate), Some(&pagination), pattern)
            .map_err(written_err(&names))
            .map(|steps| (vec![], steps))
    })?;
    if !waiting.is_empty() {
        let arguments = pyo3::types::PyDict::new(py);
        arguments.set_item("source", source)?;
        arguments.set_item("predicate", predicate)?;
        arguments.set_item("limit", limit)?;
        arguments.set_item("offset", offset)?;
        arguments.set_item("engine", engine)?;
        arguments.set_item("import_root", import_root)?;
        arguments.set_item("pattern", pattern)?;
        arguments.set_item("assertion", assertion)?;
        arguments.set_item("types", types)?;
        arguments.set_item("models", models)?;
        let dict = pyo3::types::PyDict::new(py);
        dict.set_item("kind", "models")?;
        dict.set_item("calls", waiting.iter().map(|(i, by)| (*i, outside::asked(*i), outside::given(*i), by)).collect::<Vec<_>>())?;
        dict.set_item("plan", arguments)?;
        return Ok(vec![dict.into_any().unbind()]);
    }
    let calls_clingo = |sql: &String| sql.contains("Clingo(");
    let clingo = steps.iter().any(|step| match step {
        PlanStep::Setup(sql) | PlanStep::Sql(sql) => calls_clingo(sql),
        PlanStep::Loop { body, .. } => body.iter().any(calls_clingo),
    });
    let function = clingo.then(|| {
        let dict = pyo3::types::PyDict::new(py);
        dict.set_item("kind", "clingo")?;
        dict.set_item("source", source)?;
        dict.set_item("import_root", import_root)?;
        Ok(dict.into_any().unbind())
    });
    let steps = steps
        .into_iter()
        .map(|step| {
            let dict = pyo3::types::PyDict::new(py);
            match step {
                PlanStep::Setup(sql) => {
                    dict.set_item("kind", "setup")?;
                    dict.set_item("sql", sql)?;
                }
                PlanStep::Sql(sql) => {
                    dict.set_item("kind", "sql")?;
                    dict.set_item("sql", sql)?;
                }
                PlanStep::Loop { body, repetitions, changed } => {
                    dict.set_item("kind", "loop")?;
                    dict.set_item("body", body)?;
                    dict.set_item("repetitions", repetitions)?;
                    dict.set_item("changed", changed)?;
                }
            }
            Ok(dict.into_any().unbind())
        });
    function.into_iter().chain(steps).collect()
}

/// The models of the program's rules for `predicates`, given `facts` (dicts of
/// a `predicate` and its `args`, texts): what `Clingo(predicates, facts)` is
/// in a query. Each model is a list of such facts, in the order found: with a
/// `shouldbe` rule each is better than the one before. Raises ValueError on a
/// rule Clingo cannot read, and past the limits the program sets for `by`, the
/// predicate whose rule makes the call.
#[pyfunction]
#[pyo3(signature = (source, by, predicates, facts, import_root=None))]
fn clingo(
    py: Python<'_>,
    source: &str,
    by: &str,
    predicates: Vec<String>,
    facts: Vec<Fact>,
    import_root: Option<Vec<String>>,
) -> PyResult<Vec<Vec<Fact>>> {
    py.detach(|| {
        let parsed = parse_source(source, None, import_root)?;
        let names = PredicateNames::of(&parsed);
        let rules: Vec<&Json> = parsed.as_object()["rule"].as_array().iter().collect();
        let predicates: Vec<String> = predicates.iter().map(|p| names.internal(p)).collect();
        let facts: Vec<Fact> =
            facts.into_iter().map(|f| Fact { predicate: names.internal(&f.predicate), ..f }).collect();
        let program = render(&rules, &names, by, &predicates, &facts).map_err(written_err(&names))?;
        let limits = limits(&rules, by)
            .ok_or_else(|| format!("'{by}' calls Clingo without a limit: {}", limits_fix(by)))
            .map_err(written_err(&names))?;
        let mut models = solve(&program, &limits).map_err(written_err(&names))?;
        for fact in models.iter_mut().flatten() {
            fact.predicate = names.written(&fact.predicate);
        }
        Ok(models)
    })
}

/// Predicate names Synalog defines itself, sorted.
///
/// The built-in temporal concepts (`Today`, `Now`) plus every head of every
/// dialect's library program (`Num`, `Str`, `Epoch`, `ArgMax`, ...). A program
/// may *reference* these but must not define them.
///
/// Exposed because embedders resolve references against their own catalogue of
/// predicates — a host that stores rules in a database rather than in `.l`
/// files cannot use `check` alone to spot a typo, and needs to know which names
/// are already spoken for.
#[pyfunction]
fn reserved_predicates() -> Vec<String> {
    let mut names: Vec<String> = reserved_predicate_names().iter().cloned().collect();
    names.sort();
    names
}

/// Function and operator names Synalog compiles to SQL, sorted.
///
/// Every dialect's built-ins (`Substr`, `ToString`, `Like`, `IsNull`, ...).
/// These occupy a different namespace from predicates: they appear in call
/// position, and an unknown call name is compiled as a SQL passthrough rather
/// than treated as a relation. An embedder checking references must skip them,
/// or `Substr(s, 1, 7)` reads as a reference to a missing table.
/// A database value as a report shows it: a double-quoted literal, its line
/// breaks, control, invisible and reordering characters escaped, at most 200
/// characters of it. Reports of assertions show counterexample values so:
/// text in the data reads as one value, never as part of the report.
#[pyfunction]
fn quote_value(text: &str) -> String {
    crate::assertion::report::quote_value(text)
}

/// An assertion's statement as a report shows it: on one line, the
/// characters `quote_value` escapes escaped.
#[pyfunction]
fn statement_text(text: &str) -> String {
    crate::assertion::report::statement_text(text)
}

#[pyfunction]
fn builtin_functions() -> Vec<String> {
    let mut names: Vec<String> = builtin_function_names().iter().cloned().collect();
    names.sort();
    names
}

/// The YAML front matter opening a program file, verbatim, or None.
///
/// A file may start with a `---` line, YAML, and a closing `---` line (as
/// in Markdown or an Agent Skill's `SKILL.md`). Synalog ignores it when it
/// parses; a host reads its metadata (a description, keywords, ...) here, so
/// both agree on where the block ends. The YAML itself is not parsed.
#[pyfunction]
fn front_matter(source: &str) -> Option<String> {
    read_front_matter(source).map(|fm| fm.yaml)
}

/// The engine the program's deprecated `@Engine` names, or None: the engine
/// of a call given none, until `@Engine` is removed. Raises ValueError on
/// syntax errors.
#[pyfunction]
#[pyo3(signature = (source, import_root=None))]
fn declared_engine(source: &str, import_root: Option<Vec<String>>) -> PyResult<Option<String>> {
    Ok(program_declared_engine(&parse_source(source, None, import_root)?))
}

#[pymodule]
fn _synalog(m: &Bound<'_, PyModule>) -> PyResult<()> {
    m.add("SUPPORTED_ENGINES", dialects::SUPPORTED_ENGINES.to_vec())?;
    m.add_function(wrap_pyfunction!(parse, m)?)?;
    m.add_function(wrap_pyfunction!(compile, m)?)?;
    m.add_function(wrap_pyfunction!(search, m)?)?;
    m.add_function(wrap_pyfunction!(compile_all, m)?)?;
    m.add_function(wrap_pyfunction!(compile_many, m)?)?;
    m.add_function(wrap_pyfunction!(check, m)?)?;
    m.add_function(wrap_pyfunction!(assertions, m)?)?;
    m.add_function(wrap_pyfunction!(dependencies, m)?)?;
    m.add_function(wrap_pyfunction!(declared_types, m)?)?;
    m.add_function(wrap_pyfunction!(counterexamples, m)?)?;
    m.add_function(wrap_pyfunction!(counterexamples_all, m)?)?;
    m.add_function(wrap_pyfunction!(prove, m)?)?;
    m.add_function(wrap_pyfunction!(check_seconds, m)?)?;
    m.add_function(wrap_pyfunction!(is_table_name, m)?)?;
    m.add_function(wrap_pyfunction!(table_reference, m)?)?;
    m.add_function(wrap_pyfunction!(plan, m)?)?;
    m.add_function(wrap_pyfunction!(clingo, m)?)?;
    m.add_function(wrap_pyfunction!(quote_value, m)?)?;
    m.add_function(wrap_pyfunction!(statement_text, m)?)?;
    m.add_function(wrap_pyfunction!(reserved_predicates, m)?)?;
    m.add_function(wrap_pyfunction!(builtin_functions, m)?)?;
    m.add_function(wrap_pyfunction!(front_matter, m)?)?;
    m.add_function(wrap_pyfunction!(declared_engine, m)?)?;
    Ok(())
}
