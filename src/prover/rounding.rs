// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! What a proof is told of a number that an engine rounds.
//!
//! Z3 does not compute it: it takes it for an unknown function of the
//! operands, the same for the same ones, with a few facts. Each is proved of
//! every rounding that keeps the order of numbers and the floats as they are,
//! in `synalog_verified::rounding`, which a fact here names.

use z3::ast::{Bool, Int, Real};

/// Every whole number up to it is a float.
const WHOLE_IN_FLOATS: i64 = super::encode::EXACT_IN_DOUBLE;

/// How far a result is from the exact one at most, as a part of it: a few
/// roundings, each of 2^-53.
fn relative() -> Real {
    Real::from_rational(1, 100_000_000_000_000)
}

/// And in itself, next to zero: the least float is 5e-324.
fn absolute() -> Real {
    Real::from_rational_str("1", &format!("1{}", "0".repeat(300))).unwrap()
}

pub fn real(n: i64) -> Real {
    Real::from_int(&Int::from_i64(n))
}

/// A value, which may be a literal.
pub struct Operand {
    /// As the engine has it, and as it is once in a float.
    pub exact: Real,
    pub float: Real,
    pub literal: bool,
}

fn size(x: &Real) -> Real {
    x.ge(real(0)).ite(x, &-x)
}

fn least(a: &Real, b: &Real) -> Real {
    a.le(b).ite(a, b)
}

fn greatest(a: &Real, b: &Real) -> Real {
    a.ge(b).ite(a, b)
}

fn near(rounded: &Real, exact: &Real, of: &Real) -> Bool {
    let most = &(of * relative()) + &absolute();
    Bool::and(&[(rounded - exact).le(&most), (exact - rounded).le(&most)])
}

/// `rounded` where the facts hold of it, which they do of what an engine
/// gives: else a number of which they hold.
fn with_facts(rounded: &Real, facts: &[Bool], otherwise: &Real) -> Real {
    Bool::and(facts).ite(rounded, otherwise)
}

/// A number in a float (`lemma_in_float`).
pub fn in_float(x: &Real, whole: bool, float: &Real) -> Real {
    let (zero, one, minus_one) = (real(0), real(1), real(-1));
    let float = with_facts(
        float,
        &[
            x.ge(&zero).implies(float.ge(&zero)),
            x.le(&zero).implies(float.le(&zero)),
            x.ge(&one).implies(float.ge(&one)),
            x.le(&one).implies(float.le(&one)),
            x.ge(&minus_one).implies(float.ge(&minus_one)),
            x.le(&minus_one).implies(float.le(&minus_one)),
            near(float, x, &size(x)),
        ],
        x,
    );
    if !whole {
        return float;
    }
    Bool::and(&[x.ge(real(-WHOLE_IN_FLOATS)), x.le(real(WHOLE_IN_FLOATS))]).ite(x, &float)
}

/// `x + y` (`lemma_sum`). `ordered`: the floats are in the order of the
/// numbers they are of.
pub fn sum(x: &Operand, y: &Operand, ordered: bool, rounded: &Real) -> Real {
    let zero = real(0);
    let (a, b) = (&x.float, &y.float);
    let exact = a + b;
    let whole = if ordered { &x.exact + &y.exact } else { exact.clone() };
    with_facts(
        rounded,
        &[
            b.ge(&zero).implies(rounded.ge(a)),
            b.le(&zero).implies(rounded.le(a)),
            a.ge(&zero).implies(rounded.ge(b)),
            a.le(&zero).implies(rounded.le(b)),
            whole.ge(&zero).implies(rounded.ge(&zero)),
            whole.le(&zero).implies(rounded.le(&zero)),
            near(rounded, &exact, &(&size(a) + &size(b))),
        ],
        &exact,
    )
}

/// Of the sign a product or a quotient has (`lemma_sign`).
fn signed(x: &Real, y: &Real, size: &Real) -> Real {
    let zero = real(0);
    x.ge(&zero).iff(y.ge(&zero)).ite(size, &-size)
}

fn has_sign(x: &Real, y: &Real, rounded: &Real) -> Bool {
    let zero = real(0);
    let (x_up, x_down, y_up, y_down) = (x.ge(&zero), x.le(&zero), y.ge(&zero), y.le(&zero));
    let same = Bool::or(&[Bool::and(&[x_up.clone(), y_up.clone()]), Bool::and(&[x_down.clone(), y_down.clone()])]);
    let opposite = Bool::or(&[Bool::and(&[x_up, y_down]), Bool::and(&[x_down, y_up])]);
    Bool::and(&[same.implies(rounded.ge(&zero)), opposite.implies(rounded.le(&zero))])
}

/// `x * y` (`lemma_product`).
pub fn product(x: &Operand, y: &Operand, rounded: &Real) -> Real {
    let one = real(1);
    let (a, b, r) = (size(&x.float), size(&y.float), size(rounded));
    let mut facts = vec![
        has_sign(&x.float, &y.float, rounded),
        b.le(&one).implies(r.le(&a)),
        b.ge(&one).implies(r.ge(&a)),
        a.le(&one).implies(r.le(&b)),
        a.ge(&one).implies(r.ge(&b)),
    ];
    if x.literal || y.literal {
        // By a constant: Z3 computes it.
        let exact = &x.float * &y.float;
        facts.push(near(rounded, &exact, &size(&exact)));
        return with_facts(rounded, &facts, &exact);
    }
    // A number the facts hold of, without a product of unknowns.
    let of_size = Bool::and(&[a.ge(&one), b.ge(&one)]).ite(&greatest(&a, &b), &least(&a, &b));
    with_facts(rounded, &facts, &signed(&x.float, &y.float, &of_size))
}

/// `x / y`, of a `y` that is not zero (`lemma_quotient`).
pub fn quotient(x: &Operand, y: &Operand, ordered: bool, rounded: &Real) -> Real {
    let one = real(1);
    let (a, b, r) = (size(&x.float), size(&y.float), size(rounded));
    let (c, d) = if ordered { (size(&x.exact), size(&y.exact)) } else { (a.clone(), b.clone()) };
    let mut facts = vec![
        has_sign(&x.float, &y.float, rounded),
        b.ge(&one).implies(r.le(&a)),
        b.le(&one).implies(r.ge(&a)),
        c.le(&d).implies(r.le(&one)),
        c.ge(&d).implies(r.ge(&one)),
    ];
    if y.literal {
        let exact = &x.float / &y.float;
        facts.push(near(rounded, &exact, &size(&exact)));
        return with_facts(rounded, &facts, &exact);
    }
    let of_size = c.eq(&d).ite(&one, &c.gt(&d).ite(&greatest(&a, &one), &least(&a, &one)));
    with_facts(rounded, &facts, &signed(&x.float, &y.float, &of_size))
}

/// `x % y` of decimals, of a `y` that is not zero (`lemma_remainder_of_reals`).
/// `rounded`: it is once in a float, which may be that of `y`.
pub fn remainder(x: &Real, y: &Real, rounded: bool, result: &Real) -> Real {
    let (zero, a, b, r) = (real(0), size(x), size(y), size(result));
    let below = if rounded { r.le(&b) } else { r.lt(&b) };
    let facts = [
        x.ge(&zero).implies(result.ge(&zero)),
        x.le(&zero).implies(result.le(&zero)),
        below,
        r.le(&a),
        a.lt(&b).implies(result.eq(x)),
    ];
    with_facts(result, &facts, &a.lt(&b).ite(x, &zero))
}

/// `x ^ by`, of a float and a whole number that is not zero (`lemma_power`).
pub fn power(x: &Real, by: u32, rounded: &Real) -> Real {
    let (zero, one, a, r) = (real(0), real(1), size(x), size(rounded));
    let even = by % 2 == 0;
    let sign = if even {
        rounded.ge(&zero)
    } else {
        Bool::and(&[x.ge(&zero).implies(rounded.ge(&zero)), x.le(&zero).implies(rounded.le(&zero))])
    };
    let facts = [sign, a.le(&one).implies(r.le(&a)), a.ge(&one).implies(r.ge(&a))];
    with_facts(rounded, &facts, if even { &a } else { x })
}

/// The bound of a sum of floats next to one of its values (`lemma_total`).
pub fn slack(value: &Real) -> Real {
    &size(value) * &relative()
}
