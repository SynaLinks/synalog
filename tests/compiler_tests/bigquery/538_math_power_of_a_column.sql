-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x,
  (POW(CAST(x_3 AS FLOAT64), 2)) AS p
FROM
  UNNEST(ARRAY[2, 3]) as x_3 ORDER BY x NULLS LAST;