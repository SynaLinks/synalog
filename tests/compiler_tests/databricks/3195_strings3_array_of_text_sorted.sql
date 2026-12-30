-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_V AS (SELECT * FROM VALUES
  ("b"),
  ("a"),
  ("B")
AS UNUSED_TABLE_NAME(w)),
t_1_L AS (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(ARRAY_SORT(COLLECT_LIST(STRUCT(V.w IS NULL AS missing, V.w AS arg, V.w AS value))), s -> s.value) END) AS l
FROM
  t_4_V AS V
HAVING COUNT(*) >= 0)
SELECT
  ARRAY_JOIN(t_0_L.l, ",") AS s
FROM
  t_1_L AS t_0_L;