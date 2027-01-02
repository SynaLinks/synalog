# A text of a statement holds a line break.
# Expect: error string literals cannot hold quotes or line breaks
P(x: "a");
@Assert(P, s: """∀ x, P x → x = "a
b" """);
