-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_S AS (SELECT * FROM (
  
    SELECT
      'north' AS r,
      1 AS d,
      5 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      2 AS d,
      8 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      3 AS d,
      3 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      5 AS d,
      9 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      6 AS d,
      1 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      1 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      2 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      4 AS d,
      2 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      5 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      2 AS d,
      4 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      3 AS d,
      11 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      4 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      5 AS d,
      10 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      7 AS d,
      3 AS v
  
) AS UNUSED_TABLE_NAME  ),
t_0_Val AS (SELECT
  t_1_S.v AS v
FROM
  t_2_S AS t_1_S
WHERE
  (t_1_S.r = 'south')
GROUP BY t_1_S.v)
SELECT
  S.d AS d,
  (CASE WHEN TYPEOF((1) + (COALESCE((SELECT
  SUM(MagicalEntangle(1, x_7.value)) AS synalog_value
FROM
  t_0_Val AS Val, JSON_EACH(JSON_ARRAY(0)) as x_7
WHERE
  (Val.v > S.v)), 0))) = 'real' AND TYPEOF(COALESCE((SELECT
  SUM(MagicalEntangle(1, x_7.value)) AS synalog_value
FROM
  t_0_Val AS Val, JSON_EACH(JSON_ARRAY(0)) as x_7
WHERE
  (Val.v > S.v)), 0)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (1) + (COALESCE((SELECT
  SUM(MagicalEntangle(1, x_7.value)) AS synalog_value
FROM
  t_0_Val AS Val, JSON_EACH(JSON_ARRAY(0)) as x_7
WHERE
  (Val.v > S.v)), 0)) END) AS rank
FROM
  t_2_S AS S
WHERE
  (S.r = 'south') ORDER BY d NULLS LAST, rank NULLS LAST;