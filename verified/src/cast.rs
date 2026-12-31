// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! The type name of a `Cast`/`TryCast`, which the compiler pastes into a
//! `CAST(expr AS <name>)` unquoted.
//!
//! A type name is a run of type characters: letters, digits, `_`, spaces,
//! and the brackets `(`, `)`, `<`, `>` and comma of parameterized types
//! (`DECIMAL(38, 2)`, `ARRAY<INT64>`). [`accepts`] takes a name only when its
//! characters are all type characters and each bracket closes the last one
//! open, of its own kind. Verus proves an accepted name:
//!
//!   * holds no character that could end the `CAST(...)` early or start
//!     anything after it — no quote, semicolon, backslash, dash, star or
//!     slash, so no second statement, no comment, no string;
//!   * closes every bracket it opens, and none it does not: the `)` of
//!     `INT <) , 5 AS b, (3>`, which would close the `CAST(`, is refused.
//!
//! So `CAST(expr AS <name>)` stays one cast expression, whatever the name.

use vstd::prelude::*;

verus! {

pub open spec fn is_type_char(c: char) -> bool {
    ||| ('a' <= c <= 'z')
    ||| ('A' <= c <= 'Z')
    ||| ('0' <= c <= '9')
    ||| c == '_'
    ||| c == ' '
    ||| c == '('
    ||| c == ')'
    ||| c == '<'
    ||| c == '>'
    ||| c == ','
}

/// A character that could end the cast or start something after it.
pub open spec fn is_dangerous(c: char) -> bool {
    ||| c == ';'
    ||| c == '\''
    ||| c == '"'
    ||| c == '`'
    ||| c == '\\'
    ||| c == '-'
    ||| c == '/'
    ||| c == '*'
    ||| c == '='
}

proof fn lemma_type_char_not_dangerous(c: char)
    requires is_type_char(c),
    ensures !is_dangerous(c),
{
}

/// The brackets open after `t`, the last one last, or None when `t` closes a
/// bracket that is not the last one open.
pub open spec fn open_brackets(t: Seq<char>) -> Option<Seq<char>>
    decreases t.len(),
{
    if t.len() == 0 {
        Some(Seq::empty())
    } else {
        match open_brackets(t.drop_last()) {
            None => None,
            Some(open) => after(open, t.last()),
        }
    }
}

pub open spec fn after(open: Seq<char>, c: char) -> Option<Seq<char>> {
    if c == '(' || c == '<' {
        Some(open.push(c))
    } else if c == ')' || c == '>' {
        if open.len() > 0 && open.last() == (if c == ')' { '(' } else { '<' }) { Some(open.drop_last()) } else { None }
    } else {
        Some(open)
    }
}

/// The accepted type names: every character a type character, every bracket
/// matched by its own.
pub open spec fn accepted(t: Seq<char>) -> bool {
    &&& (forall|i: int| 0 <= i < t.len() ==> is_type_char(#[trigger] t[i]))
    &&& open_brackets(t) == Some(Seq::<char>::empty())
}

proof fn lemma_step(t: Seq<char>, i: int)
    requires 0 <= i < t.len(),
    ensures open_brackets(t.take(i + 1)) == (match open_brackets(t.take(i)) {
        None => None,
        Some(open) => after(open, t[i]),
    }),
{
    assert(t.take(i + 1).drop_last() =~= t.take(i));
    assert(t.take(i + 1).last() == t[i]);
}

/// Nothing after it makes up for a bracket closed wrongly.
proof fn lemma_stays_wrong(t: Seq<char>, i: int)
    requires
        0 <= i <= t.len(),
        open_brackets(t.take(i)) is None,
    ensures open_brackets(t) is None,
    decreases t.len() - i,
{
    if i < t.len() {
        lemma_step(t, i);
        lemma_stays_wrong(t, i + 1);
    } else {
        assert(t.take(i) =~= t);
    }
}

/// Whether `s` is an accepted type name.
pub fn accepts(s: &Vec<char>) -> (ok: bool)
    ensures ok == accepted(s@),
{
    let mut i: usize = 0;
    let mut open: Vec<char> = Vec::new();
    assert(s@.take(0) =~= Seq::<char>::empty());
    assert(open@ =~= Seq::<char>::empty());
    while i < s.len()
        invariant
            i <= s.len(),
            open_brackets(s@.take(i as int)) == Some(open@),
            forall|j: int| 0 <= j < i ==> is_type_char(#[trigger] s@[j]),
        decreases s.len() - i,
    {
        let c = s[i];
        proof {
            lemma_step(s@, i as int);
        }
        let type_char = ('a' <= c && c <= 'z') || ('A' <= c && c <= 'Z') || ('0' <= c && c <= '9')
            || c == '_' || c == ' ' || c == '(' || c == ')' || c == '<' || c == '>' || c == ',';
        if !type_char {
            assert(!is_type_char(c));
            return false;
        }
        if c == '(' || c == '<' {
            open.push(c);
        } else if c == ')' || c == '>' {
            let opening = if c == ')' { '(' } else { '<' };
            if open.len() == 0 || open[open.len() - 1] != opening {
                proof {
                    lemma_stays_wrong(s@, i as int + 1);
                }
                return false;
            }
            open.pop();
        }
        i += 1;
    }
    proof {
        assert(s@.take(s.len() as int) =~= s@);
        if open.len() == 0 {
            assert(open@ =~= Seq::<char>::empty());
        }
    }
    open.len() == 0
}

/// An accepted type name holds no dangerous character.
pub proof fn lemma_accepted_is_safe(t: Seq<char>)
    requires accepted(t),
    ensures forall|i: int| 0 <= i < t.len() ==> !is_dangerous(#[trigger] t[i]),
{
    assert forall|i: int| 0 <= i < t.len() implies !is_dangerous(#[trigger] t[i]) by {
        lemma_type_char_not_dangerous(t[i]);
    }
}

} // verus!
