-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUBSTR(x_2, 1, 4) AS y,
  SUM(1) AS n
FROM
  LATERAL (SELECT explode(ARRAY("2024-01-01", "2023-05-05", "2024-12-31")) AS x_2) AS pushkin
GROUP BY 1 ORDER BY y NULLS LAST;