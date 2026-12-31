-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS s
FROM
  LATERAL (SELECT explode(ARRAY("x' OR '1'='1", "other")) AS x_1) AS pushkin
WHERE
  (x_1 != "other");