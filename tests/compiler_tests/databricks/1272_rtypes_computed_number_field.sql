-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ((2) * (x_1)) AS n
FROM
  LATERAL (SELECT explode(ARRAY(100, 9, 10)) AS x_1) AS pushkin ORDER BY n NULLS LAST;