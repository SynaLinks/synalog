-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(CAST(ROUND(CAST(x_2 AS DECIMAL(38,18))) AS BIGINT)) AS t
FROM
  LATERAL (SELECT explode(ARRAY("5", "10")) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;