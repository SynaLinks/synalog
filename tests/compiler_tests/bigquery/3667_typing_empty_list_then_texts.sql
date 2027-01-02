-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(ARRAY[] AS ARRAY<STRING>) AS l
   UNION ALL
  
    SELECT
      2 AS k,
      ARRAY["a", "b"] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  ARRAY_LENGTH(V.l) AS n
FROM
  t_0_V AS V ORDER BY k NULLS LAST;