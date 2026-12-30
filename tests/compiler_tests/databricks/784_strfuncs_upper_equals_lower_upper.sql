-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  LATERAL (SELECT explode(ARRAY("Apple", "kiwi", "Banana")) AS x_2) AS pushkin
WHERE
  (UPPER(LOWER(x_2)) = UPPER(x_2))
HAVING COUNT(*) >= 0;