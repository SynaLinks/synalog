-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS s
FROM
  UNNEST(ARRAY["a", "B", "c"]) as x_1
WHERE
  (x_1 = LOWER(x_1)) ORDER BY s NULLS LAST;