-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS t,
  ARRAY_SIZE(SPLIT(x_3, REGEXP_REPLACE(" ", '([^a-zA-Z0-9])', '\\\\$1'))) AS n
FROM
  LATERAL (SELECT explode(ARRAY("hello", "a b c")) AS x_3) AS pushkin ORDER BY t NULLS LAST;