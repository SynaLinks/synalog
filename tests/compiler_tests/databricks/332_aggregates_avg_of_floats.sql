-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  AVG(CAST(x_2 AS DOUBLE)) AS a
FROM
  LATERAL (SELECT explode(ARRAY(0.25E0, 0.75E0)) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;