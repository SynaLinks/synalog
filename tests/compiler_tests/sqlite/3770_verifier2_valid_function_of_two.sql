-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (CASE WHEN TYPEOF((E.a) + (E.b)) = 'real' AND TYPEOF(E.a) = 'integer' AND TYPEOF(E.b) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (E.a) + (E.b) END) AS v
FROM
  t_0_E AS E ORDER BY v NULLS LAST;