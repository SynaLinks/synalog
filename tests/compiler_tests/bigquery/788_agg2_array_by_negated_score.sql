-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT * REPLACE(IF(l IS NULL, NULL, STRUCT(l AS synalog_l)) AS l) FROM (
WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      "a" AS n,
      3 AS s
   UNION ALL
  
    SELECT
      "b" AS n,
      9 AS s
   UNION ALL
  
    SELECT
      "c" AS n,
      1 AS s
   UNION ALL
  
    SELECT
      "d" AS n,
      5 AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ARRAY_AGG(V.n order by - V.s = - V.s desc, [- V.s][offset(0)]) AS l
FROM
  t_2_V AS V
) AS synalog_rows;