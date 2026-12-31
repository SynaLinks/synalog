# Test: 0.0 and -0.0 are one group. (from tests/programs/limits/a_negative_zero.l)

F(i: 1, x: 0.0);
F(i: 2, x: -0.0);
F(i: 3, x: 0.0 * -1);
@OrderBy(Equal, "i");
Equal(i:) :- F(i:, x:), x == 0;
Group(x:, n? += 1) distinct :- F(x:);
Text(t:) distinct :- F(x:), t == ToString(x);
Groups(n:) :- Group(n:);
