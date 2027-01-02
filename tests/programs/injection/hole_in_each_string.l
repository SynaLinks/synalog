# Every argument holds the hole of another.
# Expect: rows Q = [("{1}{0}", "x", "{0}", False, 3)]
Q(a: "{1}" ++ "{0}", b: Replace("{1}", "{1}", "x"), c: Greatest("{0}", "")
  , d: StartsWith("{1}", "a"), e: Length("{1}"));
