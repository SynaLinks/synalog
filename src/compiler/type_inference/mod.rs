// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Type inference system for Logica.
//!
//! This module provides type inference capabilities for Synalog programs,
//! ported from the Python implementation in `type_inference/`.
//!
//! # Overview
//!
//! The type inference system works by:
//! 1. Building a type graph from parsed Synalog rules using `TypesGraphBuilder`
//! 2. Connecting expressions with edges based on their relationships
//! 3. Running fixed-point inference to propagate types through the graph
//!
//! # Example
//!
//! ```ignore
//! use synalog::compiler::type_inference::{TypesGraphBuilder, TypeInference};
//!
//! let mut builder = TypesGraphBuilder::new();
//! let graphs = builder.run_rules(rules);
//! let mut inference = TypeInference::new(graphs);
//! inference.infer()?;
//!
//! let predicate_types = inference.all_predicate_types();
//! ```

mod built_in;
mod builder;
mod edge;
mod expression;
mod graph;
mod inference;
mod intersection;
mod types;

pub(crate) use built_in::built_in_restrictions;
pub use builder::TypesGraphBuilder;
pub use inference::TypeInference;
pub use intersection::intersect;
pub use types::Type;
