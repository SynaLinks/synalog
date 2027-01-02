-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  STRUCT(x_1 AS n).n AS n
FROM
  LATERAL (SELECT explode(ARRAY(10, 9)) AS x_1) AS pushkin ORDER BY n NULLS LAST;