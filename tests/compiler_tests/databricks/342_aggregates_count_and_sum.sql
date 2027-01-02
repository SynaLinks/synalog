-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n,
  SUM(x_2) AS t,
  MIN(x_2) AS lo,
  MAX(x_2) AS hi,
  AVG(CAST(x_2 AS DOUBLE)) AS a
FROM
  LATERAL (SELECT explode(ARRAY(1, 2, 3)) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;