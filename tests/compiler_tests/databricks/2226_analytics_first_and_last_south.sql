-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_S AS (SELECT * FROM VALUES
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
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(S.d IS NULL AS missing, S.d AS value, S.v IS NULL AS none, S.v AS key, S.v AS arg))), 0).arg AS first,
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(S.d IS NOT NULL AS known, S.d AS value, S.v IS NOT NULL AS some, S.v AS key, S.v AS arg)), false), 0).arg AS last
FROM
  t_2_S AS S
WHERE
  (S.r = "south")
HAVING COUNT(*) >= 0;