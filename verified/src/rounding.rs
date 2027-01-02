// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! What a proof of an assertion is told of a number that an engine rounds.
//!
//! Z3 does not compute a quotient, nor what is computed in floats: it takes
//! the result for an unknown function of the operands, with a few facts
//! (`synalog::prover::rounding`). A fact that some result breaks would prove
//! what is false. Proved here of every rounding ([`rounds`]) that keeps the
//! order of numbers, leaves a float as it is, has no sign of its own, and is
//! off by a small part of the number: that of IEEE 754, to the nearest.
//!
//!   * [`lemma_in_float`]: a number once in a float keeps its side of 0, 1 and
//!     -1;
//!   * [`lemma_sum`], [`lemma_product`], [`lemma_quotient`]: how a result
//!     compares with its operands, with 0 and with 1;
//!   * [`lemma_total`]: a sum of floats, added in any order, against the
//!     values it adds;
//!   * [`lemma_remainder`]: `%` of integers, from the remainder that Z3 knows,
//!     which is never negative.
//!
//!   * [`lemma_remainder_of_reals`]: `%` of decimals;
//!   * [`lemma_power`]: `^` by a whole number, of any result next to the exact
//!     one, as libraries compute it without rounding it to the nearest.
//!
//! The exact result being in the range of floats is for the prover to check:
//! `synalog::prover::digits` bounds it.

use vstd::prelude::*;

verus! {

/// A rounding of numbers, and the numbers it leaves as they are.
pub ghost struct Rounding {
    pub round: spec_fn(real) -> real,
    pub float: spec_fn(real) -> bool,
    /// How far a number is rounded at most, as a part of it, and in itself.
    pub relative: real,
    pub absolute: real,
}

pub open spec fn size(x: real) -> real {
    if x >= 0real { x } else { -x }
}

pub open spec fn rounds(f: Rounding) -> bool {
    &&& forall|x: real, y: real| x <= y ==> #[trigger] (f.round)(x) <= #[trigger] (f.round)(y)
    &&& forall|x: real| #[trigger] (f.float)(x) ==> (f.round)(x) == x
    &&& forall|x: real| #[trigger] (f.float)((f.round)(x))
    &&& forall|x: real| (f.float)(x) ==> #[trigger] (f.float)(-x)
    &&& (f.float)(0real) && (f.float)(1real)
    &&& forall|x: real| size(#[trigger] (f.round)(x) - x) <= size(x) * f.relative + f.absolute
    &&& 0real <= f.relative < 1real
    &&& 0real <= f.absolute
}

/// The order of a number and a float is kept.
proof fn lemma_beside(f: Rounding, x: real, float: real)
    requires rounds(f), (f.float)(float),
    ensures
        x >= float ==> (f.round)(x) >= float,
        x <= float ==> (f.round)(x) <= float,
        x >= -float ==> (f.round)(x) >= -float,
        x <= -float ==> (f.round)(x) <= -float,
{
    assert((f.float)(-float));
    assert((f.round)(float) == float && (f.round)(-float) == -float);
}

pub proof fn lemma_in_float(f: Rounding, x: real)
    requires rounds(f),
    ensures ({
        let r = (f.round)(x);
        &&& (x >= 0real ==> r >= 0real) && (x <= 0real ==> r <= 0real)
        &&& (x >= 1real ==> r >= 1real) && (x <= 1real ==> r <= 1real)
        &&& (x >= -1real ==> r >= -1real) && (x <= -1real ==> r <= -1real)
        &&& size(r - x) <= size(x) * f.relative + f.absolute
    }),
{
    lemma_beside(f, x, 0real);
    lemma_beside(f, x, 1real);
}

/// `a + b`, of the floats `a` and `b`, which `x` and `y` are once in floats:
/// by `to`, which may be another conversion, in the order of numbers and odd.
pub proof fn lemma_sum(f: Rounding, to: spec_fn(real) -> real, x: real, y: real)
    requires
        rounds(f),
        (f.float)(to(x)),
        (f.float)(to(y)),
        forall|u: real, v: real| u <= v ==> #[trigger] to(u) <= #[trigger] to(v),
        forall|u: real| #[trigger] to(-u) == -to(u),
    ensures ({
        let (a, b) = (to(x), to(y));
        let r = (f.round)(a + b);
        &&& (b >= 0real ==> r >= a) && (b <= 0real ==> r <= a)
        &&& (a >= 0real ==> r >= b) && (a <= 0real ==> r <= b)
        &&& (x + y >= 0real ==> r >= 0real) && (x + y <= 0real ==> r <= 0real)
        &&& (a + b >= 0real ==> r >= 0real) && (a + b <= 0real ==> r <= 0real)
        &&& size(r - (a + b)) <= (size(a) + size(b)) * f.relative + f.absolute
    }),
{
    let (a, b) = (to(x), to(y));
    lemma_beside(f, a + b, a);
    lemma_beside(f, a + b, b);
    lemma_beside(f, a + b, 0real);
    assert(to(-y) == -to(y));
    if x + y >= 0real { assert(to(-y) <= to(x)); }
    if x + y <= 0real { assert(to(x) <= to(-y)); }
    let (whole, parts, part) = (size(a + b), size(a) + size(b), f.relative);
    assert(whole * part <= parts * part) by (nonlinear_arith) requires whole <= parts, part >= 0real;
}

/// What the facts say of the sign of a product, or of a quotient.
pub open spec fn has_sign(a: real, b: real, r: real) -> bool {
    &&& (a >= 0real && b >= 0real || a <= 0real && b <= 0real ==> r >= 0real)
    &&& (a >= 0real && b <= 0real || a <= 0real && b >= 0real ==> r <= 0real)
}

/// `a * b`, of floats.
pub proof fn lemma_product(f: Rounding, a: real, b: real)
    requires rounds(f), (f.float)(a), (f.float)(b),
    ensures ({
        let r = (f.round)(a * b);
        &&& has_sign(a, b, r)
        &&& (size(b) <= 1real ==> size(r) <= size(a)) && (size(b) >= 1real ==> size(r) >= size(a))
        &&& (size(a) <= 1real ==> size(r) <= size(b)) && (size(a) >= 1real ==> size(r) >= size(b))
        &&& size(r - a * b) <= size(a * b) * f.relative + f.absolute
    }),
{
    let p = a * b;
    lemma_beside(f, p, 0real);
    lemma_beside(f, p, a);
    lemma_beside(f, p, b);
    assert(a >= 0real && b >= 0real || a <= 0real && b <= 0real ==> p >= 0real) by (nonlinear_arith) requires p == a * b;
    assert(a >= 0real && b <= 0real || a <= 0real && b >= 0real ==> p <= 0real) by (nonlinear_arith) requires p == a * b;
    lemma_part(a, b);
    lemma_part(b, a);
    assert(b * a == a * b) by (nonlinear_arith);
}

/// A product against one side, as the other is below 1 or above.
proof fn lemma_part(a: real, b: real)
    ensures
        size(b) <= 1real ==> size(a * b) <= size(a),
        size(b) >= 1real ==> size(a * b) >= size(a),
{
    let (s, t) = (size(a), size(b));
    assert(size(a * b) == s * t) by {
        assert((-a) * b == -(a * b) && a * (-b) == -(a * b) && (-a) * (-b) == a * b) by (nonlinear_arith);
        assert(a >= 0real && b >= 0real ==> a * b >= 0real) by (nonlinear_arith);
        assert(a <= 0real && b <= 0real ==> a * b >= 0real) by (nonlinear_arith);
        assert(a >= 0real && b <= 0real ==> a * b <= 0real) by (nonlinear_arith);
        assert(a <= 0real && b >= 0real ==> a * b <= 0real) by (nonlinear_arith);
    }
    assert(t <= 1real ==> s * t <= s) by (nonlinear_arith) requires s >= 0real, t >= 0real;
    assert(t >= 1real ==> s * t >= s) by (nonlinear_arith) requires s >= 0real, t >= 0real;
}

/// `a / b`, of the floats `a` and `b` that `x` and `y` are once in floats.
pub proof fn lemma_quotient(f: Rounding, to: spec_fn(real) -> real, x: real, y: real)
    requires
        rounds(f),
        (f.float)(to(x)),
        (f.float)(to(y)),
        to(y) != 0real,
        forall|u: real, v: real| u <= v ==> #[trigger] to(u) <= #[trigger] to(v),
        forall|u: real| #[trigger] to(-u) == -to(u),
        to(0real) == 0real,
    ensures ({
        let (a, b) = (to(x), to(y));
        let r = (f.round)(a / b);
        &&& has_sign(a, b, r)
        &&& (size(b) >= 1real ==> size(r) <= size(a)) && (size(b) <= 1real ==> size(r) >= size(a))
        &&& (size(x) <= size(y) ==> size(r) <= 1real) && (size(x) >= size(y) ==> size(r) >= 1real)
        &&& (size(a) <= size(b) ==> size(r) <= 1real) && (size(a) >= size(b) ==> size(r) >= 1real)
        &&& size(r - a / b) <= size(a / b) * f.relative + f.absolute
    }),
{
    let (a, b) = (to(x), to(y));
    let q = a / b;
    assert(q * b == a) by (nonlinear_arith) requires q == a / b, b != 0real;
    lemma_beside(f, q, 0real);
    lemma_beside(f, q, 1real);
    lemma_beside(f, q, a);
    assert(a >= 0real && b >= 0real || a <= 0real && b <= 0real ==> q >= 0real) by (nonlinear_arith) requires q * b == a, b != 0real;
    assert(a >= 0real && b <= 0real || a <= 0real && b >= 0real ==> q <= 0real) by (nonlinear_arith) requires q * b == a, b != 0real;
    lemma_part(q, b);
    // `b` is `q * b` over `q`: the two sides change places.
    lemma_part(b, q);
    assert(b * q == q * b) by (nonlinear_arith);
    assert(size(q) > 1real ==> size(b * q) > size(b)) by {
        let (s, t) = (size(b), size(q));
        assert(t > 1real ==> s * t > s) by (nonlinear_arith) requires s > 0real;
        lemma_size(b, q);
    }
    assert(size(q) < 1real ==> size(b * q) < size(b)) by {
        let (s, t) = (size(b), size(q));
        assert(t < 1real ==> s * t < s) by (nonlinear_arith) requires s > 0real;
        lemma_size(b, q);
    }
    assert(to(-x) == -to(x) && to(-y) == -to(y));
    assert(to(size(x)) == size(a)) by {
        if x >= 0real { assert(to(0real) <= to(x)); } else { assert(to(x) <= to(0real)); }
    }
    assert(to(size(y)) == size(b)) by {
        if y >= 0real { assert(to(0real) <= to(y)); } else { assert(to(y) <= to(0real)); }
    }
}

proof fn lemma_size(a: real, b: real)
    ensures size(a * b) == size(a) * size(b),
{
    assert((-a) * b == -(a * b) && a * (-b) == -(a * b) && (-a) * (-b) == a * b) by (nonlinear_arith);
    assert(a >= 0real && b >= 0real ==> a * b >= 0real) by (nonlinear_arith);
    assert(a <= 0real && b <= 0real ==> a * b >= 0real) by (nonlinear_arith);
    assert(a >= 0real && b <= 0real ==> a * b <= 0real) by (nonlinear_arith);
    assert(a <= 0real && b >= 0real ==> a * b <= 0real) by (nonlinear_arith);
}

/// An order an engine adds values in, each sum of two being rounded.
pub enum Order {
    Value(real),
    Sum(Box<Order>, Box<Order>),
}

pub open spec fn total(f: Rounding, order: Order) -> real
    decreases order,
{
    match order {
        Order::Value(v) => v,
        Order::Sum(left, right) => (f.round)(total(f, *left) + total(f, *right)),
    }
}

pub open spec fn adds(order: Order, v: real) -> bool
    decreases order,
{
    match order {
        Order::Value(w) => v == w,
        Order::Sum(left, right) => adds(*left, v) || adds(*right, v),
    }
}

/// Of floats none of which is negative, the sum is at least each; none of
/// which is positive, at most each.
pub proof fn lemma_total(f: Rounding, order: Order, v: real)
    requires
        rounds(f),
        adds(order, v),
        forall|w: real| adds(order, w) ==> #[trigger] (f.float)(w),
    ensures
        (f.float)(total(f, order)),
        (forall|w: real| #[trigger] adds(order, w) ==> w >= 0real) ==> total(f, order) >= v,
        (forall|w: real| #[trigger] adds(order, w) ==> w <= 0real) ==> total(f, order) <= v,
    decreases order,
{
    if let Order::Sum(left, right) = order {
        let some = |part: Order| choose|w: real| adds(part, w);
        lemma_adds(*left);
        lemma_adds(*right);
        assert forall|w: real| adds(*left, w) implies #[trigger] (f.float)(w) by { assert(adds(order, w)); }
        assert forall|w: real| adds(*right, w) implies #[trigger] (f.float)(w) by { assert(adds(order, w)); }
        let (a, b) = (total(f, *left), total(f, *right));
        let (u, w) = (if adds(*left, v) { v } else { some(*left) }, if adds(*right, v) { v } else { some(*right) });
        lemma_total(f, *left, u);
        lemma_total(f, *right, w);
        lemma_beside(f, a + b, a);
        lemma_beside(f, a + b, b);
        if forall|w: real| #[trigger] adds(order, w) ==> w >= 0real {
            assert forall|w: real| #[trigger] adds(*left, w) implies w >= 0real by { assert(adds(order, w)); }
            assert forall|w: real| #[trigger] adds(*right, w) implies w >= 0real by { assert(adds(order, w)); }
        }
        if forall|w: real| #[trigger] adds(order, w) ==> w <= 0real {
            assert forall|w: real| #[trigger] adds(*left, w) implies w <= 0real by { assert(adds(order, w)); }
            assert forall|w: real| #[trigger] adds(*right, w) implies w <= 0real by { assert(adds(order, w)); }
        }
    }
}

proof fn lemma_adds(order: Order)
    ensures exists|w: real| adds(order, w),
    decreases order,
{
    match order {
        Order::Value(v) => assert(adds(order, v)),
        Order::Sum(left, _) => {
            lemma_adds(*left);
            let w = choose|w: real| adds(*left, w);
            assert(adds(order, w));
        }
    }
}

/// `a % b` as engines give it, from the one of Z3, `least`, which is never
/// negative: of the sign of `a`, below `b`, and `a` less a multiple of `b`.
pub proof fn lemma_remainder(a: int, b: int)
    requires b != 0,
    ensures ({
        let least = a % b;
        let size = if b >= 0 { b } else { -b };
        let r = if a >= 0 || least == 0 { least } else { least - size };
        &&& (a >= 0 ==> 0 <= r < size) && (a <= 0 ==> -size < r <= 0)
        &&& exists|q: int| a == #[trigger] (q * b) + r
    }),
{
    let least = a % b;
    let (size, one) = if b >= 0 { (b, 1int) } else { (-b, -1int) };
    let r = if a >= 0 || least == 0 { least } else { least - size };
    assert(a == (a / b) * b + least && 0 <= least < size) by (nonlinear_arith) requires b != 0, least == a % b, size == (if b >= 0 { b } else { -b });
    assert(a == 0 ==> least == 0) by (nonlinear_arith) requires b != 0, least == a % b;
    if r == least {
        assert(a == (a / b) * b + r);
    } else {
        assert((a / b + one) * b == (a / b) * b + one * b) by (nonlinear_arith);
        assert(one * b == size);
        assert(a == (a / b + one) * b + r);
    }
}

/// `a % b` of decimals: `a` less `b` times the whole part of the quotient, `q`.
pub proof fn lemma_remainder_of_reals(a: real, b: real, q: int)
    requires
        b != 0real,
        size(q as real * b) <= size(a),
        size(a) < size(q as real * b) + size(b),
        q != 0 ==> (q as real * b >= 0real <==> a >= 0real),
    ensures ({
        let r = a - q as real * b;
        &&& (a >= 0real ==> r >= 0real) && (a <= 0real ==> r <= 0real)
        &&& size(r) < size(b) && size(r) <= size(a)
        &&& (size(a) < size(b) ==> r == a)
    }),
{
    let (n, whole) = (q as real, q as real * b);
    assert(q == 0 ==> whole == 0real) by (nonlinear_arith) requires whole == q as real * b;
    if q != 0 {
        lemma_size(n, b);
        assert(size(n) >= 1real);
        let (s, t) = (size(n), size(b));
        assert(s * t >= t) by (nonlinear_arith) requires s >= 1real, t >= 0real;
    }
}

pub open spec fn power(a: real, n: nat) -> real
    decreases n,
{
    if n == 0 { 1real } else { a * power(a, (n - 1) as nat) }
}

/// The sign and the size of the exact power.
proof fn lemma_exact_power(a: real, n: nat)
    requires n >= 1,
    ensures
        n % 2 == 0 ==> power(a, n) >= 0real,
        n % 2 == 1 ==> (a >= 0real ==> power(a, n) >= 0real) && (a <= 0real ==> power(a, n) <= 0real),
        size(a) <= 1real ==> size(power(a, n)) <= size(a),
        size(a) >= 1real ==> size(power(a, n)) >= size(a),
    decreases n,
{
    reveal_with_fuel(power, 2);
    if n == 1 {
        assert(a * 1real == a) by (nonlinear_arith);
    } else {
        let p = power(a, (n - 1) as nat);
        lemma_exact_power(a, (n - 1) as nat);
        assert(power(a, n) == a * p);
        lemma_part(a, p);
        assert(a >= 0real && p >= 0real || a <= 0real && p <= 0real ==> a * p >= 0real) by (nonlinear_arith);
        assert(a >= 0real && p <= 0real || a <= 0real && p >= 0real ==> a * p <= 0real) by (nonlinear_arith);
    }
}

/// `a ^ n` of a float, `r` being on the side of every float that the exact
/// power is.
pub proof fn lemma_power(float: spec_fn(real) -> bool, a: real, n: nat, r: real)
    requires
        n >= 1,
        float(a),
        float(0real),
        forall|x: real| float(x) ==> #[trigger] float(-x),
        forall|x: real| #[trigger] float(x) && power(a, n) >= x ==> r >= x,
        forall|x: real| #[trigger] float(x) && power(a, n) <= x ==> r <= x,
    ensures
        n % 2 == 0 ==> r >= 0real,
        n % 2 == 1 ==> (a >= 0real ==> r >= 0real) && (a <= 0real ==> r <= 0real),
        size(a) <= 1real ==> size(r) <= size(a),
        size(a) >= 1real ==> size(r) >= size(a),
{
    lemma_exact_power(a, n);
    assert(float(-a));
}

} // verus!
