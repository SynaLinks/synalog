-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Total AS (SELECT
  SUM(x_8.value) AS t
FROM
  JSON_EACH(JSON_ARRAY(1, 3)) as x_8)
SELECT
  x_5.value AS x,
  (CAST(CAST(x_5.value AS FLOAT64) AS REAL) / NULLIF(CAST(Total.t AS FLOAT64), 0)) AS s
FROM
  t_0_Total AS Total, JSON_EACH(JSON_ARRAY(1, 3)) as x_5 ORDER BY x NULLS LAST;