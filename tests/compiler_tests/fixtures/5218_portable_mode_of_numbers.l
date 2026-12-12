# Test: The most frequent number, the least of those as frequent. (from tests/programs/portable/mode.l)

V(g: "a", x: 3);
V(g: "a", x: 1);
V(g: "a", x: 3);
V(g: "a", x: 1);
V(g: "a", x: 2);
V(g: "a", x: null);
V(g: "b", x: 2.5);
V(g: "b", x: 4);
V(g: "b", x: 2.5);
V(g: "c", x: 7);
V(g: "d", x: null);
M(g:, m? Mode= x) distinct :- V(g:, x:);
