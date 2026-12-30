-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Values AS (SELECT * FROM (
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      4 AS a,
      5 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_Values.a AS a,
  t_0_Values.b AS b,
  (CASE WHEN TYPEOF(((t_0_Values.a) * (t_0_Values.a)) + ((t_0_Values.b) * (t_0_Values.b))) = 'real' AND TYPEOF(t_0_Values.a) = 'integer' AND TYPEOF(t_0_Values.a) = 'integer' AND TYPEOF(t_0_Values.b) = 'integer' AND TYPEOF(t_0_Values.b) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((t_0_Values.a) * (t_0_Values.a)) + ((t_0_Values.b) * (t_0_Values.b)) END) AS result
FROM
  t_2_Values AS t_0_Values ORDER BY a NULLS LAST;