-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS part
FROM
  LATERAL (SELECT explode(SPLIT("a::b::c", REGEXP_REPLACE("::", '([^a-zA-Z0-9])', '\\\\$1'))) AS x_1) AS pushkin
GROUP BY 1 ORDER BY part NULLS LAST;