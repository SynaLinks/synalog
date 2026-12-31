-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Sorted AS (SELECT
  x_5 AS col0
FROM
  UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 20), x -> x < 20), synalog_e -> ROW(synalog_e))) as pushkin(x_5)
WHERE
  ((MOD(x_5, NULLIF(2, 0))) = 0)),
t_0_Top5 AS (SELECT
  x_5 AS col0
FROM
  UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 20), x -> x < 20), synalog_e -> ROW(synalog_e))) as pushkin(x_5) ORDER BY col0 LIMIT 5),
t_0_TopEven AS (SELECT
  x_5 AS col0
FROM
  UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 20), x -> x < 20), synalog_e -> ROW(synalog_e))) as pushkin(x_5)
WHERE
  ((MOD(x_5, NULLIF(2, 0))) = 0) ORDER BY col0 LIMIT 3)
SELECT * FROM (
  
    SELECT
      'sorted' AS col0,
      Sorted.col0 AS col1
    FROM
      t_0_Sorted AS Sorted
   UNION ALL
  
    SELECT
      'top5' AS col0,
      Top5.col0 AS col1
    FROM
      t_0_Top5 AS Top5
   UNION ALL
  
    SELECT
      'top_even' AS col0,
      TopEven.col0 AS col1
    FROM
      t_0_TopEven AS TopEven
  
) AS UNUSED_TABLE_NAME  ORDER BY col0, col1 ;