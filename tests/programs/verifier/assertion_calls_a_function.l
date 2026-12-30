# A Synalog function in a statement reads as a predicate nothing defines:
# the error gives the notation statements use.
# Expect: status Share.sums pending
# Expect: error 'Abs' is a function, not a predicate: write it '|x|' in a statement
@Assert(Share, sums: "Abs((∑ t, Share t) - 1) < 1e-6");
@OrderBy(Share, "team");
Share(team: "a", share: 0.4);
Share(team: "b", share: 0.6);
