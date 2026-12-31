-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3.value AS x,
  (CAST(CAST(x_3.value AS FLOAT64) AS REAL) / NULLIF(2, 0)) AS h
FROM
  JSON_EACH(JSON_ARRAY(1, 3)) as x_3 ORDER BY x NULLS LAST;