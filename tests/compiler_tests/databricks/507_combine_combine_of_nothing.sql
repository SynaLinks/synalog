-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(x_4) AS synalog_value
FROM
  LATERAL (SELECT explode(ARRAY(1)) AS x_4) AS pushkin
WHERE
  (x_4 > 5)) AS t;