-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_L AS (SELECT * FROM VALUES
  (1, ARRAY(3, 1, 2)),
  (2, CAST(ARRAY() AS ARRAY<BIGINT>)),
  (3, ARRAY(5)),
  (4, ARRAY(7, 7, 8, 9))
AS UNUSED_TABLE_NAME(id, l)),
t_1_All AS (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE ARRAY_SORT(ARRAY_DISTINCT(TRANSFORM(COLLECT_LIST(STRUCT(x_2 AS v)), s -> s.v))) END) AS xs
FROM
  t_3_L AS t_2_L, LATERAL (SELECT explode(t_2_L.l) AS x_2) AS pushkin
HAVING COUNT(*) >= 0)
SELECT
  ARRAY_SIZE(t_0_All.xs) AS n
FROM
  t_1_All AS t_0_All;