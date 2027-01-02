-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x,
  (CAST(CAST(x_3 AS FLOAT64) AS FLOAT64) / NULLIF(2, 0)) AS h
FROM
  UNNEST(ARRAY[1, 3]) as x_3 ORDER BY x NULLS LAST;