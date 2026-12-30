-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  COUNT(DISTINCT x_2) AS n
FROM
  LATERAL (SELECT explode(ARRAY("x", "y", "x")) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;