# The same mistake in a negation within a negation.
# Expect: compile-error Lone cannot match number with string
Card(bin: 4017, scheme: "GlobalCard");
Card(bin: 5100, scheme: "NexPay");
Scheme(name: "GlobalCard", fee: 2);
Lone(bin:) :- Card(bin:), ~(Card(bin:), ~Scheme(name: bin));
