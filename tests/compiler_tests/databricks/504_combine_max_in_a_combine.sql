-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  MAX(x_4) AS synalog_value
FROM
  LATERAL (SELECT explode(ARRAY(4, 9, 2)) AS x_4) AS pushkin) AS m;