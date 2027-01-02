// Modified from: logica/type_inference/types/expression.py
// Original authors: Evgeny Skvortsov et al. (Logica Team, Google LLC)
// Original work: Copyright 2020 Google LLC, licensed under the Apache License, Version 2.0.
// Modifications: Copyright 2025-2026 Yoan Sallami (Synalinks Team), licensed under the Apache License, Version 2.0.

//! Expression types for the type inference graph.
//!
//! Ported from Python: type_inference/types/expression.py

use super::built_in::built_in_restrictions;
use super::intersection::intersect;
use super::types::Type;
use std::fmt;
use std::hash::{Hash, Hasher};

/// Expression identifier for type graph nodes.
#[derive(Debug, Clone)]
pub enum Expression {
    /// Reference to a predicate field: predicate_name.field (with predicate_id for multiple usages)
    PredicateAddressing {
        predicate_name: String,
        field: String,
        predicate_id: usize,
        expr_type: Type,
    },
    /// Subscript addressing: base.subscript_field
    SubscriptAddressing {
        base: Box<Expression>,
        subscript_field: String,
        expr_type: Type,
    },
    /// Variable reference
    Variable {
        variable_name: String,
        expr_type: Type,
    },
    /// String literal
    StringLiteral,
    /// Number literal
    NumberLiteral,
    /// Boolean literal
    BooleanLiteral,
    /// Null literal
    NullLiteral,
    /// The type a program declares of the other side (`x ~ Num`)
    Declared {
        text: String,
        expr_type: Type,
    },
    /// List literal with elements
    ListLiteral {
        elements: Vec<Expression>,
        expr_type: Type,
    },
    /// Record literal with fields
    RecordLiteral {
        fields: std::collections::HashMap<String, Expression>,
        expr_type: Type,
    },
}

impl Expression {
    /// Create a predicate addressing expression.
    pub fn predicate_addressing(predicate_name: &str, field: &str, predicate_id: usize) -> Self {
        let expr_type = built_in_restrictions(predicate_name, field).unwrap_or(Type::Any);
        Expression::PredicateAddressing {
            predicate_name: predicate_name.to_string(),
            field: field.to_string(),
            predicate_id,
            expr_type,
        }
    }

    /// Create a subscript addressing expression.
    pub fn subscript_addressing(base: Expression, subscript_field: &str) -> Self {
        Expression::SubscriptAddressing {
            base: Box::new(base),
            subscript_field: subscript_field.to_string(),
            expr_type: Type::Any,
        }
    }

    /// Create a variable expression.
    pub fn variable(name: &str) -> Self {
        Expression::Variable {
            variable_name: name.to_string(),
            expr_type: Type::Any,
        }
    }

    /// The type all elements of a list have (`[null, "a"]` holds texts), if they match.
    pub fn element_type(elements: &[Expression]) -> Option<Type> {
        elements.iter().try_fold(Type::Any, |known, element| intersect(known, element.get_type().clone(), (0, 0)).ok())
    }

    /// Create a list literal expression.
    pub fn list_literal(elements: Vec<Expression>) -> Self {
        let element_type = Self::element_type(&elements).unwrap_or(Type::Any);
        Expression::ListLiteral {
            elements,
            expr_type: Type::list(element_type),
        }
    }

    /// Create a record literal expression.
    pub fn record_literal(fields: std::collections::HashMap<String, Expression>) -> Self {
        let field_types: std::collections::HashMap<String, Type> = fields
            .iter()
            .map(|(k, v)| (k.clone(), v.get_type().clone()))
            .collect();
        Expression::RecordLiteral {
            fields,
            expr_type: Type::record(field_types, false),
        }
    }

    /// Get the type of this expression.
    pub fn get_type(&self) -> &Type {
        match self {
            Expression::PredicateAddressing { expr_type, .. } => expr_type,
            Expression::SubscriptAddressing { expr_type, .. } => expr_type,
            Expression::Variable { expr_type, .. } => expr_type,
            Expression::StringLiteral => &Type::String,
            Expression::NumberLiteral => &Type::Number,
            Expression::BooleanLiteral => &Type::Bool,
            Expression::NullLiteral => &Type::Any,
            Expression::Declared { expr_type, .. } => expr_type,
            Expression::ListLiteral { expr_type, .. } => expr_type,
            Expression::RecordLiteral { expr_type, .. } => expr_type,
        }
    }

    /// Set the type of this expression.
    pub fn set_type(&mut self, new_type: Type) {
        match self {
            Expression::PredicateAddressing { expr_type, .. } => *expr_type = new_type,
            Expression::SubscriptAddressing { expr_type, .. } => *expr_type = new_type,
            Expression::Variable { expr_type, .. } => *expr_type = new_type,
            Expression::StringLiteral | Expression::NumberLiteral | Expression::BooleanLiteral | Expression::Declared { .. } => {
                // Literals have fixed types
            }
            Expression::NullLiteral => {
                // Null type can be set
            }
            Expression::ListLiteral { expr_type, .. } => *expr_type = new_type,
            Expression::RecordLiteral { expr_type, .. } => *expr_type = new_type,
        }
    }

    /// Get predicate name if this is a PredicateAddressing.
    pub fn predicate_name(&self) -> Option<&str> {
        match self {
            Expression::PredicateAddressing { predicate_name, .. } => Some(predicate_name),
            _ => None,
        }
    }

    /// Get field name if this is a PredicateAddressing or SubscriptAddressing.
    pub fn field(&self) -> Option<&str> {
        match self {
            Expression::PredicateAddressing { field, .. } => Some(field),
            Expression::SubscriptAddressing { subscript_field, .. } => Some(subscript_field),
            _ => None,
        }
    }
}

impl Expression {
    /// The expression in the words of the program, for an error: "'x'",
    /// "column 'price' of 'Order'", "a string".
    pub fn describe(&self) -> String {
        match self {
            Expression::Variable { variable_name, .. } => {
                let name = variable_name.split('@').next().unwrap_or(variable_name);
                if name.starts_with('_') {
                    "a computed value".to_string()
                } else {
                    format!("'{}'", name)
                }
            }
            Expression::PredicateAddressing { predicate_name, field, .. } => {
                let named = predicate_name.starts_with(|c: char| c.is_ascii_alphabetic());
                match (named, field.as_str()) {
                    (true, "synalog_value") => format!("the value of '{}(...)'", predicate_name),
                    // A function's arguments are its columns col0, col1...
                    (true, f) if f.strip_prefix("col").is_some_and(|n| n.parse::<usize>().is_ok()) => {
                        let n: usize = f["col".len()..].parse().unwrap_or(0);
                        format!("argument {} of '{}(...)'", n + 1, predicate_name)
                    }
                    (true, _) => format!("column '{}' of '{}'", field, predicate_name),
                    (false, "synalog_value") => format!("the result of '{}'", predicate_name),
                    (false, _) => format!("an operand of '{}'", predicate_name),
                }
            }
            Expression::SubscriptAddressing { base, subscript_field, .. } => {
                format!("field '{}' of {}", subscript_field, base.describe())
            }
            Expression::StringLiteral => "a string".to_string(),
            Expression::NumberLiteral => "a number".to_string(),
            Expression::BooleanLiteral => "a boolean".to_string(),
            Expression::NullLiteral => "null".to_string(),
            Expression::Declared { text, .. } => format!("its declared type '{}'", text),
            Expression::ListLiteral { .. } => "a list".to_string(),
            Expression::RecordLiteral { .. } => "a record".to_string(),
        }
    }

    /// Write its text, each use of a predicate told apart from the others: a
    /// call is a vertex per use, and so are its fields.
    pub fn write_use(&self, f: &mut impl fmt::Write) -> fmt::Result {
        match self {
            Expression::PredicateAddressing { predicate_id, .. } => write!(f, "{}#{}", self, predicate_id),
            Expression::SubscriptAddressing { base, subscript_field, .. } => {
                base.write_use(f)?;
                write!(f, ".{}", subscript_field)
            }
            _ => write!(f, "{}", self),
        }
    }
}

impl fmt::Display for Expression {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Expression::PredicateAddressing {
                predicate_name,
                field,
                ..
            } => {
                write!(f, "PredicateAddressing({}.{})", predicate_name, field)
            }
            Expression::SubscriptAddressing {
                base,
                subscript_field,
                ..
            } => {
                write!(f, "SubscriptAddressing{}.{}", base, subscript_field)
            }
            Expression::Variable { variable_name, .. } => {
                write!(f, "Variable({})", variable_name)
            }
            Expression::StringLiteral => write!(f, "StringLiteral"),
            Expression::NumberLiteral => write!(f, "NumberLiteral"),
            Expression::BooleanLiteral => write!(f, "BooleanLiteral"),
            Expression::NullLiteral => write!(f, "NullLiteral"),
            Expression::Declared { text, .. } => write!(f, "Declared({})", text),
            Expression::ListLiteral { elements, .. } => {
                let elems: Vec<String> = elements.iter().map(|e| e.to_string()).collect();
                write!(f, "ListLiteral[{}]", elems.join(", "))
            }
            Expression::RecordLiteral { fields, .. } => {
                let mut items: Vec<_> = fields.iter().collect();
                items.sort_by_key(|(k, _)| *k);
                let fields_str: Vec<String> =
                    items.into_iter().map(|(k, v)| format!("{}: {}", k, v)).collect();
                write!(f, "RecordLiteral({})", fields_str.join(", "))
            }
        }
    }
}

impl PartialEq for Expression {
    fn eq(&self, other: &Self) -> bool {
        match (self, other) {
            (
                Expression::PredicateAddressing {
                    predicate_name: pn1,
                    field: f1,
                    predicate_id: id1,
                    ..
                },
                Expression::PredicateAddressing {
                    predicate_name: pn2,
                    field: f2,
                    predicate_id: id2,
                    ..
                },
            ) => pn1 == pn2 && f1 == f2 && id1 == id2,
            (
                Expression::SubscriptAddressing {
                    subscript_field: sf1,
                    ..
                },
                Expression::SubscriptAddressing {
                    subscript_field: sf2,
                    ..
                },
            ) => sf1 == sf2,
            (
                Expression::Variable {
                    variable_name: vn1, ..
                },
                Expression::Variable {
                    variable_name: vn2, ..
                },
            ) => vn1 == vn2,
            (Expression::StringLiteral, Expression::StringLiteral) => true,
            (Expression::NumberLiteral, Expression::NumberLiteral) => true,
            (Expression::BooleanLiteral, Expression::BooleanLiteral) => true,
            (Expression::NullLiteral, Expression::NullLiteral) => true,
            (Expression::Declared { text: t1, .. }, Expression::Declared { text: t2, .. }) => t1 == t2,
            (
                Expression::ListLiteral { elements: e1, .. },
                Expression::ListLiteral { elements: e2, .. },
            ) => e1 == e2,
            (
                Expression::RecordLiteral { fields: f1, .. },
                Expression::RecordLiteral { fields: f2, .. },
            ) => f1 == f2,
            _ => false,
        }
    }
}

impl Eq for Expression {}

impl Hash for Expression {
    fn hash<H: Hasher>(&self, state: &mut H) {
        self.to_string().hash(state);
    }
}
