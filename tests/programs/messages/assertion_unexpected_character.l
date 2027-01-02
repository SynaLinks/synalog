# A character the statement language does not have.
# Expect: error unexpected character '#': remove it
P(x: 1);
@Assert(P, s: '∀ x, P x → x # 1');
