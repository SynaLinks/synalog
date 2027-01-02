-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x,
  (CAST(CAST(x_3 AS DOUBLE) AS DOUBLE) / NULLIF(2, 0)) AS h
FROM
  LATERAL (SELECT explode(ARRAY(1, 3)) AS x_3) AS pushkin ORDER BY x NULLS LAST;