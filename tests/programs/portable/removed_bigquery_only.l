# A function only BigQuery has is not a built-in: refused on every engine,
# before any SQL is written.
# Expect: error Undefined function 'NetHost'
T(host: NetHost("https://a.b.com/x"));
