// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Which numbers a value holds, and those of a value that is one of two.
//!
//! The compiler leaves out the check of a NaN, or of a fraction, where it
//! knows a value holds none: a kind that says too little is a wrong row.
//! Verus proves [`Number::with`] the least kind that holds the numbers of
//! both.

use vstd::prelude::*;

verus! {

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Number {
    Int,
    /// Exact, with a fraction.
    Decimal,
    /// Floats that are never a NaN: those written out, and quotients.
    Finite,
    /// Floats, a NaN maybe among them.
    Float,
}

/// The numbers a kind tells apart.
pub enum Value {
    Whole,
    Fraction,
    /// A float no decimal holds.
    Rounded,
    NaN,
}

/// Whether a value of kind `of` may be `value`.
pub open spec fn holds(of: Number, value: Value) -> bool {
    match value {
        Value::Whole => true,
        Value::Fraction => of != Number::Int,
        Value::Rounded => of == Number::Finite || of == Number::Float,
        Value::NaN => of == Number::Float,
    }
}

/// Every value `less` holds, `more` does.
pub open spec fn covers(more: Number, less: Number) -> bool {
    forall|value: Value| #[trigger] holds(less, value) ==> holds(more, value)
}

impl Number {
    /// Of a value that is one of the two.
    pub fn with(self, other: Self) -> (both: Self)
        ensures
            covers(both, self),
            covers(both, other),
            forall|of: Number| covers(of, self) && covers(of, other) ==> #[trigger] covers(of, both),
            both == Number::Int <==> self == Number::Int && other == Number::Int,
    {
        let both = match (self, other) {
            (Number::Float, _) | (_, Number::Float) => Number::Float,
            (Number::Finite, _) | (_, Number::Finite) => Number::Finite,
            (Number::Int, Number::Int) => Number::Int,
            _ => Number::Decimal,
        };
        both
    }
}

} // verus!
