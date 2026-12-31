-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS w
FROM
  LATERAL (SELECT explode(ARRAY("cat", "cart", "scat", "Cat", "ct", "c_t")) AS x_3) AS pushkin
WHERE
  (CAST(x_3 AS STRING) LIKE "_a_" ESCAPE '\\') ORDER BY w NULLS LAST;