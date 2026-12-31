-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  "a" AS s
FROM
  LATERAL (SELECT explode(ARRAY("a", "b")) AS x_3) AS pushkin
WHERE
  ("a" > "b") AND
  (x_3 = "a");