-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS d
FROM
  LATERAL (SELECT explode(ARRAY("2023-12-31", "2024-02-01", "2024-03-15")) AS x_3) AS pushkin
WHERE
  (x_3 >= "2024-01-01") ORDER BY d NULLS LAST;