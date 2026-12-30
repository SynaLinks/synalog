# Written before Refund exists: it waits, and is an error until then.
# Expect: status Refund.bounded pending
# Expect: error undefined predicate 'Refund'

@Assert(Refund, bounded: "∀ o, Refund o ≤ 100");
Order(order_id: 1, amount: 10);
