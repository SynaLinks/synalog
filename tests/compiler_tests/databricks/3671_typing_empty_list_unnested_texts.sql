-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (CAST(ARRAY() AS ARRAY<STRING>)),
  (ARRAY("a", "b"))
AS UNUSED_TABLE_NAME(l))
SELECT
  SUM(1) AS n
FROM
  t_0_V AS V, LATERAL (SELECT explode(V.l) AS x_1) AS pushkin
HAVING COUNT(*) >= 0;