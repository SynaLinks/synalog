-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUBSTR(x_2, 1, 7) AS m,
  SUM(1) AS n
FROM
  LATERAL (SELECT explode(ARRAY("2024-01-03", "2024-01-20", "2024-02-11")) AS x_2) AS pushkin
GROUP BY 1 ORDER BY m NULLS LAST;