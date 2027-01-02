-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_2 AS x
FROM
  LATERAL (SELECT explode(ARRAY(3, 1)) AS x_2) AS pushkin ORDER BY x NULLS LAST;