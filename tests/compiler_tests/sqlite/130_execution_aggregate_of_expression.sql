-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Line AS (SELECT * FROM (
  
    SELECT
      2 AS qty,
      5 AS price
   UNION ALL
  
    SELECT
      3 AS qty,
      6 AS price
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM((CASE WHEN TYPEOF((Line.qty) * (Line.price)) = 'real' AND TYPEOF(Line.qty) = 'integer' AND TYPEOF(Line.price) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Line.qty) * (Line.price) END)) AS t
FROM
  t_0_Line AS Line;