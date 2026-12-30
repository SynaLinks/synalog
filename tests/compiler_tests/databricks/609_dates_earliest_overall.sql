-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MIN(x_2) AS d
FROM
  LATERAL (SELECT explode(ARRAY("2024-01-01", "2022-07-04", "2023-03-03")) AS x_2) AS pushkin
HAVING COUNT(*) >= 0;