-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_4 AS x,
  (CAST(x_4 AS FLOAT64) / NULLIF((SELECT
  SUM(x_7) AS synalog_value
FROM
  UNNEST(ARRAY[1, 3]) as x_7), 0)) AS s
FROM
  UNNEST(ARRAY[1, 3]) as x_4 ORDER BY x NULLS LAST;