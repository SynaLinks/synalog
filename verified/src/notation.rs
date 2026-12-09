// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Lean's notation in an assertion, written back into `∀ ∃ ¬ ∧ ∨ → =`, and
//! proved to mean what Lean means by it.
//!
//! The assertion parser rewrites what Lean writes on top of first-order logic
//! before the translator sees it. Each rewrite is stated here over a domain
//! of values and proved equivalent to the notation's meaning:
//!
//!   * [`lemma_exists_unique_is_exactly_one`]: `∃! x, p x`, written
//!     `∃ x, p x ∧ ∀ x', p x' → x' = x`, holds exactly when one value
//!     satisfies `p`;
//!   * [`lemma_any_equal_is_membership`]: `x ∈ {a, b, c}`, written
//!     `(x = a ∨ x = b) ∨ x = c`, holds exactly when `x` is one of the
//!     values, and `x ∈ {}` never does;
//!   * [`lemma_none_is_all_not`]: `∄ x, p x`, written `¬ ∃ x, p x`, is
//!     `∀ x, ¬ p x`;
//!   * [`lemma_binder_predicates`]: `∀ x > b, p x` is `∀ x, x > b → p x` and
//!     `∃ x > b, p x` is `∃ x, x > b ∧ p x`, whatever the binder's relation;
//!   * [`lemma_proposition_if`]: the proposition `if c then p else q` is
//!     `(c → p) ∧ (¬c → q)`, negated as such;
//!   * [`fresh_primes`]: the variable `x'` the rewrite of `∃!` binds is fresh:
//!     no name of the statement is `x` primed that many times, so it captures
//!     nothing.

use vstd::prelude::*;

verus! {

/// `∃! x ∈ dom, p x` as the parser writes it: some `x` satisfies `p`, and
/// every `x'` that does is `x`.
pub open spec fn exists_unique<A>(dom: Set<A>, p: spec_fn(A) -> bool) -> bool {
    exists|x: A| #[trigger] dom.contains(x) && p(x) && forall|y: A| #[trigger] dom.contains(y) && p(y) ==> y == x
}

/// A finite set of one element is that element alone.
proof fn lemma_len_one_is_singleton<A>(s: Set<A>, x: A)
    requires
        s.len() == 1,
        s.contains(x),
    ensures
        s =~= set![x],
{
    let rest = s.remove(x);
    assert(rest.len() == 0);
    rest.lemma_len0_is_empty();
    assert forall|y: A| s.contains(y) implies y == x by {
        if y != x {
            assert(rest.contains(y));
        }
    }
}

/// The rewrite of `∃!` holds exactly when one value of the domain satisfies
/// `p`: Lean's "there exists exactly one".
pub proof fn lemma_exists_unique_is_exactly_one<A>(dom: Set<A>, p: spec_fn(A) -> bool)
    ensures
        exists_unique(dom, p) <==> dom.filter(p).len() == 1,
{
    let s = dom.filter(p);
    dom.lemma_len_filter(p);
    if exists_unique(dom, p) {
        let x = choose|x: A|
            #[trigger] dom.contains(x) && p(x) && forall|y: A| #[trigger] dom.contains(y) && p(y) ==> y == x;
        assert(s =~= set![x]);
        assert(set![x].len() == 1) by {
            let e = Set::<A>::empty();
            assert(set![x] =~= e.insert(x));
        }
    }
    if s.len() == 1 {
        assert(s.len() != 0);
        let x = s.choose();
        if !s.contains(x) {
            s.lemma_len0_is_empty();
        }
        lemma_len_one_is_singleton(s, x);
        assert(dom.contains(x) && p(x));
        assert forall|y: A| #[trigger] dom.contains(y) && p(y) implies y == x by {
            assert(s.contains(y));
        }
    }
}

/// `x = items[0] ∨ … ∨ x = items[n - 1]`, associated to the left as the
/// parser folds it; `false` for no item.
pub open spec fn any_equal<A>(x: A, items: Seq<A>) -> bool
    decreases items.len(),
{
    if items.len() == 0 {
        false
    } else {
        any_equal(x, items.drop_last()) || x == items.last()
    }
}

/// The rewrite of `x ∈ {a, b, …}` holds exactly when `x` is one of the
/// values: the empty set holds nothing.
pub proof fn lemma_any_equal_is_membership<A>(x: A, items: Seq<A>)
    ensures
        any_equal(x, items) <==> items.contains(x),
    decreases items.len(),
{
    if items.len() > 0 {
        let init = items.drop_last();
        lemma_any_equal_is_membership(x, init);
        assert(items =~= init.push(items.last()));
        if init.contains(x) {
            let k = choose|k: int| 0 <= k < init.len() && init[k] == x;
            assert(items[k] == x);
        }
        if items.contains(x) && x != items.last() {
            let k = choose|k: int| 0 <= k < items.len() && items[k] == x;
            assert(k < items.len() - 1);
            assert(init[k] == x);
        }
    }
}

/// `∄ x, p x` is `¬ ∃ x, p x`, which is `∀ x, ¬ p x`: what the translator
/// checks it as.
pub proof fn lemma_none_is_all_not<A>(dom: Set<A>, p: spec_fn(A) -> bool)
    ensures
        !(exists|x: A| #[trigger] dom.contains(x) && p(x)) <==> forall|x: A| #[trigger] dom.contains(x) ==> !p(x),
{
}

/// A binder predicate `x r b` (`x > 0`, `x ∈ s`) is a premise of `∀` and a
/// conjunct of `∃`.
pub proof fn lemma_binder_predicates<A>(dom: Set<A>, r: spec_fn(A) -> bool, p: spec_fn(A) -> bool)
    ensures
        (forall|x: A| #[trigger] dom.contains(x) && r(x) ==> p(x)) <==> (forall|x: A|
            #[trigger] dom.contains(x) ==> (r(x) ==> p(x))),
        (exists|x: A| #[trigger] dom.contains(x) && r(x) && p(x)) <==> (exists|x: A|
            #[trigger] dom.contains(x) && (r(x) && p(x))),
{
}

/// The proposition `if c then p else q` is `(c → p) ∧ (¬c → q)`, and its
/// negation is `(c ∧ ¬p) ∨ (¬c ∧ ¬q)`: how a counterexample falsifies it.
pub proof fn lemma_proposition_if(c: bool, p: bool, q: bool)
    ensures
        (if c { p } else { q }) <==> ((c ==> p) && (!c ==> q)),
        !(if c { p } else { q }) <==> ((c && !p) || (!c && !q)),
{
}

/// A number of primes that no name of a statement has after `x`: `taken`
/// holds, for each name that is `x` followed by primes only, its number of
/// primes. `x` primed `k` times names nothing of the statement, so the
/// variable the rewrite of `∃!` binds shadows none and is captured by none.
pub fn fresh_primes(taken: &Vec<u64>) -> (k: u64)
    requires
        forall|i: int| 0 <= i < taken@.len() ==> #[trigger] taken@[i] < u64::MAX,
    ensures
        k >= 1,
        !taken@.contains(k),
{
    let mut most: u64 = 0;
    let mut i: usize = 0;
    while i < taken.len()
        invariant
            i <= taken.len(),
            most < u64::MAX,
            forall|i: int| 0 <= i < taken@.len() ==> #[trigger] taken@[i] < u64::MAX,
            forall|j: int| 0 <= j < i ==> #[trigger] taken@[j] <= most,
        decreases taken.len() - i,
    {
        if taken[i] > most {
            most = taken[i];
        }
        i += 1;
    }
    let k = most + 1;
    assert(!taken@.contains(k)) by {
        if taken@.contains(k) {
            let j = choose|j: int| 0 <= j < taken@.len() && taken@[j] == k;
            assert(taken@[j] <= most);
        }
    }
    k
}

} // verus!
