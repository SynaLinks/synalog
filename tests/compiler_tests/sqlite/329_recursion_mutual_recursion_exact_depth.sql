-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_6_Even_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      0 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_5_Even_fr1 AS (SELECT
  Even_MultBodyAggAux_f4.x AS x
FROM
  t_6_Even_MultBodyAggAux_f4 AS Even_MultBodyAggAux_f4
GROUP BY Even_MultBodyAggAux_f4.x),
t_4_Odd_fr2 AS (SELECT
  (CASE WHEN TYPEOF((Even_fr1.x) + (1)) = 'real' AND TYPEOF(Even_fr1.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Even_fr1.x) + (1) END) AS x
FROM
  t_5_Even_fr1 AS Even_fr1
GROUP BY (CASE WHEN TYPEOF((Even_fr1.x) + (1)) = 'real' AND TYPEOF(Even_fr1.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Even_fr1.x) + (1) END)),
t_3_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CASE WHEN TYPEOF((Odd_fr2.x) + (1)) = 'real' AND TYPEOF(Odd_fr2.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Odd_fr2.x) + (1) END) AS x
    FROM
      t_4_Odd_fr2 AS Odd_fr2
   UNION ALL
  
    SELECT
      0 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_2_Even_fr3 AS (SELECT
  Even_MultBodyAggAux_f8.x AS x
FROM
  t_3_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY Even_MultBodyAggAux_f8.x),
t_1_Odd_fr4 AS (SELECT
  (CASE WHEN TYPEOF((Even_fr3.x) + (1)) = 'real' AND TYPEOF(Even_fr3.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Even_fr3.x) + (1) END) AS x
FROM
  t_2_Even_fr3 AS Even_fr3
GROUP BY (CASE WHEN TYPEOF((Even_fr3.x) + (1)) = 'real' AND TYPEOF(Even_fr3.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Even_fr3.x) + (1) END)),
t_0_Even_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      (CASE WHEN TYPEOF((Odd_fr4.x) + (1)) = 'real' AND TYPEOF(Odd_fr4.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Odd_fr4.x) + (1) END) AS x
    FROM
      t_1_Odd_fr4 AS Odd_fr4
   UNION ALL
  
    SELECT
      0 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f12.x AS x
FROM
  t_0_Even_MultBodyAggAux_f12 AS Even_MultBodyAggAux_f12
GROUP BY Even_MultBodyAggAux_f12.x ORDER BY x NULLS LAST;