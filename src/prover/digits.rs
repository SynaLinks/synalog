// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! How an engine holds a number that is computed: exactly, or rounded.
//!
//! Measured on every engine:
//!
//! - whole numbers and decimals are added, subtracted and multiplied exactly,
//!   or stop at an error past [`DIGITS`] digits, while the result has at most
//!   [`KEPT`] digits after the point, or [`SCALE`] and [`DIGITS`] in all: past
//!   that, Databricks and BigQuery round. SQLite holds decimals in floats;
//! - a quotient, and what is computed with a float, is a float.

use crate::compiler::numbers::Number;

/// Digits of a decimal on every engine.
const DIGITS: u32 = 38;
/// Those after the point: BigQuery's NUMERIC has 9.
pub const SCALE: u32 = 9;
/// Those Databricks keeps after the point, whatever the others.
const KEPT: u32 = 6;
/// Digits a float tells apart, and holds of a whole number.
const IN_A_FLOAT: u32 = f64::DIGITS;
/// A float holds no number of more digits, and a proof knows no infinity.
pub const LARGEST: u32 = f64::MAX_10_EXP as u32;
/// Nor one nearer to zero than 10 to minus this, but zero.
const NEAREST: u32 = 324;
/// What adding takes from the digits of the least value there may be: a float
/// is a whole number of units of its last digit, and so is a sum.
const CANCELLED: u32 = f64::DIGITS + 2;
/// Digits of a count of rows, of 64 bits.
const ROWS: u32 = 19;
/// A decimal that SQLite computes in floats is zero, or at least a unit of its
/// last digit times this power of ten, one for each digit after the point.
const BELOW_A_DIGIT: u32 = 18;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Form {
    /// Of 64 bits, or a literal: at most `digits`.
    Whole { digits: u32 },
    /// Exact, with `scale` digits after the point and `whole` before.
    Decimal { whole: u32, scale: u32 },
    /// A float, at most 10^`whole`, and zero or at least 10^-`least`.
    Float { whole: u32, least: u32 },
}

use Form::*;

impl Form {
    /// Of a column of whole numbers: as wide as Databricks takes it.
    pub const INT: Form = Whole { digits: 20 };
    pub const NULL: Form = Whole { digits: 0 };

    /// Of a literal: one written with a point, or a power, is a float. None of
    /// one that no engine reads as such.
    pub fn literal(text: &str) -> Option<Self> {
        if text.parse::<i32>().is_ok() {
            return Some(Whole { digits: 10 });
        }
        if text.parse::<i64>().is_ok() {
            return Some(Self::INT);
        }
        let value = float(text)?;
        if value == 0.0 {
            return Some(Float { whole: 0, least: 0 });
        }
        let power = value.abs().log10().floor();
        Some(Float { whole: (power + 1.0).max(0.0) as u32, least: (-power).max(0.0) as u32 })
    }

    /// Of a stored float that is zero, or from 10^-`digits` to 10^`digits`.
    pub fn stored(digits: u32) -> Self {
        Float { whole: digits, least: digits }
    }

    /// Of a value of a table with no row yet.
    pub fn of_no_row(numbers: Number) -> Option<Self> {
        match numbers {
            Number::Int => None,
            Number::Decimal => Some(Decimal { whole: 0, scale: 0 }),
            _ => Some(Float { whole: 0, least: 0 }),
        }
    }

    /// How near zero it may be and not be it, as a power of ten.
    fn least(self) -> u32 {
        match self {
            Whole { .. } => 0,
            Decimal { scale, .. } => scale * BELOW_A_DIGIT,
            Float { least, .. } => least,
        }
    }

    /// Of a float that is computed, while it cannot pass the largest.
    fn float(whole: u32, least: u32) -> Option<Self> {
        (whole <= LARGEST).then_some(Float { whole, least: least.min(NEAREST) })
    }

    pub fn is_whole(self) -> bool {
        matches!(self, Whole { .. })
    }

    pub fn is_exact(self) -> bool {
        !matches!(self, Float { .. })
    }

    /// Digits before the point, and after.
    fn size(self) -> (u32, u32) {
        match self {
            Whole { digits } => (digits, 0),
            Decimal { whole, scale } => (whole, scale),
            Float { whole, .. } => (whole, 0),
        }
    }

    /// The digits before the point, of a value below 10 to that power.
    pub fn whole(self) -> u32 {
        self.size().0
    }

    /// Whether every engine's floats hold it as it is: a whole number, or what
    /// is stored in one.
    pub fn is_in_float(self) -> bool {
        self.whole() <= IN_A_FLOAT
    }

    /// Whether a float tells it from any other of as few digits.
    pub fn is_told_apart(self) -> bool {
        let (whole, scale) = self.size();
        whole + scale <= IN_A_FLOAT
    }

    /// Of a value that is one of the two, where that changes neither.
    pub fn or(self, other: Self) -> Option<Self> {
        let ((a, s), (b, t)) = (self.size(), other.size());
        match (self, other) {
            (Whole { .. }, Whole { .. }) => Some(Whole { digits: a.max(b) }),
            (Float { .. }, Float { .. }) => Self::float(a.max(b), self.least().max(other.least())),
            (Float { .. }, whole) | (whole, Float { .. }) => {
                (whole.is_whole() && whole.is_in_float()).then(|| Self::float(a.max(b), self.least().max(other.least())))?
            }
            _ => Self::exact(a.max(b), s.max(t)),
        }
    }

    /// Of an exact result, an error past the digits there are.
    fn exact(whole: u32, scale: u32) -> Option<Self> {
        let kept = scale <= KEPT || (scale <= SCALE && whole + scale <= DIGITS);
        kept.then(|| Decimal { whole: whole.min(DIGITS - scale), scale })
    }

    /// Of a result of `+`, `-` or `*`. None when an engine rounds a decimal,
    /// or when it may pass the largest float.
    pub fn of(operator: char, left: Self, right: Self) -> Option<Self> {
        if left.is_whole() && right.is_whole() {
            return Some(Self::INT);
        }
        let ((a, s), (b, t)) = (left.size(), right.size());
        let (whole, scale) = if operator == '*' { (a + b, s + t) } else { (a.max(b) + 1, s.max(t)) };
        if left.is_exact() && right.is_exact() {
            return Self::exact(whole, scale);
        }
        // One more: the result is rounded.
        let least = if operator == '*' { left.least() + right.least() + 1 } else { left.least().max(right.least()) + CANCELLED };
        Self::float(whole, least)
    }

    /// Of a quotient.
    pub fn quotient(left: Self, right: Self) -> Option<Self> {
        Self::float(left.whole() + right.least(), left.least() + right.whole() + 1)
    }

    /// Of a remainder by `right`, no wider than either side.
    pub fn remainder(left: Self, right: Self) -> Option<Self> {
        if left.is_whole() && right.is_whole() {
            return Some(Self::INT);
        }
        let ((a, s), (b, t)) = (left.size(), right.size());
        (left.is_exact() && right.is_exact()).then(|| Self::exact(a.min(b), s.max(t)))?
    }

    /// Of a power by a whole number, a float.
    pub fn power(self, by: u32) -> Option<Self> {
        Self::float(self.whole().checked_mul(by)?.max(1), self.least().checked_mul(by)?.saturating_add(1))
    }

    /// Of a `Sum=`.
    pub fn sum(self) -> Option<Self> {
        match self {
            Whole { .. } => Some(Self::INT),
            Decimal { scale, .. } => Self::exact(DIGITS - scale.min(DIGITS), scale),
            Float { whole, least } => Self::float(whole + ROWS, least + CANCELLED),
        }
    }

    /// Whether the floats two exact numbers become are in the order of the two.
    pub fn stay_ordered(left: Self, right: Self) -> bool {
        (left.is_exact() && right.is_exact() && left.size().1 == right.size().1) || (left.is_told_apart() && right.is_told_apart())
    }

    /// Whether comparing it with `literal`, a number with a point, in floats
    /// is comparing the two: neither has digits that a float mixes up there.
    pub fn is_apart_from(self, literal: &str) -> bool {
        let Some((_, decimals)) = literal.split_once('.') else { return false };
        if !literal.bytes().all(|c| c.is_ascii_digit() || b"-.".contains(&c)) {
            return false;
        }
        let digits = literal.bytes().filter(u8::is_ascii_digit).count() as u32;
        let (_, scale) = self.size();
        // Below a million, numbers of `SCALE` digits after the point have as
        // many as a float tells apart; those further are on the same side.
        let near = literal.parse::<f64>().is_ok_and(|n| n.abs() < 1e6) && decimals.len() as u32 <= SCALE && scale <= SCALE;
        self.is_exact() && (near || (digits <= IN_A_FLOAT && self.is_told_apart()))
    }
}

/// A literal that is a float, as engines read it.
pub fn float(text: &str) -> Option<f64> {
    text.parse::<f64>().ok().filter(|value| value.is_finite() && text.contains(['.', 'e', 'E']))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_result_is_exact_while_every_engine_keeps_its_digits() {
        let price = Decimal { whole: 10, scale: 2 };
        assert_eq!(Form::of('+', price, price), Some(Decimal { whole: 11, scale: 2 }));
        assert_eq!(Form::of('*', price, Form::INT), Some(Decimal { whole: 30, scale: 2 }));
        assert_eq!(price.sum().and_then(|total| Form::of('-', total, total)), Some(Decimal { whole: 36, scale: 2 }));
        let fine = Decimal { whole: 28, scale: 9 };
        assert_eq!(Form::of('+', fine, price), Some(Decimal { whole: 29, scale: 9 }));
        assert_eq!(Form::of('+', fine, fine).and_then(|sum| Form::of('+', sum, fine)), None);
        assert_eq!(Form::of('*', fine, price), None);
    }

    #[test]
    fn a_float_is_never_infinite() {
        let price = Decimal { whole: 10, scale: 2 };
        assert_eq!(Form::quotient(price, Form::INT), Some(Float { whole: 10, least: 57 }));
        assert_eq!(Form::quotient(price, Form::literal("0.05").unwrap()), Some(Float { whole: 12, least: 37 }));
        // `1 / x` may be as large as `x` is near zero, and `1 / (x - y)` more.
        let column = Form::stored(150);
        assert_eq!(Form::quotient(Form::INT, column), Some(Float { whole: 170, least: 151 }));
        let gap = Form::of('-', column, column).unwrap();
        assert_eq!(Form::quotient(Form::INT, gap), Some(Float { whole: 187, least: 152 }));
        assert_eq!(Form::quotient(column, gap), None);
        assert_eq!(Form::of('*', Form::stored(200), Form::stored(200)), None);
        assert_eq!(Form::literal("123.5"), Some(Float { whole: 3, least: 0 }));
        assert_eq!((Form::literal("1e400"), Form::literal("9223372036854775808")), (None, None));
    }

    #[test]
    fn a_decimal_is_told_from_a_number_written_with_few_digits() {
        let total = Decimal { whole: 30, scale: 4 };
        assert!(total.is_apart_from("0.000000001") && total.is_apart_from("-1.5"));
        assert!(!total.is_apart_from("12345678.5") && !total.is_apart_from("1e-9"));
        assert!(Decimal { whole: 10, scale: 2 }.is_apart_from("12345678.5"));
    }
}
