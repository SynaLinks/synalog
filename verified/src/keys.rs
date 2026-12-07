// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! A `distinct` rule that keeps a key has no duplicates to remove.
//!
//! A key (`@Key`) is columns no two rows of a predicate share the values of,
//! a NULL equal to a NULL (here: `==` on the key's values). The compiler
//! drops a `distinct` rule's `GROUP BY` when the rule reads one keyed
//! predicate, filtering its rows or computing from each (each row read once:
//! no join, no unnested list), and its head keeps every column of a key
//! unchanged (`synalog::compiler::keys::kept_keys`). Proved here:
//!
//!   * [`lemma_rule_keeps_the_key`]: the rule's rows have that key too, which
//!     is why a predicate built on such a rule inherits it;
//!   * [`lemma_keyed_rows_are_distinct`]: rows with a key are all different,
//!     so removing duplicates leaves them as they are.

use vstd::prelude::*;

verus! {

/// No two rows share the values of the key.
pub open spec fn keyed<R, K>(rows: Seq<R>, key: spec_fn(R) -> K) -> bool {
    forall|i: int, j: int|
        0 <= i < rows.len() && 0 <= j < rows.len() && i != j ==> #[trigger] key(rows[i]) != #[trigger] key(rows[j])
}

/// The rows a rule reads, by position in its body predicate's rows: each in
/// range, and none read twice (a filter keeps some, a join could repeat one).
pub open spec fn read_once(n: int, read: Seq<int>) -> bool {
    &&& forall|k: int| 0 <= k < read.len() ==> 0 <= #[trigger] read[k] < n
    &&& forall|a: int, b: int| 0 <= a < read.len() && 0 <= b < read.len() && a != b ==> #[trigger] read[a] != #[trigger] read[b]
}

/// The rule's rows: its head computed from each row it reads.
pub open spec fn rule_rows<R, S>(rows: Seq<R>, read: Seq<int>, head: spec_fn(R) -> S) -> Seq<S> {
    Seq::new(read.len(), |k: int| head(rows[read[k]]))
}

pub proof fn lemma_rule_keeps_the_key<R, S, K>(
    rows: Seq<R>,
    key: spec_fn(R) -> K,
    read: Seq<int>,
    head: spec_fn(R) -> S,
    head_key: spec_fn(S) -> K,
)
    requires
        keyed(rows, key),
        read_once(rows.len() as int, read),
        // the head keeps the key's columns unchanged
        forall|r: R| #[trigger] head_key(head(r)) == key(r),
    ensures
        keyed(rule_rows(rows, read, head), head_key),
{
    let out = rule_rows(rows, read, head);
    assert forall|a: int, b: int| 0 <= a < out.len() && 0 <= b < out.len() && a != b implies
        #[trigger] head_key(out[a]) != #[trigger] head_key(out[b]) by {
        assert(head_key(out[a]) == key(rows[read[a]]));
        assert(head_key(out[b]) == key(rows[read[b]]));
        assert(read[a] != read[b]);
    }
}

pub proof fn lemma_keyed_rows_are_distinct<S, K>(rows: Seq<S>, key: spec_fn(S) -> K)
    requires
        keyed(rows, key),
    ensures
        rows.no_duplicates(),
{
    assert forall|i: int, j: int| 0 <= i < rows.len() && 0 <= j < rows.len() && i != j implies rows[i] != rows[j] by {
        assert(key(rows[i]) != key(rows[j]));
    }
}

} // verus!
