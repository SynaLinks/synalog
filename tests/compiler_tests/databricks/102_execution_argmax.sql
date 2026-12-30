-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Score AS (SELECT * FROM VALUES
  ("a", 1),
  ("b", 5),
  ("c", 3)
AS UNUSED_TABLE_NAME(name, s))
SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(Score.s IS NOT NULL AS known, Score.s AS value, Score.name IS NOT NULL AS some, Score.name AS key, Score.name AS arg)), false), 0).arg AS name
FROM
  t_1_Score AS Score
HAVING COUNT(*) >= 0;