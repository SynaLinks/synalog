# The text of a boolean is the same however it is asked for.
# Expect: rows Q = [("true", "true", "true", "false")]
Q(a: Cast(true, "TEXT"), b: TryCast(true, "TEXT"), c: ToString(true), d: Cast(1 > 2, "TEXT"));
