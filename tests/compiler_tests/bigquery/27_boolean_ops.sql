-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_8 AS x,
  CASE WHEN (x_8 > 7) THEN "very_high" WHEN (x_8 > 4) THEN "high" WHEN (x_8 > 1) THEN "medium" ELSE "low" END AS cat
FROM
  UNNEST(GENERATE_ARRAY(0, 10 - 1)) as x_8 ORDER BY x NULLS LAST;