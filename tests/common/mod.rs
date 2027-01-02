//! Shared test utilities for integration tests.
//!
//! This module is compiled into every integration-test binary that does `mod
//! common;`, but each binary uses only the subset of helpers it needs, so the
//! rest read as dead code *in that binary*. That is inherent to the shared
//! `tests/common` pattern, so suppress `dead_code` module-wide rather than
//! per-item.
#![allow(dead_code)]

/// Normalize JSON by re-parsing through serde for consistent formatting.
/// Strips metadata fields that differ between Python and Rust parsers.
/// Sorts rules by predicate name for order-independent comparison.
pub fn normalize_json(s: &str) -> String {
    let mut v: serde_json::Value = serde_json::from_str(s).unwrap_or_else(|e| {
        panic!("Invalid JSON: {}\nInput: {}", e, &s[..s.len().min(200)]);
    });

    // Strip metadata fields that differ between Python and Rust parsers
    strip_parser_metadata(&mut v);

    // Sort rules by predicate name for order-independent comparison
    if let Some(obj) = v.as_object_mut() {
        if let Some(rules) = obj.get_mut("rule") {
            if let Some(arr) = rules.as_array_mut() {
                arr.sort_by(|a, b| {
                    let name_a = a.get("head")
                        .and_then(|h| h.get("predicate_name"))
                        .and_then(|n| n.as_str())
                        .unwrap_or("");
                    let name_b = b.get("head")
                        .and_then(|h| h.get("predicate_name"))
                        .and_then(|n| n.as_str())
                        .unwrap_or("");
                    name_a.cmp(name_b)
                });
            }
        }
    }

    serde_json::to_string_pretty(&v).unwrap()
}

/// Recursively strip parser-specific metadata fields from JSON.
fn strip_parser_metadata(v: &mut serde_json::Value) {
    match v {
        serde_json::Value::Object(obj) => {
            // Remove top-level metadata
            obj.remove("file_name");
            obj.remove("imported_predicates");
            // Synalog's own: the names imported predicates were written with.
            obj.remove("predicate_names");
            obj.remove("predicates_prefix");
            // Remove expression_heritage (source text, differs between parsers)
            obj.remove("expression_heritage");
            // Recursively process all values
            for value in obj.values_mut() {
                strip_parser_metadata(value);
            }
        }
        serde_json::Value::Array(arr) => {
            for item in arr.iter_mut() {
                strip_parser_metadata(item);
            }
        }
        _ => {}
    }
}

/// The predicate of the last rule the fixture itself writes: what a fixture
/// tests. A rule is the fixture's when its text (`full_text`, verbatim) is in
/// `source`, not merged in from an imported file; the last one is the one
/// written last. The parser appends rules of its own (a predicate with several
/// aggregating rules becomes `P_MultBodyAggAux` and a `P` rule at the end),
/// carrying the text of the rule they come from: of the rules at the latest
/// position, the last parsed holds the written name. A functor application
/// (`F := G(...)`, an `@Make` rule) defines `F`.
pub fn last_predicate(parsed: &synalog::parser::Json, source: &str) -> Option<String> {
    let mut last = None;
    let mut last_position = 0;
    for rule in parsed.as_object().get("rule")?.as_array() {
        let rule = rule.as_object();
        let Some(head) = rule.get("head") else { continue };
        let head = head.as_object();
        let name = match head.get("call") {
            Some(call) => call.as_object().get("predicate_name").map(|p| p.as_str().to_string()),
            None => head.get("predicate_name").map(|p| p.as_str().to_string()),
        };
        let name = if name.as_deref() == Some("@Make") { made_predicate(head) } else { name };
        let position = rule.get("full_text").and_then(|text| source.find(text.as_str()));
        if let (Some(name), Some(position)) = (name, position) {
            if !name.starts_with('@') && !name.starts_with('_') && position >= last_position {
                last = Some(name);
                last_position = position;
            }
        }
    }
    last
}

/// The predicate an `@Make` head defines: its first argument.
fn made_predicate(head: &synalog::parser::JsonObject) -> Option<String> {
    let first = head.get("record")?.as_object().get("field_value")?.as_array().first()?;
    let value = &first.as_object()["value"];
    let expression = value.as_object().get("expression").unwrap_or(value);
    let literal = expression.as_object().get("literal")?;
    let predicate = literal.as_object().get("the_predicate")?;
    Some(predicate.as_object().get("predicate_name")?.as_str().to_string())
}

/// The message a fixture expects to be refused with on an engine: the text of
/// its `# Expected Message:` line, or of an `# Expected Message (trino, presto):`
/// that names the engine; a part of what synalog says.
pub fn expected_message<'a>(source: &'a str, engine: &str) -> Option<&'a str> {
    source.lines().find_map(|line| {
        let (engines, message) = line.strip_prefix("# Expected Message")?.split_once(':')?;
        let engines = engines.trim().trim_start_matches('(').trim_end_matches(')');
        (engines.is_empty() || engines.split(',').any(|e| e.trim() == engine)).then(|| message.trim())
    })
}
