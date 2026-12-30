-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_5_V AS (SELECT * FROM VALUES
  (2, "b"),
  (1, "a")
AS UNUSED_TABLE_NAME(k, v)),
t_1_L AS (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(ARRAY_SORT(COLLECT_LIST(STRUCT(t_2_V.k IS NULL AS missing, t_2_V.k AS arg, t_2_V.v AS value))), s -> s.value) END) AS l
FROM
  t_5_V AS t_2_V
HAVING COUNT(*) >= 0)
SELECT
  (CASE WHEN 0 < 0 THEN NULL ELSE TRY_ELEMENT_AT(t_0_L.l, CAST(0 AS INT) + 1) END) AS first
FROM
  t_1_L AS t_0_L;