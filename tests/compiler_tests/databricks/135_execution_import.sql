-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ((2) * (x_2)) AS y
FROM
  LATERAL (SELECT explode(ARRAY(1, 2)) AS x_2) AS pushkin ORDER BY y NULLS LAST;