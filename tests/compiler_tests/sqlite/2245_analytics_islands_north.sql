-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_S AS (SELECT * FROM (
  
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
t_3_D AS (SELECT
  S.d AS d
FROM
  t_4_S AS S
WHERE
  (S.r = 'north')
GROUP BY S.d)
SELECT
  t_1_D.d AS first,
  MIN(t_2_D.d) AS last
FROM
  t_3_D AS t_1_D, t_3_D AS t_2_D
WHERE
  (t_2_D.d >= t_1_D.d) AND
  ((SELECT
    MIN(MagicalEntangle(1, x_15.value)) AS synalog_value
  FROM
    t_3_D AS t_6_D, JSON_EACH(JSON_ARRAY(0)) as x_15
  WHERE
    (t_6_D.d = (CASE WHEN TYPEOF((t_1_D.d) - (1)) = 'real' AND TYPEOF(t_1_D.d) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_1_D.d) - (1) END))) IS NULL) AND
  ((SELECT
    MIN(MagicalEntangle(1, x_18.value)) AS synalog_value
  FROM
    t_3_D AS t_7_D, JSON_EACH(JSON_ARRAY(0)) as x_18
  WHERE
    (t_7_D.d = (CASE WHEN TYPEOF((t_2_D.d) + (1)) = 'real' AND TYPEOF(t_2_D.d) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_D.d) + (1) END))) IS NULL)
GROUP BY t_1_D.d ORDER BY first NULLS LAST, last NULLS LAST;