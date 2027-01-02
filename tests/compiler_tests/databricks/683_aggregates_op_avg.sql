-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  AVG(CAST(x_2 AS DOUBLE)) AS v
FROM
  LATERAL (SELECT explode(ARRAY(4, 1, 7, 1)) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;