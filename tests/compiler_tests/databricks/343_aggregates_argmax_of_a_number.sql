-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  (10, 1),
  (30, 9),
  (20, 5)
AS UNUSED_TABLE_NAME(id, s))
SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(V.s IS NOT NULL AS known, V.s AS value, V.id IS NOT NULL AS some, V.id AS key, V.id AS arg)), false), 0).arg AS w
FROM
  t_1_V AS V
HAVING COUNT(*) >= 0;