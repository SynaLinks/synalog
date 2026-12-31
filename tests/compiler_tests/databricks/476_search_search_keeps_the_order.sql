-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS s
FROM
  LATERAL (SELECT explode(ARRAY("ant", "zag", "bee", "bar")) AS x_1) AS pushkin ORDER BY s desc;