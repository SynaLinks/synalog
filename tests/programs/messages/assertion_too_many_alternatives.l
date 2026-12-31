# 2^14 ways to break a statement.
# Expect: error the statement has too many alternatives
P(x: 1);
@Assert(P, s: '∀ x, P x → (x = 0 ∧ x < 1) ∨ (x = 1 ∧ x < 2) ∨ (x = 2 ∧ x < 3) ∨ (x = 3 ∧ x < 4) ∨ (x = 4 ∧ x < 5) ∨ (x = 5 ∧ x < 6) ∨ (x = 6 ∧ x < 7) ∨ (x = 7 ∧ x < 8) ∨ (x = 8 ∧ x < 9) ∨ (x = 9 ∧ x < 10) ∨ (x = 10 ∧ x < 11) ∨ (x = 11 ∧ x < 12) ∨ (x = 12 ∧ x < 13) ∨ (x = 13 ∧ x < 14)');
