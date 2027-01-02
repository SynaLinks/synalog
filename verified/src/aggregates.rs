// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! What a proof of an assertion is told of an aggregate.
//!
//! Z3 does not compute a `Sum=` or a `Max=`: it takes the result for an unknown
//! value of the group, with a few facts about it, stated of one row of the
//! group (`synalog::prover::encode`, `aggregate_facts`). A fact that some group
//! breaks would prove what is false. Proved here, for every group, whatever
//! its rows, repeated or null:
//!
//!   * [`lemma_count`]: a `Count=`, of the distinct values, is at least 1 where
//!     the row's value is not null, and never negative;
//!   * [`lemma_extreme`]: a `Max=` or a `Min=` is null only when every value
//!     is, bounds the row's value, and is the value of some row;
//!   * [`lemma_sum`]: a sum is null only when every value is, and else, for the
//!     value of some row, at least it when no value is negative, and at most
//!     it when none is positive.
//!
//! A group is the sequence of the values it aggregates, `None` for a null.

use vstd::prelude::*;

verus! {

/// Some value of the group, not null, is one `f` holds of.
pub open spec fn some_value(group: Seq<Option<int>>, f: spec_fn(int) -> bool) -> bool {
    exists|i: int| 0 <= i < group.len() && (#[trigger] group[i]).is_some() && f(group[i].unwrap())
}

pub open spec fn all_null(group: Seq<Option<int>>) -> bool {
    forall|i: int| 0 <= i < group.len() ==> (#[trigger] group[i]).is_none()
}

// ---------------------------------------------------------------------------
// Count
// ---------------------------------------------------------------------------

/// The distinct values, nulls left out.
pub open spec fn values(group: Seq<Option<int>>) -> Set<int>
    decreases group.len(),
{
    if group.len() == 0 {
        Set::empty()
    } else {
        match group.last() {
            Some(v) => values(group.drop_last()).insert(v),
            None => values(group.drop_last()),
        }
    }
}

/// `Count=`.
pub open spec fn count(group: Seq<Option<int>>) -> int {
    values(group).len() as int
}

proof fn lemma_values(group: Seq<Option<int>>, i: int)
    requires 0 <= i < group.len(),
    ensures group[i].is_some() ==> values(group).contains(group[i].unwrap()),
    decreases group.len(),
{
    let rest = group.drop_last();
    if rest.len() > 0 {
        lemma_values(rest, if i < rest.len() { i } else { 0 });
    }
    if i < rest.len() {
        assert(rest[i] == group[i]);
    }
}

pub proof fn lemma_count(group: Seq<Option<int>>, row: int)
    requires 0 <= row < group.len(),
    ensures count(group) >= if group[row].is_none() { 0int } else { 1int },
{
    lemma_values(group, row);
    if let Some(v) = group[row] {
        if values(group).len() == 0 {
            assert(values(group) =~= Set::empty());
        }
    }
}

// ---------------------------------------------------------------------------
// Max and Min
// ---------------------------------------------------------------------------

/// `a` stays the result over `b`: the greatest, or the least.
pub open spec fn over(greatest: bool, a: int, b: int) -> bool {
    if greatest { a >= b } else { a <= b }
}

/// `Max=` (`greatest`) or `Min=`.
pub open spec fn extreme(group: Seq<Option<int>>, greatest: bool) -> Option<int>
    decreases group.len(),
{
    if group.len() == 0 {
        None
    } else {
        match (extreme(group.drop_last(), greatest), group.last()) {
            (Some(a), Some(b)) => Some(if over(greatest, a, b) { a } else { b }),
            (Some(a), None) => Some(a),
            (None, b) => b,
        }
    }
}

pub proof fn lemma_extreme(group: Seq<Option<int>>, greatest: bool, row: int)
    requires 0 <= row < group.len(),
    ensures ({
        let result = extreme(group, greatest);
        &&& result.is_none() ==> group[row].is_none()
        &&& group[row].is_none() || over(greatest, result.unwrap(), group[row].unwrap())
        &&& result.is_none() || some_value(group, |v: int| v == result.unwrap())
    }),
    decreases group.len(),
{
    let rest = group.drop_last();
    let last = group.len() - 1;
    let result = extreme(group, greatest);
    if rest.len() > 0 {
        lemma_extreme(rest, greatest, if row < rest.len() { row } else { 0 });
        let before = extreme(rest, greatest);
        if before.is_some() && result == before {
            let i = choose|i: int| 0 <= i < rest.len() && (#[trigger] rest[i]).is_some() && rest[i].unwrap() == before.unwrap();
            assert(group[i] == rest[i]);
        }
    }
    if row < rest.len() {
        assert(rest[row] == group[row]);
    }
    if result == group.last() {
        assert(group[last] == result);
    }
}

// ---------------------------------------------------------------------------
// Sum
// ---------------------------------------------------------------------------

/// The sum of the values, nulls left out.
pub open spec fn total(group: Seq<Option<int>>) -> int
    decreases group.len(),
{
    if group.len() == 0 {
        0
    } else {
        total(group.drop_last()) + match group.last() {
            Some(v) => v,
            None => 0,
        }
    }
}

/// `Sum=`: null of no value.
pub open spec fn sum(group: Seq<Option<int>>) -> Option<int> {
    if all_null(group) { None } else { Some(total(group)) }
}

/// What bounds the sum by the value `v`.
pub open spec fn bounded(group: Seq<Option<int>>, v: int) -> bool {
    &&& some_value(group, |x: int| x < 0) || total(group) >= v
    &&& some_value(group, |x: int| x > 0) || total(group) <= v
}

/// Without a negative value the sum is at least each of them, and without a
/// positive one at most each.
proof fn lemma_total(group: Seq<Option<int>>)
    ensures
        !some_value(group, |x: int| x < 0) ==> total(group) >= 0
            && forall|i: int| 0 <= i < group.len() && (#[trigger] group[i]).is_some() ==> total(group) >= group[i].unwrap(),
        !some_value(group, |x: int| x > 0) ==> total(group) <= 0
            && forall|i: int| 0 <= i < group.len() && (#[trigger] group[i]).is_some() ==> total(group) <= group[i].unwrap(),
    decreases group.len(),
{
    if group.len() > 0 {
        let rest = group.drop_last();
        let last = group.len() - 1;
        lemma_total(rest);
        assert forall|f: spec_fn(int) -> bool| some_value(rest, f) implies #[trigger] some_value(group, f) by {
            let i = choose|i: int| 0 <= i < rest.len() && (#[trigger] rest[i]).is_some() && f(rest[i].unwrap());
            assert(group[i] == rest[i]);
        }
        assert(some_value(rest, |x: int| x < 0) ==> some_value(group, |x: int| x < 0));
        assert(some_value(rest, |x: int| x > 0) ==> some_value(group, |x: int| x > 0));
        assert forall|i: int| 0 <= i < last implies #[trigger] group[i] == rest[i] by {}
        assert(group[last] == group.last());
    }
}

pub proof fn lemma_sum(group: Seq<Option<int>>, row: int)
    requires 0 <= row < group.len(),
    ensures
        sum(group).is_none() ==> group[row].is_none(),
        sum(group).is_none() || some_value(group, |v: int| bounded(group, v)),
{
    if !all_null(group) {
        lemma_total(group);
        let i = choose|i: int| 0 <= i < group.len() && !(#[trigger] group[i]).is_none();
        assert(bounded(group, group[i].unwrap()));
        assert(group[i].is_some());
    }
}

} // verus!
