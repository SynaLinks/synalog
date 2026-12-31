-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS s,
  CASE WHEN (x_3 < "h") THEN "early" ELSE "late" END AS w
FROM
  UNNEST(ARRAY["a", "m"]) as x_3 ORDER BY s NULLS LAST;