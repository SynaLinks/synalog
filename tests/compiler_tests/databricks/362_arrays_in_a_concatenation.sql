-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS x
FROM
  LATERAL (SELECT explode(CONCAT(ARRAY(1, 2), ARRAY(3))) AS x_1) AS pushkin ORDER BY x NULLS LAST;