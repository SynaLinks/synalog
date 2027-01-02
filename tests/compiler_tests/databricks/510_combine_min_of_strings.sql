-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  MIN(x_4) AS synalog_value
FROM
  LATERAL (SELECT explode(ARRAY("bee", "ant", "cat")) AS x_4) AS pushkin) AS m;