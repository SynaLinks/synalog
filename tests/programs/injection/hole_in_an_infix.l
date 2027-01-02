# The operators' holes have names.
# Expect: rows Q = [("{right}{left}", False, True)]
Q(a: "{right}" ++ "{left}", b: "{right}" == "{left}", c: "{left}" in ["{right}", "{left}"]);
