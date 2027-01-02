-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_4 AS x,
  (CAST(x_4 AS DOUBLE) / NULLIF((SELECT
  SUM(x_7) AS synalog_value
FROM
  LATERAL (SELECT explode(ARRAY(1, 3)) AS x_7) AS pushkin), 0)) AS s
FROM
  LATERAL (SELECT explode(ARRAY(1, 3)) AS x_4) AS pushkin ORDER BY x NULLS LAST;