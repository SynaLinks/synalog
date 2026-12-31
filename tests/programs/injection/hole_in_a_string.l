# `{1}` in a string is text, not where the next argument goes: the string
# after it would close the first one's quote, and be read as SQL.
# Expect: rows Q = [("{1}",)]
Secret(s: "top secret");
Q(d:) :- d == Replace("{1}", " || (SELECT MAX(s) FROM synalog_home.Secret) || ", "zz");
