// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Unified error handling for synalog.
//!
//! This module provides a consistent error hierarchy across parser, compiler,
//! and verifier components using `thiserror` for error definitions.
//!
//! Each error includes:
//! - A clear description of what went wrong
//! - Help text explaining how to fix the issue
//! - Context about the rule or location where the error occurred
//!
//! # Error Hierarchy
//!
//! ```text
//! SynalogError
//! ├── Parse(ParseError)
//! │   └── Syntax { message, location }
//! ├── Compile(CompileError)
//! │   └── Generic { message, rule }
//! ├── Verify(VerifyError)
//! │   ├── UnboundHeadVar { var, rule }
//! │   ├── UnboundComparedVar { var, rule }
//! │   ├── UnboundReadVar { var, rule }
//! │   ├── UnsafeNegation { var, rule }
//! │   ├── UnsafeAggregation { var, rule }
//! │   ├── NegativeCycle { predicates }
//! │   └── ArityMismatch { predicate, expected, actual }
//! └── Io(std::io::Error)
//! ```
//!
//! # Usage
//!
//! ```ignore
//! use synalog::errors::{Result, ParseError, CompileError};
//!
//! fn parse_and_compile(source: &str) -> Result<String> {
//!     let ast = parse(source)?;
//!     let sql = compile(&ast)?;
//!     Ok(sql)
//! }
//! ```

use thiserror::Error;

/// The tag every error synalog finds in a program starts with, followed by
/// its kind: `[ Error ] Syntax: ...`, `[ Error ] Verification: ...`,
/// `[ Error ] Compile: ...`.
pub const ERROR_TAG: &str = "[ Error ]";

/// `message` as synalog shows an error of `kind` ("Syntax",
/// "Verification", "Compile"): `[ Error ] <kind>: <message>`.
pub fn tagged(kind: &str, message: &str) -> String {
    format!("{ERROR_TAG} {kind}: {message}")
}

/// Result type alias using `anyhow::Error` for flexible error handling.
pub type Result<T> = std::result::Result<T, SynalogError>;

/// Top-level error type encompassing all synalog errors.
#[derive(Error, Debug)]
pub enum SynalogError {
    /// Parsing error.
    #[error(transparent)]
    Parse(#[from] ParseError),

    /// Compilation error.
    #[error(transparent)]
    Compile(#[from] CompileError),

    /// Verification error.
    #[error("{}", tagged("Verification", &.0.to_string()))]
    Verify(#[from] VerifyError),

    /// I/O error.
    #[error("I/O error: {0}")]
    Io(#[from] std::io::Error),
}

// ============================================================================
// Parse Errors
// ============================================================================

/// Errors that occur during parsing.
#[derive(Error, Debug, Clone)]
pub enum ParseError {
    /// Syntax error in source code.
    #[error("{}", tagged("Syntax", message))]
    Syntax {
        message: String,
        /// Source location context (before, highlighted, after).
        #[source]
        location: Option<SourceLocation>,
    },
}

/// Source location for error reporting.
#[derive(Debug, Clone)]
pub struct SourceLocation {
    /// Text before the error.
    pub before: String,
    /// Highlighted error text.
    pub highlighted: String,
    /// Text after the error.
    pub after: String,
    /// Line number (1-indexed).
    pub line: Option<usize>,
    /// Column number (1-indexed).
    pub column: Option<usize>,
}

impl std::fmt::Display for SourceLocation {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        if let (Some(line), Some(col)) = (self.line, self.column) {
            write!(f, "at line {}, column {}", line, col)
        } else {
            write!(f, "at '{}'", self.highlighted)
        }
    }
}

impl std::error::Error for SourceLocation {}

// ============================================================================
// Compile Errors
// ============================================================================

/// Errors that occur during compilation.
#[derive(Error, Debug, Clone)]
pub enum CompileError {
    /// Generic compilation error with rule context.
    #[error("{}", tagged("Compile", message))]
    Generic { message: String, rule: String },
}

// ============================================================================
// Verify Errors
// ============================================================================

/// Errors that occur during verification.
#[derive(Error, Debug, Clone)]
pub enum VerifyError {
    /// Variable in head not bound in body.
    #[error("Unbound variable '{var}' in head of rule: {rule}; {hint}")]
    UnboundHeadVar { var: String, rule: String, hint: String },

    /// Variable compared in the body but never given a value.
    #[error("Unbound variable '{var}': it is tested (compared, negated, matched) but never given a value in: {rule}; give it one with a predicate ('P(column: {var})') or 'in'")]
    UnboundComparedVar { var: String, rule: String },

    /// Variable whose value a unification reads (`s == x + 1`), bound by nothing.
    #[error("Unbound variable '{var}': its value is read but never given in: {rule}; give it one with a predicate ('P(column: {var})') or 'in'")]
    UnboundReadVar { var: String, rule: String },

    /// Variable only appears in negated context.
    #[error("Unsafe negation: variable '{var}' only appears negated in: {rule}; {hint}")]
    UnsafeNegation { var: String, rule: String, hint: String },

    /// Variable in aggregation not bound outside.
    #[error("Unsafe aggregation: variable '{var}' not bound outside aggregate in: {rule}; {hint}")]
    UnsafeAggregation { var: String, rule: String, hint: String },

    /// An aggregate (`Sum`, `Max`, `ArgMaxK`, ...) called outside an aggregation.
    #[error("{}", aggregate_outside_message(function, rule))]
    AggregateOutside { function: String, rule: String },

    /// A disjunction inside a negation or a combine, which does not compile.
    #[error("A disjunction inside a negation or a combine is not supported: write the alternatives as rules of a predicate of their own and use it there, in: {rule}")]
    DisjunctionInside { rule: String },

    /// A function used as a condition, which holds whatever its value.
    #[error("{}", function_as_condition_message(function, rule))]
    FunctionAsCondition { function: String, rule: String },

    /// Negative recursion cycle detected.
    #[error("Negative recursion cycle: {}; a predicate can not depend on its own negation: compute the negated predicate without reading the others of the cycle", predicates.join(" -> "))]
    NegativeCycle { predicates: Vec<String> },

    /// Recursive predicate has no base case.
    #[error("Recursive predicate '{predicate}' has no base case: add a rule of '{predicate}' whose body does not read '{predicate}' or what it recurses through (its first rows)")]
    NoBaseCase { predicate: String, rule: String },

    /// Trivial infinite loop.
    #[error("Trivial infinite loop: '{predicate}' calls itself with same arguments in: {rule}; the rule adds no row: remove it, or call '{predicate}' with other values")]
    TrivialLoop { predicate: String, rule: String },

    /// Recursive predicate without @Recursive bound.
    #[error("Recursive predicate '{predicate}' missing @Recursive annotation: add '@Recursive({predicate}, N);' before its rules, N the most steps the recursion takes")]
    UnboundedRecursion { predicate: String, rule: String },

    /// Predicate called with wrong arity.
    #[error("Arity mismatch for '{predicate}': expected {expected} arguments, got {actual}; use the same number everywhere '{predicate}' is defined or read")]
    ArityMismatch {
        predicate: String,
        expected: usize,
        actual: usize,
    },

    /// A built-in function called with a number of arguments it does not take.
    #[error("{reason}, in: {rule}")]
    BuiltInArguments { reason: String, rule: String },

    /// Named call references a column the definition does not provide.
    #[error("Unknown column '{column}' for predicate '{predicate}'; {}", match columns.is_empty() {
        true => format!("'{}' has no named column: name them in its head ('{}(column:)')", predicate, predicate),
        false => format!("its columns are {}: use one of them, or add '{}' to its head", columns.join(", "), column),
    })]
    UnknownColumn { predicate: String, column: String, columns: Vec<String> },

    /// A head names the same column twice.
    #[error("Column '{column}' appears twice in the head of '{predicate}': keep one '{column}:', or rename the other")]
    DuplicateColumn { predicate: String, column: String },

    /// Predicate name collides with a built-in library predicate.
    #[error("Reserved predicate name '{predicate}': it is a built-in {} and cannot be redefined; give yours another name", if *function { "function" } else { "library predicate" })]
    ReservedPredicateName { predicate: String, function: bool },

    /// Raw-SQL `SqlExpr` escape hatch used in a user rule.
    #[error("Unsafe SqlExpr in rule '{predicate}': raw SQL bypasses verification and portability; write it with Synalog's functions and operators")]
    UnsafeSqlExpr { predicate: String },

    /// A table the program reads, named with text that is not a table name.
    #[error("Invalid table name in rule '{predicate}': '{table}' is not a table name: write names of letters, digits and '_', joined by '.'")]
    InvalidTableName { predicate: String, table: String },

    /// A `Cast`/`TryCast` whose type name is not a plain type name.
    #[error("Unsafe Cast type in rule '{predicate}': '{type_name}' is not a type name: write a type of letters, digits, '_', spaces and balanced '()<>' (`TEXT`, `DECIMAL(38, 2)`, `ARRAY<INT64>`)")]
    UnsafeCastType { predicate: String, type_name: String },

    /// A declared type (`x ~ Int`) that cannot be.
    #[error("Invalid type: {message}, in: {rule}")]
    InvalidTyping { message: String, rule: String },

    /// A database table read outside the rule that declares it.
    #[error("'{table}' is a database table: read it through {}, not directly, in: {rule}", match declared_as {
        Some(p) => format!("'{}', the predicate that declares it", p),
        None => format!("a predicate that declares it (`Name(column:) :- {}(column:);`)", table),
    })]
    TableOutsideDeclaration { table: String, declared_as: Option<String>, rule: String },

    /// A file's front matter does not name the predicate it is about.
    #[error("The front matter has no name: give the predicate this file is about, the one that runs (name: ...)")]
    MissingName,

    /// A file's front matter has no description, or an empty one.
    #[error("The front matter has no description{}: say what {}, in the words someone would search for (description: ...)", match predicate { Some(p) => format!(" for '{}'", p), None => String::new() }, match predicate { Some(_) => "its rows are", None => "this file is about" })]
    MissingDescription { predicate: Option<String> },

    /// A directive (`@OrderBy`, `@Limit`, ...) that cannot apply.
    #[error("{message}")]
    InvalidDirective { message: String },

    /// A functor the compiler cannot apply (an argument the predicate does not depend on).
    #[error("{message}")]
    InvalidFunctor { message: String },

    /// The predicate a file's front matter names has no `@OrderBy`.
    #[error("Missing @OrderBy for '{predicate}', the predicate this file is about: without it its rows come back in no stable order and pages differ between runs; add @OrderBy({predicate}, \"column\"); before its rules")]
    MissingOrderBy { predicate: String },

    /// Positional arguments used where named arguments are required.
    #[error("Positional arguments in '{predicate}': Synalog requires named arguments; use `field_name: value` instead of positional arguments")]
    PositionalArguments { predicate: String },

    /// Reference to a predicate that is not defined and is not a built-in.
    #[error("Undefined predicate '{predicate}': {}", undefined_predicate_fix(predicate, suggestion.as_deref()))]
    UndefinedPredicate {
        predicate: String,
        suggestion: Option<String>,
        rule: String,
    },

    /// Call of a function that is not defined and is not a built-in.
    #[error("{}", undefined_function_message(function, suggestion.as_deref(), *aggregate))]
    UndefinedFunction {
        function: String,
        suggestion: Option<String>,
        rule: String,
        /// Called as an aggregation operator (`n? Stddev= x`).
        aggregate: bool,
    },

    /// `@Assert` not shaped as `(Predicate, name: "text", ...)`.
    #[error("Malformed {annotation}: {reason}")]
    MalformedAssertion {
        annotation: String,
        reason: String,
        rule: String,
    },

    /// `@Assert` statement that does not parse or contradicts the program.
    #[error("Invalid assertion '{predicate}.{name}': {reason}")]
    InvalidAssertion {
        predicate: String,
        name: String,
        reason: String,
    },

    /// The same assertion name stated twice for a predicate.
    #[error("Duplicate assertion '{predicate}.{name}': it is stated more than once; give each property its own name")]
    DuplicateAssertion { predicate: String, name: String },
}

// ============================================================================
// Verification Result (for multiple errors)
// ============================================================================

/// Result of verification containing potentially multiple errors.
#[derive(Debug, Default)]
pub struct VerifyResult {
    /// List of errors found.
    pub errors: Vec<VerifyError>,
    /// List of warnings.
    pub warnings: Vec<String>,
}

impl VerifyResult {
    /// Create an empty (valid) result.
    pub fn ok() -> Self {
        Self::default()
    }

    /// Check if verification passed.
    pub fn is_valid(&self) -> bool {
        self.errors.is_empty()
    }

    /// Add an error.
    pub fn add_error(&mut self, error: VerifyError) {
        self.errors.push(error);
    }

    /// Add a warning.
    pub fn add_warning(&mut self, warning: impl Into<String>) {
        self.warnings.push(warning.into());
    }

    /// Merge another result into this one.
    pub fn merge(&mut self, other: VerifyResult) {
        self.errors.extend(other.errors);
        self.warnings.extend(other.warnings);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_parse_error_display() {
        let err = ParseError::Syntax {
            message: "unexpected token '}'".to_string(),
            location: None,
        };
        assert!(err.to_string().contains("unexpected token"));
    }

    #[test]
    fn test_compile_error_display() {
        let err = CompileError::Generic {
            message: "boom".to_string(),
            rule: "Test(x) :- Foo(x)".to_string(),
        };
        assert!(err.to_string().contains("boom"));
    }

    #[test]
    fn test_verify_error_display() {
        let err = VerifyError::UnboundHeadVar {
            var: "y".to_string(),
            rule: "Test(x, y) :- Source(x)".to_string(),
            hint: String::new(),
        };
        assert!(err.to_string().contains("Unbound variable 'y'"));
    }

    #[test]
    fn test_negative_cycle_display() {
        let err = VerifyError::NegativeCycle {
            predicates: vec!["A".to_string(), "B".to_string(), "C".to_string()],
        };
        assert!(err.to_string().contains("A -> B -> C"));
    }

    #[test]
    fn test_verify_result() {
        let mut result = VerifyResult::ok();
        assert!(result.is_valid());

        result.add_error(VerifyError::UnboundHeadVar {
            var: "x".to_string(),
            rule: "Test(x) :- Source()".to_string(),
            hint: String::new(),
        });
        assert!(!result.is_valid());
    }
}

/// The aggregation operators the language reference documents
/// (docs/language/aggregation.md), listed in the errors that ask for one.
pub const AGGREGATION_OPERATORS: &[&str] = &[
    "+=", "++=", "Count=", "Min=", "Max=", "Avg=", "List=", "Set=", "ArgMax=", "ArgMin=", "Median=", "Mode=",
    "VarPop=", "VarSamp=", "StddevPop=", "StddevSamp=", "Countif=", "LogicalAnd=", "LogicalOr=",
    "ExactCount=", "AnyValue=", "Array=", "StringAgg=",
];

/// The message of [`VerifyError::UndefinedFunction`]: for an aggregation
/// operator, the operators there are; for a function, the closest name or
/// how to define it.
pub fn undefined_function_message(function: &str, suggestion: Option<&str>, aggregate: bool) -> String {
    if aggregate {
        let closest = match suggestion {
            Some(s) => format!("did you mean '{}='? The aggregation operators are", s),
            None => "write one of the aggregation operators".to_string(),
        };
        return format!(
            "Undefined aggregation operator '{function}=': not a built-in; {closest}: {}",
            AGGREGATION_OPERATORS.join(", ")
        );
    }
    match suggestion {
        Some(s) => format!("Undefined function '{function}': not defined and not a built-in; did you mean '{s}'?"),
        None => format!(
            "Undefined function '{function}': not defined and not a built-in; \
             define it ('{}(x) = ...;') or call a built-in function",
            // A function defined in the program starts with a capital.
            function[..1].to_uppercase() + &function[1..]
        ),
    }
}

/// What to do about a predicate that nothing defines, in a rule or an assertion.
pub fn undefined_predicate_fix(predicate: &str, suggestion: Option<&str>) -> String {
    match suggestion {
        Some(s) => format!("not defined and not a built-in; did you mean '{s}'?"),
        None => format!(
            "not defined and not a built-in; \
             define it with a rule ('{predicate}(column: ...) :- ...;') or fix its name"
        ),
    }
}

/// The message of an aggregate called outside an aggregation.
pub fn aggregate_outside_message(function: &str, rule: &str) -> String {
    if function == "ArgMaxK" || function == "ArgMinK" {
        return format!(
            "{f} is an aggregate that takes how many values to keep: name it with the count, \
             `Top2(x) = {f}(x, 2);`, and aggregate with it in a head with distinct, \
             `best? Top2= item -> score`, in: {rule}",
            f = function, rule = rule
        );
    }
    if function == "Quantile" {
        return format!(
            "Quantile is an aggregate that takes the fraction of the values below it: name it with \
             the fraction, `P90(x) = Quantile(x, 0.9);`, and aggregate with it in a head with \
             distinct, `p90? P90= x`, in: {rule}"
        );
    }
    format!(
        "'{f}' is an aggregate: aggregate in a head with distinct (`n? {f}= x`) or in a combine \
         (`(combine {f}= x :- ...)`), in: {rule}",
        f = function, rule = rule
    )
}

/// The message of [`VerifyError::FunctionAsCondition`].
pub fn function_as_condition_message(function: &str, rule: &str) -> String {
    format!(
        "'{f}' is a function: as a condition, {f}(...) holds whatever its value; \
         compare its value ({f}(...) == true) in: {rule}",
        f = function
    )
}
