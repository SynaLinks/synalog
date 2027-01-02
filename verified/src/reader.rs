// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Quoted text read back from SQL, by the check that a plan writes in
//! `synalog_home` only.
//!
//! That check skips the strings and reads the names of a statement. It must
//! end each where the engine does: a string it thinks longer would hide the
//! statement after it. [`read`] is proved to read what [`crate::quote`]
//! writes as the engine's own lexers there do, whatever SQL follows: the same
//! text and end for a quote doubled inside ([`lemma_as_doubled`]) and for
//! PostgreSQL's `E'...'` ([`lemma_as_escape_string`]), the same end for
//! backslash escapes ([`lemma_as_backslashed`]).

use vstd::prelude::*;
#[cfg(verus_keep_ghost)]
use crate::quote::{lex_backslashed, lex_doubled, lex_escape_string};

verus! {

/// What is read from `t[at]`, after the opening `quote`: the text, and the
/// place after the closing quote. None when it does not close.
pub open spec fn text_from(t: Seq<char>, at: int, quote: char, backslash: bool) -> Option<(Seq<char>, int)>
    decreases t.len() - at,
{
    if at < 0 || at >= t.len() {
        None
    } else if backslash && t[at] == '\\' {
        if at + 1 >= t.len() { None } else { then(t[at + 1], text_from(t, at + 2, quote, backslash)) }
    } else if t[at] == quote {
        if at + 1 < t.len() && t[at + 1] == quote {
            then(quote, text_from(t, at + 2, quote, backslash))
        } else {
            Some((Seq::empty(), at + 1))
        }
    } else {
        then(t[at], text_from(t, at + 1, quote, backslash))
    }
}

pub open spec fn then(c: char, rest: Option<(Seq<char>, int)>) -> Option<(Seq<char>, int)> {
    match rest {
        Some((text, end)) => Some((seq![c] + text, end)),
        None => None,
    }
}

/// `text` read before `rest`.
spec fn before(text: Seq<char>, rest: Option<(Seq<char>, int)>) -> Option<(Seq<char>, int)> {
    match rest {
        Some((more, end)) => Some((text + more, end)),
        None => None,
    }
}

proof fn lemma_before(text: Seq<char>, c: char, rest: Option<(Seq<char>, int)>)
    ensures before(text, then(c, rest)) == before(text.push(c), rest),
{
    if let Some((more, end)) = rest {
        assert(text + (seq![c] + more) =~= text.push(c) + more);
    }
}

/// The quoted text of `t` whose opening `quote` is at `start`, and the place
/// after its closing quote.
pub fn read(t: &Vec<char>, start: usize, quote: char, backslash: bool) -> (out: Option<(Vec<char>, usize)>)
    requires start < t.len(),
    ensures
        match out {
            Some((text, end)) => text_from(t@, start + 1, quote, backslash) == Some((text@, end as int)),
            None => text_from(t@, start + 1, quote, backslash) is None,
        },
{
    let mut text: Vec<char> = Vec::new();
    let mut at: usize = start + 1;
    proof {
        if let Some((all, end)) = text_from(t@, start + 1, quote, backslash) {
            assert(text@ + all =~= all);
        }
    }
    while at < t.len()
        invariant
            at <= t.len(),
            text_from(t@, start + 1, quote, backslash) == before(text@, text_from(t@, at as int, quote, backslash)),
        decreases t.len() - at,
    {
        let c = t[at];
        if backslash && c == '\\' {
            if t.len() - at < 2 {
                return None;
            }
            proof { lemma_before(text@, t@[at + 1], text_from(t@, at + 2, quote, backslash)); }
            text.push(t[at + 1]);
            at += 2;
        } else if c == quote {
            if t.len() - at >= 2 && t[at + 1] == quote {
                proof { lemma_before(text@, quote, text_from(t@, at + 2, quote, backslash)); }
                text.push(quote);
                at += 2;
            } else {
                assert(text@ + Seq::<char>::empty() =~= text@);
                return Some((text, at + 1));
            }
        } else {
            proof { lemma_before(text@, c, text_from(t@, at + 1, quote, backslash)); }
            text.push(c);
            at += 1;
        }
    }
    None
}

spec fn tail(t: Seq<char>, at: int) -> Seq<char> {
    t.subrange(at, t.len() as int)
}

/// The end the lexers of `quote` count from where they start, as a place.
pub open spec fn placed(read: Option<(Seq<char>, int)>, at: int) -> Option<(Seq<char>, int)> {
    match read {
        Some((text, n)) => Some((text, at + n)),
        None => None,
    }
}

/// A quote doubled inside: read as the engine reads it, closed or not.
pub proof fn lemma_as_doubled(t: Seq<char>, at: int, quote: char)
    requires 0 <= at <= t.len(),
    ensures text_from(t, at, quote, false) == placed(lex_doubled(t.subrange(at, t.len() as int), quote), at),
    decreases t.len() - at,
{
    let s = tail(t, at);
    if at < t.len() {
        if t[at] == quote && at + 1 < t.len() && t[at + 1] == quote {
            lemma_as_doubled(t, at + 2, quote);
            assert(s.subrange(2, s.len() as int) =~= tail(t, at + 2));
        } else if t[at] != quote {
            lemma_as_doubled(t, at + 1, quote);
            assert(s.drop_first() =~= tail(t, at + 1));
        }
    }
}

/// PostgreSQL's `E'...'`: read as the server reads it.
pub proof fn lemma_as_escape_string(t: Seq<char>, at: int)
    requires
        0 <= at <= t.len(),
        lex_escape_string(t.subrange(at, t.len() as int)) is Some,
    ensures text_from(t, at, '\'', true) == placed(lex_escape_string(t.subrange(at, t.len() as int)), at),
    decreases t.len() - at,
{
    let s = tail(t, at);
    if t[at] == '\'' {
        if at + 1 < t.len() && t[at + 1] == '\'' {
            assert(s.subrange(2, s.len() as int) =~= tail(t, at + 2));
            lemma_as_escape_string(t, at + 2);
        }
    } else if t[at] == '\\' {
        assert(s.subrange(2, s.len() as int) =~= tail(t, at + 2));
        lemma_as_escape_string(t, at + 2);
    } else {
        assert(s.drop_first() =~= tail(t, at + 1));
        lemma_as_escape_string(t, at + 1);
    }
}

/// Backslash escapes (BigQuery, Spark): what the engine ends at its closing
/// quote ends there, unless another quote follows it at once, which the
/// compiler never writes. A `\u0022` is left as `u0022`: a string's text
/// decides nothing.
pub proof fn lemma_as_backslashed(t: Seq<char>, at: int, quote: char)
    requires
        0 <= at <= t.len(),
        quote == '"' || quote == '`',
        lex_backslashed(t.subrange(at, t.len() as int), quote) is Some,
        ({
            let end = at + lex_backslashed(t.subrange(at, t.len() as int), quote).unwrap().1;
            end < t.len() ==> t[end] != quote
        }),
    ensures
        text_from(t, at, quote, true) is Some,
        text_from(t, at, quote, true).unwrap().1 == at + lex_backslashed(t.subrange(at, t.len() as int), quote).unwrap().1,
    decreases t.len() - at,
{
    let s = tail(t, at);
    if t[at] == quote {
    } else if t[at] == '\\' {
        if t[at + 1] == 'u' {
            assert(s.subrange(6, s.len() as int) =~= tail(t, at + 6));
            lemma_as_backslashed(t, at + 6, quote);
            // Four digits, none of them the quote.
            assert(t[at + 2] == s[2] && t[at + 3] == s[3] && t[at + 4] == s[4] && t[at + 5] == s[5]);
            assert(text_from(t, at + 5, quote, true) == then(t[at + 5], text_from(t, at + 6, quote, true)));
            assert(text_from(t, at + 4, quote, true) == then(t[at + 4], text_from(t, at + 5, quote, true)));
            assert(text_from(t, at + 3, quote, true) == then(t[at + 3], text_from(t, at + 4, quote, true)));
            assert(text_from(t, at + 2, quote, true) == then(t[at + 2], text_from(t, at + 3, quote, true)));
        } else {
            assert(s.subrange(2, s.len() as int) =~= tail(t, at + 2));
            lemma_as_backslashed(t, at + 2, quote);
        }
    } else {
        assert(s.drop_first() =~= tail(t, at + 1));
        lemma_as_backslashed(t, at + 1, quote);
    }
}

} // verus!
