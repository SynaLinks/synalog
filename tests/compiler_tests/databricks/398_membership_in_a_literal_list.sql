-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_2 AS x
FROM
  LATERAL (SELECT explode(ARRAY(2, 4, 6)) AS x_2) AS pushkin, LATERAL (SELECT explode(ARRAY(1, 2, 3, 4)) AS x_4) AS pushkin
WHERE
  (x_4 = x_2) ORDER BY x NULLS LAST;