-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_S AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY["a", "b"] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(ARRAY[] AS ARRAY<STRING>) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(null AS ARRAY<STRING>) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_S.k AS k,
  ARRAY_TO_STRING(t_0_S.l, "+") AS s
FROM
  t_1_S AS t_0_S ORDER BY k NULLS LAST;