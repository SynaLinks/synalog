-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  LATERAL (SELECT explode(ARRAY(5, 6)) AS x_3) AS pushkin
WHERE
  NOT (ARRAY_CONTAINS(FILTER(ARRAY(5, 6), x -> x IS NOT NULL), x_3)) ORDER BY x NULLS LAST;