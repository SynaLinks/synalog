-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_11 AS x,
  (POW(CAST(x_11 AS FLOAT64), 2)) AS squared,
  (POW(CAST(x_11 AS FLOAT64), 3)) AS cubed
FROM
  UNNEST(GENERATE_ARRAY(0, 10 - 1)) as x_11
WHERE
  (x_11 > 0) AND
  (x_11 < 5) ORDER BY x NULLS LAST;