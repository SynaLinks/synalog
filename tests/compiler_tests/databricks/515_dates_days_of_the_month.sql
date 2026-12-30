-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CAST(ROUND(CAST(SUBSTR(x_2, 9, 2) AS DECIMAL(38,18))) AS BIGINT) AS day
FROM
  LATERAL (SELECT explode(ARRAY("2024-01-31", "2024-02-01")) AS x_2) AS pushkin ORDER BY day NULLS LAST;