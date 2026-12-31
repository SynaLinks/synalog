# A text of a statement that is never closed.
# Expect: error unclosed string: close it with '"'
P(x: 1);
@Assert(P, s: '∀ x, P x → x = "abc');
