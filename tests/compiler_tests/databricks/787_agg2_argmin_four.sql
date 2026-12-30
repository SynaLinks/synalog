-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  ("a", 3),
  ("b", 9),
  ("c", 1),
  ("d", 5)
AS UNUSED_TABLE_NAME(n, s))
SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(V.s IS NULL AS missing, V.s AS value, V.n IS NULL AS none, V.n AS key, V.n AS arg))), 0).arg AS w
FROM
  t_1_V AS V
HAVING COUNT(*) >= 0;