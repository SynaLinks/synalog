-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  (1, "b"),
  (2, "B"),
  (3, "c")
AS UNUSED_TABLE_NAME(id, w))
SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(V.w IS NULL AS missing, V.w AS value, V.id IS NULL AS none, V.id AS key, V.id AS arg))), 0).arg AS id
FROM
  t_1_V AS V
HAVING COUNT(*) >= 0;