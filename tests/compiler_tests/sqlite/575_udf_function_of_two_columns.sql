-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.a AS a,
  V.b AS b,
  (CASE WHEN TYPEOF(((V.a) * (V.a)) + ((V.b) * (V.b))) = 'real' AND TYPEOF(V.a) = 'integer' AND TYPEOF(V.a) = 'integer' AND TYPEOF(V.b) = 'integer' AND TYPEOF(V.b) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((V.a) * (V.a)) + ((V.b) * (V.b)) END) AS s
FROM
  t_0_V AS V ORDER BY a NULLS LAST;