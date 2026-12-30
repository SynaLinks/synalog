# x ranges over nothing.
# Expect: status Order.free unsupported
# Expect: error Invalid assertion 'Order.free': variable 'x' is not bound by a predicate

@Assert(Order, free: "∀ x, x > 0");
Order(order_id: 1, amount: 10);
