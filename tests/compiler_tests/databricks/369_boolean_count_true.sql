-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(CASE WHEN (x_4 > 2) THEN 1 ELSE 0 END) AS n
FROM
  LATERAL (SELECT explode(ARRAY(1, 3, 4)) AS x_4) AS pushkin
HAVING COUNT(*) >= 0;