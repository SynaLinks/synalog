-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Sales AS (SELECT * FROM (
  
    SELECT
      "North" AS col0,
      "Q1" AS col1,
      100 AS col2
   UNION ALL
  
    SELECT
      "North" AS col0,
      "Q2" AS col1,
      150 AS col2
   UNION ALL
  
    SELECT
      "North" AS col0,
      "Q3" AS col1,
      120 AS col2
   UNION ALL
  
    SELECT
      "South" AS col0,
      "Q1" AS col1,
      200 AS col2
   UNION ALL
  
    SELECT
      "South" AS col0,
      "Q2" AS col1,
      180 AS col2
   UNION ALL
  
    SELECT
      "South" AS col0,
      "Q3" AS col1,
      220 AS col2
   UNION ALL
  
    SELECT
      "East" AS col0,
      "Q1" AS col1,
      90 AS col2
   UNION ALL
  
    SELECT
      "East" AS col0,
      "Q2" AS col1,
      110 AS col2
   UNION ALL
  
    SELECT
      "East" AS col0,
      "Q3" AS col1,
      95 AS col2
  
) AS UNUSED_TABLE_NAME  ),
t_0_BestQuarter AS (SELECT
  Sales.col0 AS col0,
  ARRAY_AGG(Sales.col1 order by Sales.col2 != Sales.col2 desc, [Sales.col2][offset(0)] desc, Sales.col1 != Sales.col1 desc, [Sales.col1][offset(0)] desc limit 1)[OFFSET(0)] AS best_quarter
FROM
  t_2_Sales AS Sales
GROUP BY col0)
SELECT
  BestQuarter.col0 AS region,
  BestQuarter.best_quarter AS best_quarter
FROM
  t_0_BestQuarter AS BestQuarter ORDER BY region NULLS LAST;