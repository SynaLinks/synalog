# Test: -0.0 is equal to 0. (from tests/programs/limits/a_negative_zero.l)

F(i: 1, x: 0.0);
F(i: 2, x: -0.0);
F(i: 3, x: 0.0 * -1);
@OrderBy(Equal, "i");
Group(x:, n? += 1) distinct :- F(x:);
Groups(n:) :- Group(n:);
Text(t:) distinct :- F(x:), t == ToString(x);
Equal(i:) :- F(i:, x:), x == 0;
