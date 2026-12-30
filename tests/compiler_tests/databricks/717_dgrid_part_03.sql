-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS d,
  CAST(ROUND(CAST(SUBSTR(x_3, 9, 2) AS DECIMAL(38,18))) AS BIGINT) AS p
FROM
  LATERAL (SELECT explode(ARRAY("2024-03-09", "2023-11-30", "2024-01-15")) AS x_3) AS pushkin ORDER BY d NULLS LAST;