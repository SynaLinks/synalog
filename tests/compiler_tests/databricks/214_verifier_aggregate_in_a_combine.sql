-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Total AS (SELECT
  SUM(x_8) AS t
FROM
  LATERAL (SELECT explode(ARRAY(1, 3)) AS x_8) AS pushkin
HAVING COUNT(*) >= 0)
SELECT
  x_5 AS x,
  (CAST(CAST(x_5 AS DOUBLE) AS DOUBLE) / NULLIF(CAST(Total.t AS DOUBLE), 0)) AS s
FROM
  t_0_Total AS Total, LATERAL (SELECT explode(ARRAY(1, 3)) AS x_5) AS pushkin ORDER BY x NULLS LAST;