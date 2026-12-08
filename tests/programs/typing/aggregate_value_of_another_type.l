# An aggregate's value is its aggregate's type: a count is a number, not text.
# Expect: compile-error N cannot match number with string
Card(bin: 4017, scheme: "GlobalCard");
Card(bin: 5100, scheme: "NexPay");
Scheme(name: "GlobalCard", fee: 2);
N(bin:, n:) :- Card(bin:), n = Count{b :- Card(bin: b)}, n == "two";
