-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  LATERAL (SELECT explode(ARRAY(0, 1)) AS x_3) AS pushkin
WHERE
  (STRUCT(x_3 AS a) = STRUCT(x_3 AS a)) ORDER BY x NULLS LAST;