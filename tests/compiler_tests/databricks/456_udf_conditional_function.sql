-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_7 AS x,
  CASE WHEN (x_7 > 0) THEN 1 WHEN (x_7 < 0) THEN -1 ELSE 0 END AS s
FROM
  LATERAL (SELECT explode(ARRAY(-2, 0, 5)) AS x_7) AS pushkin ORDER BY x NULLS LAST;