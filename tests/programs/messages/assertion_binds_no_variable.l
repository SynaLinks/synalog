# A quantifier without a variable.
# Expect: error '∀' binds no variable
P(x: 1);
@Assert(P, s: '∀ , P x');
