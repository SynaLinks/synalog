// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! The holes of a SQL template (`{0}`, `{left}`) filled with the SQL of its
//! arguments.
//!
//! An argument may hold a program's text, quoted: `'{1}'` is a string, not a
//! hole. Filling the holes one after the other would read it as one, and put
//! the next argument inside the string, whose quotes it would close. So the
//! template is read once, from left to right, and what fills a hole is never
//! read again: Verus proves [`fill`] gives [`filled`], in which every hole of
//! the template, and nothing else, is replaced, each argument copied as it is.

use vstd::prelude::*;

verus! {

/// `hole` starts at `t[at]`.
pub open spec fn starts(t: Seq<char>, at: int, hole: Seq<char>) -> bool {
    &&& at + hole.len() <= t.len()
    &&& t.subrange(at, at + hole.len()) == hole
}

/// The first of `holes`, from the `k`-th, that starts at `t[at]`.
pub open spec fn hole_at(t: Seq<char>, at: int, holes: Seq<Vec<char>>, k: int) -> Option<int>
    decreases holes.len() - k,
{
    if k >= holes.len() {
        None
    } else if starts(t, at, holes[k]@) {
        Some(k)
    } else {
        hole_at(t, at, holes, k + 1)
    }
}

/// `t` from `at` on, each hole replaced by its value. Only `t` is read: no
/// character of a value decides anything.
pub open spec fn filled(t: Seq<char>, at: int, holes: Seq<Vec<char>>, values: Seq<Vec<char>>) -> Seq<char>
    decreases t.len() - at,
{
    if at < 0 || at >= t.len() {
        Seq::empty()
    } else {
        match hole_at(t, at, holes, 0) {
            Some(k) => if 0 <= k < holes.len() && 0 < holes[k]@.len() <= t.len() - at {
                values[k]@ + filled(t, at + holes[k]@.len(), holes, values)
            } else {
                Seq::empty()
            },
            None => seq![t[at]] + filled(t, at + 1, holes, values),
        }
    }
}

proof fn lemma_hole_at(t: Seq<char>, at: int, holes: Seq<Vec<char>>, k: int)
    requires 0 <= k,
    ensures
        match hole_at(t, at, holes, k) {
            Some(i) => k <= i < holes.len() && starts(t, at, holes[i]@),
            None => true,
        },
    decreases holes.len() - k,
{
    if k < holes.len() && !starts(t, at, holes[k]@) {
        lemma_hole_at(t, at, holes, k + 1);
    }
}

fn starts_with(t: &Vec<char>, at: usize, hole: &Vec<char>) -> (ok: bool)
    requires at <= t.len(),
    ensures ok == starts(t@, at as int, hole@),
{
    if hole.len() > t.len() - at {
        return false;
    }
    let mut i: usize = 0;
    while i < hole.len()
        invariant
            i <= hole.len(),
            at + hole.len() <= t.len(),
            forall|j: int| 0 <= j < i ==> t@[at + j] == #[trigger] hole@[j],
        decreases hole.len() - i,
    {
        if t[at + i] != hole[i] {
            assert(t@.subrange(at as int, at + hole.len())[i as int] != hole@[i as int]);
            return false;
        }
        i += 1;
    }
    assert(t@.subrange(at as int, at + hole.len()) =~= hole@);
    true
}

fn find_hole(t: &Vec<char>, at: usize, holes: &Vec<Vec<char>>) -> (found: Option<usize>)
    requires at <= t.len(),
    ensures
        match found {
            Some(k) => hole_at(t@, at as int, holes@, 0) == Some(k as int),
            None => hole_at(t@, at as int, holes@, 0) == None::<int>,
        },
{
    let mut k: usize = 0;
    while k < holes.len()
        invariant
            k <= holes.len(),
            at <= t.len(),
            hole_at(t@, at as int, holes@, 0) == hole_at(t@, at as int, holes@, k as int),
        decreases holes.len() - k,
    {
        if starts_with(t, at, &holes[k]) {
            return Some(k);
        }
        k += 1;
    }
    None
}

/// `t` with each of `holes` replaced by the value of the same index.
pub fn fill(t: &Vec<char>, holes: &Vec<Vec<char>>, values: &Vec<Vec<char>>) -> (out: Vec<char>)
    requires
        holes.len() == values.len(),
        forall|k: int| 0 <= k < holes.len() ==> #[trigger] holes@[k]@.len() > 0,
    ensures out@ == filled(t@, 0, holes@, values@),
{
    let mut out: Vec<char> = Vec::new();
    let mut at: usize = 0;
    assert(out@ + filled(t@, 0, holes@, values@) =~= filled(t@, 0, holes@, values@));
    while at < t.len()
        invariant
            at <= t.len(),
            holes.len() == values.len(),
            forall|k: int| 0 <= k < holes.len() ==> #[trigger] holes@[k]@.len() > 0,
            out@ + filled(t@, at as int, holes@, values@) == filled(t@, 0, holes@, values@),
        decreases t.len() - at,
    {
        let ghost before = out@;
        match find_hole(t, at, holes) {
            Some(k) => {
                proof { lemma_hole_at(t@, at as int, holes@, 0); }
                let value = &values[k];
                let mut i: usize = 0;
                while i < value.len()
                    invariant
                        i <= value.len(),
                        out@ == before + value@.take(i as int),
                    decreases value.len() - i,
                {
                    out.push(value[i]);
                    assert(out@ =~= before + value@.take(i as int + 1));
                    i += 1;
                }
                assert(value@.take(value.len() as int) =~= value@);
                let ghost rest = filled(t@, at + holes@[k as int]@.len(), holes@, values@);
                assert((before + value@) + rest =~= before + (value@ + rest));
                at += holes[k].len();
            },
            None => {
                let ghost rest = filled(t@, at as int + 1, holes@, values@);
                assert(before.push(t@[at as int]) + rest =~= before + (seq![t@[at as int]] + rest));
                out.push(t[at]);
                at += 1;
            },
        }
    }
    assert(out@ + Seq::<char>::empty() =~= out@);
    out
}

} // verus!
