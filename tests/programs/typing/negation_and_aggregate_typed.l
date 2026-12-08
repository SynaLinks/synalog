# The same shapes with the right types run on every engine: a card whose
# scheme has no fee, and the cards counted.
# Expect: rows Lone = [(5100,)]
# Expect: rows N = [(4017, 2), (5100, 2)]
Card(bin: 4017, scheme: "GlobalCard");
Card(bin: 5100, scheme: "NexPay");
Scheme(name: "GlobalCard", fee: 2);
@OrderBy(Lone, "bin");
Lone(bin:) :- Card(bin:, scheme:), ~Scheme(name: scheme);
@OrderBy(N, "bin");
N(bin:, n:) :- Card(bin:), n = Count{b :- Card(bin: b)}, n > 1;
