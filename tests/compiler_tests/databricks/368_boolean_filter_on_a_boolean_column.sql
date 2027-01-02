-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_6 AS x
FROM
  LATERAL (SELECT explode(ARRAY(1, 3)) AS x_6) AS pushkin
WHERE
  (true = (x_6 > 2));