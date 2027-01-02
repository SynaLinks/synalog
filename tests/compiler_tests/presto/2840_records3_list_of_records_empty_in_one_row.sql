-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY[CAST(ROW('a') AS ROW(n varchar))] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(ARRAY[] AS array(ROW(n varchar))) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  T.k AS k,
  CARDINALITY(T.l) AS s
FROM
  t_0_T AS T ORDER BY k;