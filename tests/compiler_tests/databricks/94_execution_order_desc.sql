-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS s
FROM
  LATERAL (SELECT explode(ARRAY("b", "a", "c")) AS x_3) AS pushkin ORDER BY s DESC;