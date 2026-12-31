-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(1) AS synalog_value
FROM
  LATERAL (SELECT explode(ARRAY(5, 6, 7)) AS x_4) AS pushkin) AS n;