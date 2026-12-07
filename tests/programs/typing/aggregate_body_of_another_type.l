# The same mistake in an aggregate's body.
# Expect: compile-error N cannot match number with string
Card(bin: 4017, scheme: "GlobalCard");
Card(bin: 5100, scheme: "NexPay");
Scheme(name: "GlobalCard", fee: 2);
N(bin:, n:) :- Card(bin:), n = Count{s :- Scheme(name: s, fee: bin), s > 1};
