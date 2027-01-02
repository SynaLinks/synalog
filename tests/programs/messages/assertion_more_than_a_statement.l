# Something follows a complete statement.
# Expect: error found 'x': remove what follows, or join it with
P(x: 1);
@Assert(P, s: '∀ x, P x → x = 1 x');
