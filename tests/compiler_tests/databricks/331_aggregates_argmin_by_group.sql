-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  ("x", "a", 1),
  ("x", "b", 2),
  ("y", "c", 9),
  ("y", "d", 4)
AS UNUSED_TABLE_NAME(g, n, s))
SELECT
  V.g AS g,
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(V.s IS NULL AS missing, V.s AS value, V.n IS NULL AS none, V.n AS key, V.n AS arg))), 0).arg AS w
FROM
  t_1_V AS V
GROUP BY 1 ORDER BY g NULLS LAST;