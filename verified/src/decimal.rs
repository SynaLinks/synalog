// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! An integer compared with a number written with decimals.
//!
//! A proof of an assertion knows integers only: `x > 1.5`, of an integer `x`,
//! is given to it as `x > 1`. [`against`] says which test of integers a
//! comparison is, and Verus proves the two hold of the same integers. The
//! decimal is held exactly, as an integer over a power of ten (`15 / 10`).

#[cfg(verus_keep_ghost)]
use vstd::arithmetic::div_mod::*;
#[cfg(verus_keep_ghost)]
use vstd::arithmetic::mul::*;
use vstd::prelude::*;

verus! {

#[derive(Clone, Copy, PartialEq, Eq)]
pub enum Comparison {
    Equal,
    NotEqual,
    Less,
    AtMost,
    Greater,
    AtLeast,
}

pub open spec fn compares(a: int, op: Comparison, b: int) -> bool {
    match op {
        Comparison::Equal => a == b,
        Comparison::NotEqual => a != b,
        Comparison::Less => a < b,
        Comparison::AtMost => a <= b,
        Comparison::Greater => a > b,
        Comparison::AtLeast => a >= b,
    }
}

/// The comparison with its sides exchanged: `1.5 < x` is `x > 1.5`.
pub fn mirrored(op: Comparison) -> (r: Comparison)
    ensures forall|a: int, b: int| compares(a, r, b) == compares(b, op, a),
{
    match op {
        Comparison::Less => Comparison::Greater,
        Comparison::AtMost => Comparison::AtLeast,
        Comparison::Greater => Comparison::Less,
        Comparison::AtLeast => Comparison::AtMost,
        same => same,
    }
}

/// A test of an integer.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum Test {
    Is(i64),
    IsNot(i64),
    AtMost(i64),
    AtLeast(i64),
    Always,
    Never,
}

pub open spec fn passes(n: int, test: Test) -> bool {
    match test {
        Test::Is(k) => n == k,
        Test::IsNot(k) => n != k,
        Test::AtMost(k) => n <= k,
        Test::AtLeast(k) => n >= k,
        Test::Always => true,
        Test::Never => false,
    }
}

/// The test that `n op digits / scale` is of an integer `n`.
pub fn against(op: Comparison, digits: i64, scale: i64) -> (test: Test)
    requires
        scale > 0,
        -0x20_0000_0000_0000 <= digits <= 0x20_0000_0000_0000,
    ensures
        forall|n: int| #[trigger] passes(n, test) == compares(n * scale, op, digits as int),
{
    // Rounded down, whatever the sign.
    let mut below: i64 = if digits >= 0 { digits / scale } else { -((-digits) / scale) };
    proof {
        let whole = (if digits >= 0 { digits as int } else { -digits }) / scale as int;
        lemma_fundamental_div_mod(if digits >= 0 { digits as int } else { -digits as int }, scale as int);
        lemma_mod_bound(if digits >= 0 { digits as int } else { -digits as int }, scale as int);
        lemma_div_pos_is_pos(if digits >= 0 { digits as int } else { -digits as int }, scale as int);
        lemma_div_is_ordered_by_denominator(if digits >= 0 { digits as int } else { -digits as int }, 1, scale as int);
        lemma_mul_is_commutative(scale as int, whole);
        lemma_mul_unary_negation(whole, scale as int);
        assert(below * scale == if digits >= 0 { whole * scale } else { -(whole * scale) });
        assert(-scale < digits - below * scale < scale);
    }
    let exact = below as i128 * scale as i128 == digits as i128;
    if !exact && digits < 0 {
        proof {
            assert(below * scale > digits);
            lemma_mul_is_distributive_sub_other_way(scale as int, below as int, 1);
        }
        below = below - 1;
    }
    proof {
        assert(below * scale <= digits < below * scale + scale);
        assert forall|n: int| true implies #[trigger] (n * scale) <= digits <==> n <= below by {
            if n <= below {
                lemma_mul_inequality(n, below as int, scale as int);
            } else {
                lemma_mul_inequality(below + 1, n, scale as int);
                lemma_mul_is_distributive_add_other_way(scale as int, below as int, 1);
            }
        }
        assert forall|n: int| true implies ((#[trigger] (n * scale)) == digits <==> exact && n == below) by {
            if n * scale == digits {
                if n < below {
                    lemma_mul_inequality(n + 1, below as int, scale as int);
                    lemma_mul_is_distributive_add_other_way(scale as int, n, 1);
                }
            }
        }
    }
    match op {
        Comparison::Equal => if exact { Test::Is(below) } else { Test::Never },
        Comparison::NotEqual => if exact { Test::IsNot(below) } else { Test::Always },
        Comparison::AtMost => Test::AtMost(below),
        Comparison::Greater => Test::AtLeast(below + 1),
        Comparison::Less => Test::AtMost(if exact { below - 1 } else { below }),
        Comparison::AtLeast => Test::AtLeast(if exact { below } else { below + 1 }),
    }
}

} // verus!
