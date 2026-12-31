// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! SQL indented, the text in its quotes left as it is.
//!
//! A string of a program may hold line breaks. Indenting every line of the
//! SQL would add spaces to that string: another value. [`indent`] indents the
//! lines that start outside quotes only, and Verus proves the result differs
//! from the SQL by spaces outside quotes, nothing else ([`kept`]).
//!
//! Quotes are read as every engine reads what [`crate::quote`] writes: a
//! literal ends at its own quote, and one inside it is doubled, which closes
//! it and opens it again at once, or written without a quote (`\u0022`).

use vstd::prelude::*;

verus! {

pub open spec fn is_quote(c: char) -> bool {
    c == '\'' || c == '"' || c == '`'
}

/// The quote open after `c`, when `open` was before it.
pub open spec fn after(open: Option<char>, c: char) -> Option<char> {
    match open {
        Some(q) => if c == q { None } else { open },
        None => if is_quote(c) { Some(c) } else { None },
    }
}

/// `s` without its spaces outside quotes.
pub open spec fn kept(s: Seq<char>, open: Option<char>) -> Seq<char>
    decreases s.len(),
{
    if s.len() == 0 {
        Seq::empty()
    } else {
        let rest = kept(s.drop_first(), after(open, s[0]));
        if open is None && s[0] == ' ' { rest } else { seq![s[0]] + rest }
    }
}

/// The quote open after `s`.
pub open spec fn open_after(s: Seq<char>, open: Option<char>) -> Option<char>
    decreases s.len(),
{
    if s.len() == 0 { open } else { open_after(s.drop_first(), after(open, s[0])) }
}

proof fn lemma_concat(a: Seq<char>, b: Seq<char>, open: Option<char>)
    ensures
        kept(a + b, open) == kept(a, open) + kept(b, open_after(a, open)),
        open_after(a + b, open) == open_after(b, open_after(a, open)),
    decreases a.len(),
{
    if a.len() == 0 {
        assert(a + b =~= b);
        assert(kept(a, open) + kept(b, open) =~= kept(b, open));
    } else {
        assert((a + b).drop_first() =~= a.drop_first() + b);
        lemma_concat(a.drop_first(), b, after(open, a[0]));
        assert(kept(a + b, open) =~= kept(a, open) + kept(b, open_after(a, open)));
    }
}

/// One character more.
proof fn lemma_push(s: Seq<char>, c: char)
    ensures
        open_after(s.push(c), None) == after(open_after(s, None), c),
        kept(s.push(c), None) == kept(s, None)
            + (if open_after(s, None) is None && c == ' ' { Seq::empty() } else { seq![c] }),
{
    assert(s.push(c) =~= s + seq![c]);
    lemma_concat(s, seq![c], None);
    let one = seq![c];
    let open = open_after(s, None);
    assert(one.drop_first() =~= Seq::<char>::empty());
    assert(kept(one.drop_first(), after(open, c)) =~= Seq::<char>::empty());
    assert(open_after(one.drop_first(), after(open, c)) == after(open, c));
    assert(seq![c] + Seq::<char>::empty() =~= seq![c]);
}

/// `s` with two spaces before each line that starts outside quotes, an empty
/// one too.
pub fn indent(s: &Vec<char>) -> (out: Vec<char>)
    ensures kept(out@, None) == kept(s@, None),
{
    let mut out: Vec<char> = Vec::new();
    let mut open: Option<char> = None;
    let mut starts = true;
    let mut i: usize = 0;
    assert(s@.take(0) =~= Seq::<char>::empty());
    while i < s.len()
        invariant
            i <= s.len(),
            open == open_after(s@.take(i as int), None),
            open == open_after(out@, None),
            kept(out@, None) == kept(s@.take(i as int), None),
            starts ==> open is None,
        decreases s.len() - i,
    {
        let c = s[i];
        if starts {
            proof {
                lemma_push(out@, ' ');
                lemma_push(out@.push(' '), ' ');
                assert(kept(out@, None) + Seq::<char>::empty() =~= kept(out@, None));
            }
            out.push(' ');
            out.push(' ');
        }
        proof {
            lemma_push(out@, c);
            lemma_push(s@.take(i as int), c);
            assert(s@.take(i as int + 1) =~= s@.take(i as int).push(c));
        }
        out.push(c);
        open = match open {
            Some(q) => if c == q { None } else { open },
            None => if c == '\'' || c == '"' || c == '`' { Some(c) } else { None },
        };
        starts = c == '\n' && open.is_none();
        i += 1;
    }
    assert(s@.take(s.len() as int) =~= s@);
    if starts {
        proof {
            lemma_push(out@, ' ');
            lemma_push(out@.push(' '), ' ');
            assert(kept(out@, None) + Seq::<char>::empty() =~= kept(out@, None));
        }
        out.push(' ');
        out.push(' ');
    }
    out
}

} // verus!
