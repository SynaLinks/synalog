-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_4 AS x,
  CASE WHEN (x_4 > 100) THEN "large" WHEN (x_4 > 10) THEN "medium" ELSE "small" END AS size
FROM
  UNNEST(ARRAY[1, 50, 500]) as x_4 ORDER BY x NULLS LAST;