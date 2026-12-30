# An assertion written before its predicate is an error until it, and what
# it names, are defined.
# Expect: status Order.known pending
# Expect: error Invalid assertion 'Order.known': undefined predicate 'Order'
# Expect: error Invalid assertion 'Order.known': undefined predicate 'Costumer'

@Assert(Order, known: "∀ o c, Order o c → Costumer c");
Customer(id: 1);
