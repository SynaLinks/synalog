-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS w
FROM
  LATERAL (SELECT explode(ARRAY("apple", "pear")) AS x_3) AS pushkin
WHERE
  (x_3 < "banana");