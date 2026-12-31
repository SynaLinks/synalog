-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_12 AS x,
  SQRT(CAST(x_12 AS DOUBLE)) AS sqrt_x
FROM
  LATERAL (SELECT explode(ARRAY(1, 4, 9, 16, 25)) AS x_12) AS pushkin ORDER BY x NULLS LAST;