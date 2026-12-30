-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_T0 AS (SELECT
  SUM(1) AS t
FROM
  LATERAL (SELECT explode(ARRAY(7)) AS x_4) AS pushkin
HAVING COUNT(*) >= 0)
SELECT
  T0.t AS t
FROM
  t_0_T0 AS T0;