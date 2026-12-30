# An assertion about a predicate that exists, naming one nothing defines:
# a misspelled name (or a missing import) would leave it pending forever.
# Expect: status Order.known pending
# Expect: error Invalid assertion 'Order.known': undefined predicate 'Costumer': not defined and not a built-in; did you mean 'Customer'?

Customer(id: 1);
@Assert(Order, known: "∀ o c, Order o c → Costumer c");
@OrderBy(Order, "id");
Order(id: 1, customer: 1);
