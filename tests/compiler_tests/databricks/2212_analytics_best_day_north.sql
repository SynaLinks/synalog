-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_S AS (SELECT * FROM VALUES
  ("north", 1, 5),
  ("north", 2, 8),
  ("north", 3, 3),
  ("north", 5, 9),
  ("north", 6, 1),
  ("south", 1, 7),
  ("south", 2, 7),
  ("south", 4, 2),
  ("south", 5, 6),
  ("east", 2, 4),
  ("east", 3, 11),
  ("east", 4, 6),
  ("east", 5, 10),
  ("east", 7, 3)
AS UNUSED_TABLE_NAME(r, d, v))
SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(((((S.v) * (100))) - (S.d)) IS NOT NULL AS known, ((((S.v) * (100))) - (S.d)) AS value, S.d IS NOT NULL AS some, S.d AS key, S.d AS arg)), false), 0).arg AS d
FROM
  t_1_S AS S
WHERE
  (S.r = "north")
HAVING COUNT(*) >= 0;