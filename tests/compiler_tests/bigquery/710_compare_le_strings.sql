-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_5 AS a,
  x_7 AS b
FROM
  UNNEST(ARRAY["a", "b"]) as x_5, UNNEST(ARRAY["a", "b"]) as x_7
WHERE
  (x_5 <= x_7) ORDER BY a NULLS LAST, b NULLS LAST;