-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS g,
  SUM(1) AS n
FROM
  LATERAL (SELECT explode(ARRAY("a", "a", "b", "c", "c", "c")) AS x_3) AS pushkin
GROUP BY 1 ORDER BY n desc LIMIT 2;