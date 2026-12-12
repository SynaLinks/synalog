# Test: The most frequent text, the least of those as frequent. (from tests/programs/portable/mode.l)

W(g: "a", w: "pear");
W(g: "a", w: "fig");
W(g: "a", w: "pear");
W(g: "a", w: "fig");
W(g: "a", w: "kiwi");
W(g: "a", w: null);
W(g: "b", w: "kiwi");
T(g:, m? Mode= w) distinct :- W(g:, w:);
