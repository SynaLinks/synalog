-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      7 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      -7 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      2.5 AS x
   UNION ALL
  
    SELECT
      4 AS id,
      -2.5 AS x
   UNION ALL
  
    SELECT
      5 AS id,
      0 AS x
   UNION ALL
  
    SELECT
      6 AS id,
      3 AS x
   UNION ALL
  
    SELECT
      7 AS id,
      0.125 AS x
   UNION ALL
  
    SELECT
      8 AS id,
      1000000 AS x
   UNION ALL
  
    SELECT
      9 AS id,
      -0.75 AS x
   UNION ALL
  
    SELECT
      10 AS id,
      12.345 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.id AS a,
  t_0_V.id AS b
FROM
  t_1_V AS V, t_1_V AS t_0_V
WHERE
  (V.id < t_0_V.id) AND
  ((CASE WHEN TYPEOF((V.x) + (t_0_V.x)) = 'real' AND TYPEOF(V.x) = 'integer' AND TYPEOF(t_0_V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (V.x) + (t_0_V.x) END) = 0) ORDER BY a NULLS LAST;