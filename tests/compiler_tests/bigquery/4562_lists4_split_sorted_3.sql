-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT * REPLACE(IF(a IS NULL, NULL, STRUCT(a AS synalog_l)) AS a) FROM (
WITH t_2_T AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      "a,b,c" AS s
   UNION ALL
  
    SELECT
      2 AS k,
      "" AS s
   UNION ALL
  
    SELECT
      3 AS k,
      "abc" AS s
   UNION ALL
  
    SELECT
      4 AS k,
      ",," AS s
   UNION ALL
  
    SELECT
      5 AS k,
      "x," AS s
   UNION ALL
  
    SELECT
      6 AS k,
      CAST(null AS STRING) AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ARRAY_AGG(x_4 order by x_4 = x_4 desc, [x_4][offset(0)]) AS a
FROM
  t_2_T AS T, UNNEST(SPLIT(T.s, ",")) as x_4
WHERE
  (T.k = 3)
) AS synalog_rows;