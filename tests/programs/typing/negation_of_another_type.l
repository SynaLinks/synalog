# A negated predicate given a number where it holds text: refused when
# compiling, as the same predicate not negated is, not by the database.
# Expect: compile-error Lone cannot match number with string
Card(bin: 4017, scheme: "GlobalCard");
Card(bin: 5100, scheme: "NexPay");
Scheme(name: "GlobalCard", fee: 2);
Lone(bin:) :- Card(bin:), ~Scheme(name: bin);
