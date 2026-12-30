-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(x_2) AS t
FROM
  LATERAL (SELECT explode(ARRAY(1)) AS x_2) AS pushkin
WHERE
  (x_2 > 5)
HAVING COUNT(*) >= 0;