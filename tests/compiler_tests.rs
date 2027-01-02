//! Compiler feature tests: comprehensive Synalog feature coverage for all SQL engines.
//!
//! These tests hold the Rust compiler to golden SQL files, to the letter. What
//! they owe to Python Logica, and where they deviate from it on purpose, is in
//! compiler_tests/DEVIATIONS.md.
//!
//! Layout: canonical engine-independent sources live in
//! compiler_tests/fixtures/*.l; each engine directory holds the golden
//! .sql files plus optional .l overrides for programs that genuinely differ
//! on that engine (and engine-only fixtures). A fixture without a golden on an
//! engine fails there, unless it names the message synalog refuses it with on
//! that engine: `# Expected Message (trino, presto): ...`, or `# Expected
//! Message: ...` for every engine (a `_fail.l` fixture).

mod common;

use std::collections::HashMap;
use std::path::PathBuf;
use std::sync::mpsc;
use std::time::Duration;

use synalog::compiler::universe::SynalogProgram;
use synalog::parser::parse_file;

use common::{expected_message, last_predicate};

/// Path to the compiler_tests directory.
fn compiler_tests_dir() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("tests/compiler_tests")
}

/// Import roots for resolving imports.
fn import_roots() -> Vec<String> {
    vec![compiler_tests_dir().to_str().unwrap().to_string()]
}

/// Fixture stems for an engine: canonical fixtures/*.l plus any .l in the
/// engine directory (overrides and engine-only fixtures), deduplicated.
fn fixture_stems(engine_dir: &std::path::Path) -> Vec<String> {
    let mut stems = std::collections::BTreeSet::new();
    let fixtures_dir = compiler_tests_dir().join("fixtures");
    for dir in [&fixtures_dir, &engine_dir.to_path_buf()] {
        if !dir.exists() {
            continue;
        }
        for entry in std::fs::read_dir(dir).unwrap().filter_map(|e| e.ok()) {
            if let Some(name) = entry.file_name().to_str() {
                if name.ends_with(".l") {
                    stems.insert(name[..name.len() - 2].to_string());
                }
            }
        }
    }
    stems.into_iter().collect()
}

/// Source path for a fixture: the engine-specific override wins over the
/// canonical fixture.
fn fixture_source(engine_dir: &std::path::Path, stem: &str) -> PathBuf {
    let override_path = engine_dir.join(format!("{}.l", stem));
    if override_path.exists() {
        override_path
    } else {
        compiler_tests_dir().join("fixtures").join(format!("{}.l", stem))
    }
}

/// Whether `SYNALOG_BLESS` (a comma list of engines, or `all`) names the
/// engine: its goldens are then written from what synalog compiles, a fixture
/// without one given one.
fn blessed(engine: &str) -> bool {
    std::env::var("SYNALOG_BLESS")
        .map(|v| v.split(',').any(|e| e.trim() == engine || e.trim() == "all"))
        .unwrap_or(false)
}

/// What synalog makes of a fixture on an engine.
enum Outcome {
    Compiled(String),
    Refused(String),
    /// A panic or a timeout: a bug, whatever the fixture expects.
    Broken(String),
}

fn compile(source: String, engine: &str) -> Outcome {
    let engine = engine.to_string();
    let (tx, rx) = mpsc::channel();
    std::thread::Builder::new()
        .stack_size(512 * 1024 * 1024)
        .spawn(move || {
            let sql = (|| {
                let parsed = parse_file(&source, None, &import_roots()).map_err(|e| e.to_string())?;
                let pred = last_predicate(&parsed, &source).ok_or("the fixture defines no predicate")?;
                SynalogProgram::new(&parsed, HashMap::new(), HashMap::new(), &engine)
                    .and_then(|program| program.formatted_predicate_sql(&pred))
                    .map_err(|e| e.to_string())
            })();
            let _ = tx.send(sql);
        })
        .unwrap();
    match rx.recv_timeout(Duration::from_secs(30)) {
        Ok(Ok(sql)) => Outcome::Compiled(sql),
        Ok(Err(message)) => Outcome::Refused(message),
        Err(mpsc::RecvTimeoutError::Disconnected) => Outcome::Broken("the compiler panicked".into()),
        Err(mpsc::RecvTimeoutError::Timeout) => Outcome::Broken("the compiler took more than 30 s".into()),
    }
}

/// The first line two SQL texts write otherwise.
fn first_difference(expected: &str, got: &str) -> String {
    let (mut expected, mut got) = (expected.split('\n'), got.split('\n'));
    for number in 1.. {
        let (e, g) = (expected.next(), got.next());
        if e != g {
            return format!("  line {number}, expected: {}\n  line {number}, got:      {}", e.unwrap_or("(the end)"), g.unwrap_or("(the end)"));
        }
    }
    unreachable!("the texts are equal")
}

/// Every fixture has, on every engine, a golden `<stem>.sql` or, where synalog
/// refuses the program, the message it is refused with (`expected_message`).
fn run_compiler_tests(engine: &str) {
    let dir = compiler_tests_dir().join(engine);
    let bless = blessed(engine);
    let stems = fixture_stems(&dir);
    let mut failed = Vec::new();
    for stem in &stems {
        let path = fixture_source(&dir, stem);
        let source = std::fs::read_to_string(&path).unwrap();
        let sql_path = dir.join(format!("{stem}.sql"));
        let golden = std::fs::read_to_string(&sql_path).ok();
        match (expected_message(&source, engine), compile(source.clone(), engine)) {
            (Some(_), _) if golden.is_some() => failed.push(format!("{stem}: both a golden and an expected message")),
            (Some(message), Outcome::Refused(why)) if why.contains(message) => {}
            (Some(message), Outcome::Compiled(_)) => failed.push(format!("{stem}: compiled, expected '{message}'")),
            (Some(message), Outcome::Refused(why) | Outcome::Broken(why)) => {
                failed.push(format!("{stem}: expected '{message}', got '{why}'"))
            }
            (None, _) if stem.ends_with("_fail") => failed.push(format!("{stem}: no '# Expected Message:' line")),
            (None, Outcome::Refused(why) | Outcome::Broken(why)) => failed.push(format!("{stem}: {why}")),
            (None, Outcome::Compiled(sql)) => {
                if golden.as_ref() == Some(&sql) {
                    continue;
                }
                if bless {
                    std::fs::write(&sql_path, &sql).unwrap();
                } else if let Some(golden) = &golden {
                    failed.push(format!("{stem}: another SQL\n{}", first_difference(golden, &sql)));
                } else {
                    failed.push(format!("{stem}: no golden {engine}/{stem}.sql"));
                }
            }
        }
    }
    assert!(!stems.is_empty(), "[{engine}] no fixture found");
    assert!(failed.is_empty(), "[{engine}] {} of {} fixtures failed:\n{}", failed.len(), stems.len(), failed.join("\n"));
}

#[test]
fn compiler_tests_sqlite() {
    run_compiler_tests("sqlite");
}

#[test]
fn compiler_tests_duckdb() {
    run_compiler_tests("duckdb");
}

#[test]
fn compiler_tests_psql() {
    run_compiler_tests("psql");
}

#[test]
fn compiler_tests_bigquery() {
    run_compiler_tests("bigquery");
}

#[test]
fn compiler_tests_trino() {
    run_compiler_tests("trino");
}

#[test]
fn compiler_tests_presto() {
    run_compiler_tests("presto");
}

#[test]
fn compiler_tests_databricks() {
    run_compiler_tests("databricks");
}

#[test]
fn compiler_tests_clickhouse() {
    run_compiler_tests("clickhouse");
}

#[test]
fn compiler_tests_mysql() {
    run_compiler_tests("mysql");
}
