//! Verifier negative tests: these files should parse but fail verification.
//!
//! Each fixture in verifier_tests/fixtures/ has a header comment specifying
//! the expected error type, and the message. Verification runs on the parse tree and is
//! engine-independent, so there is a single canonical fixture set.

mod common;

use std::path::PathBuf;

use common::expected_message;
use synalog::parser::{parse_file, PredicateNames};
use synalog::verifier::{validate, ArityError, AssertionError, CheckError, RecursionError, SafetyError};

/// Path to the verifier fixtures directory.
fn fixtures_dir() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("tests/verifier_tests/fixtures")
}

/// Expected error type from test file.
#[derive(Debug, Clone, PartialEq)]
enum ExpectedError {
    UnboundHeadVar,
    UnsafeNegation,
    UnsafeAggregation,
    FunctionAsCondition,
    StratificationError,
    ArityMismatch,
    NoBaseCase,
    TrivialLoop,
    UnboundedRecursion,
    ReservedPredicate,
    UnsafeSqlExpr,
    UnsafeCastType,
    InvalidTyping,
    PositionalArguments,
    UndefinedPredicate,
    MissingOrderBy,
    MissingDescription,
    MissingName,
    InvalidFunctor,
    InvalidDirective,
    UnboundComparedVar,
    DuplicateColumn,
    UnknownColumn,
    MalformedAssertion,
    InvalidAssertion,
    DuplicateAssertion,
    TableRead,
}

/// Parse expected error from file content.
fn parse_expected_error(content: &str) -> Option<ExpectedError> {
    for line in content.lines() {
        if line.contains("Expected Error:") {
            let err_str = line.split(':').last()?.trim();
            return match err_str {
                s if s.contains("unboundHeadVar") => Some(ExpectedError::UnboundHeadVar),
                s if s.contains("unsafeNegation") => Some(ExpectedError::UnsafeNegation),
                s if s.contains("unsafeAggregation") => Some(ExpectedError::UnsafeAggregation),
                s if s.contains("functionAsCondition") => Some(ExpectedError::FunctionAsCondition),
                s if s.contains("StratificationError") => Some(ExpectedError::StratificationError),
                s if s.contains("arityMismatch") => Some(ExpectedError::ArityMismatch),
                s if s.contains("noBaseCase") => Some(ExpectedError::NoBaseCase),
                s if s.contains("trivialLoop") => Some(ExpectedError::TrivialLoop),
                s if s.contains("unboundedRecursion") => Some(ExpectedError::UnboundedRecursion),
                s if s.contains("reservedPredicate") => Some(ExpectedError::ReservedPredicate),
                s if s.contains("unsafeSqlExpr") => Some(ExpectedError::UnsafeSqlExpr),
                s if s.contains("unsafeCastType") => Some(ExpectedError::UnsafeCastType),
                s if s.contains("invalidTyping") => Some(ExpectedError::InvalidTyping),
                s if s.contains("positionalArguments") => Some(ExpectedError::PositionalArguments),
                s if s.contains("undefinedPredicate") => Some(ExpectedError::UndefinedPredicate),
                s if s.contains("missingOrderBy") => Some(ExpectedError::MissingOrderBy),
                s if s.contains("missingDescription") => Some(ExpectedError::MissingDescription),
                s if s.contains("missingName") => Some(ExpectedError::MissingName),
                s if s.contains("invalidFunctor") => Some(ExpectedError::InvalidFunctor),
                s if s.contains("invalidDirective") => Some(ExpectedError::InvalidDirective),
                s if s.contains("unboundComparedVar") => Some(ExpectedError::UnboundComparedVar),
                s if s.contains("duplicateColumn") => Some(ExpectedError::DuplicateColumn),
                s if s.contains("unknownColumn") => Some(ExpectedError::UnknownColumn),
                s if s.contains("malformedAssertion") => Some(ExpectedError::MalformedAssertion),
                s if s.contains("invalidAssertion") => Some(ExpectedError::InvalidAssertion),
                s if s.contains("duplicateAssertion") => Some(ExpectedError::DuplicateAssertion),
                s if s.contains("tableRead") => Some(ExpectedError::TableRead),
                _ => None,
            };
        }
    }
    None
}

/// Check if an error matches the expected type.
fn error_matches(error: &CheckError, expected: &ExpectedError) -> bool {
    match (error, expected) {
        (CheckError::Safety(SafetyError::UnboundHeadVar { .. }), ExpectedError::UnboundHeadVar) => true,
        (CheckError::Safety(SafetyError::UnsafeNegation { .. }), ExpectedError::UnsafeNegation) => true,
        (CheckError::Safety(SafetyError::UnsafeAggregation { .. }), ExpectedError::UnsafeAggregation) => true,
        (CheckError::Safety(SafetyError::FunctionAsCondition { .. }), ExpectedError::FunctionAsCondition) => true,
        (CheckError::Stratification(_), ExpectedError::StratificationError) => true,
        (CheckError::Arity(ArityError::InconsistentDefinition { .. } | ArityError::Mismatch { .. } | ArityError::BuiltInArguments { .. }), ExpectedError::ArityMismatch) => true,
        (CheckError::Recursion(RecursionError::NoBaseCase { .. }), ExpectedError::NoBaseCase) => true,
        (CheckError::Recursion(RecursionError::TrivialLoop { .. }), ExpectedError::TrivialLoop) => true,
        (CheckError::Recursion(RecursionError::UnboundedRecursion { .. }), ExpectedError::UnboundedRecursion) => true,
        (CheckError::Reserved(_), ExpectedError::ReservedPredicate) => true,
        (CheckError::SqlExpr(_), ExpectedError::UnsafeSqlExpr) => true,
        (CheckError::Cast(_), ExpectedError::UnsafeCastType) => true,
        (CheckError::Typing(_), ExpectedError::InvalidTyping) => true,
        (CheckError::Positional(_), ExpectedError::PositionalArguments) => true,
        (CheckError::Undefined(_), ExpectedError::UndefinedPredicate) => true,
        (CheckError::OrderBy(_), ExpectedError::MissingOrderBy) => true,
        (CheckError::Description(_), ExpectedError::MissingDescription) => true,
        (CheckError::Name(_), ExpectedError::MissingName) => true,
        (CheckError::Functor(_), ExpectedError::InvalidFunctor) => true,
        (CheckError::Directive(_), ExpectedError::InvalidDirective) => true,
        (CheckError::Safety(SafetyError::UnboundComparedVar { .. }), ExpectedError::UnboundComparedVar) => true,
        (CheckError::Arity(ArityError::DuplicateColumn { .. }), ExpectedError::DuplicateColumn) => true,
        (CheckError::Arity(ArityError::UnknownColumn { .. }), ExpectedError::UnknownColumn) => true,
        (CheckError::Assert(AssertionError::Malformed { .. }), ExpectedError::MalformedAssertion) => true,
        (CheckError::Assert(AssertionError::Statement { .. }), ExpectedError::InvalidAssertion) => true,
        (CheckError::Assert(AssertionError::DuplicateAssertion { .. }), ExpectedError::DuplicateAssertion) => true,
        (CheckError::TableRead(_), ExpectedError::TableRead) => true,
        _ => false,
    }
}

#[test]
fn verifier_tests() {
    let dir = fixtures_dir();

    if !dir.exists() {
        panic!("verifier_tests/fixtures/ directory not found");
    }

    let mut entries: Vec<_> = std::fs::read_dir(&dir)
        .unwrap()
        .filter_map(|e| e.ok())
        .filter(|e| {
            e.file_name()
                .to_str()
                .map(|s| s.ends_with(".l"))
                .unwrap_or(false)
        })
        .collect();
    entries.sort_by_key(|e| e.file_name());

    let mut passed = 0;
    let mut failed = Vec::new();
    let mut parse_errors = Vec::new();
    let mut missing_expected = Vec::new();

    for entry in &entries {
        let name = entry.file_name();
        let name = name.to_str().unwrap();
        let source = std::fs::read_to_string(entry.path()).unwrap();

        // Parse expected error from header
        let (Some(expected), Some(message)) = (parse_expected_error(&source), expected_message(&source, "")) else {
            missing_expected.push(name.to_string());
            continue;
        };

        // Parse the file
        let parsed = match parse_file(&source, None, &[]) {
            Ok(p) => p,
            Err(e) => {
                parse_errors.push((name.to_string(), e.message.clone()));
                continue;
            }
        };

        // Run verifier; its messages are read with the names the program writes.
        let result = validate(&parsed);
        let names = PredicateNames::of(&parsed);
        let written = |e: &CheckError| names.written(&e.to_string());

        // Check if expected error was found
        let found_expected = result.errors.iter().any(|e| error_matches(e, &expected) && written(e).contains(message));

        if found_expected {
            passed += 1;
        } else {
            let actual_errors: Vec<String> = result.errors.iter().map(written).collect();
            failed.push((name.to_string(), format!("{expected:?}: {message}"), actual_errors));
        }
    }

    eprintln!(
        "\n[verifier] {}/{} passed, {} failed, {} parse errors, {} without an expected error or message",
        passed,
        passed + failed.len(),
        failed.len(),
        parse_errors.len(),
        missing_expected.len()
    );

    if !failed.is_empty() {
        eprintln!("\nFailed tests:");
        for (name, expected, actual) in &failed {
            eprintln!("  {} - expected {}, got: {:?}", name, expected, actual);
        }
    }

    if !parse_errors.is_empty() {
        eprintln!("\nParse errors:");
        for (name, msg) in &parse_errors {
            eprintln!("  {} - {}", name, &msg[..msg.len().min(80)]);
        }
    }

    assert!(
        failed.is_empty() && parse_errors.is_empty() && missing_expected.is_empty(),
        "[verifier] {} failed, {} parse errors, {} without an expected error or message",
        failed.len(),
        parse_errors.len(),
        missing_expected.len()
    );

    assert!(passed >= 20, "[verifier] Expected at least 20 tests, found {}", passed);
}
