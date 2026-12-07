# The existential's predicate takes a number where it holds text: the
# arguments are in the wrong columns (card_bin for capture_delay).
# Expect: error Invalid assertion 'Payment.known_merchant'

@Assert(Payment, known_merchant: "∀ ref merchant card_bin, Payment ref merchant card_bin → ∃ code, Merchant merchant code card_bin");
Payment(ref: 1, merchant: "a", card_bin: 4017);
Merchant(merchant: "a", code: 5, capture_delay: "immediate");
