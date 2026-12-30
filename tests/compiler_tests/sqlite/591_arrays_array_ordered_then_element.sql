-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_5_V AS (SELECT * FROM (
  
    SELECT
      3 AS k,
      'c' AS v
   UNION ALL
  
    SELECT
      1 AS k,
      'a' AS v
   UNION ALL
  
    SELECT
      2 AS k,
      'b' AS v
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  ArgMin(t_2_V.v, t_2_V.k, null) AS l
FROM
  t_5_V AS t_2_V)
SELECT
  (CASE WHEN (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(t_0_L.l)) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(t_0_L.l)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(t_0_L.l)) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(t_0_L.l, '$[' || (CASE WHEN TYPEOF((JSON_ARRAY_LENGTH(t_0_L.l)) - (1)) = 'real' AND TYPEOF(JSON_ARRAY_LENGTH(t_0_L.l)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_ARRAY_LENGTH(t_0_L.l)) - (1) END) || ']') END) AS last
FROM
  t_1_L AS t_0_L;