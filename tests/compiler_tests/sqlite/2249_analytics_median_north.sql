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
t_5_N AS (SELECT
  SUM(1) AS n
FROM
  t_4_S AS t_7_S
WHERE
  (t_7_S.r = 'north')),
t_9_Before_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_12_S.d AS d,
      t_13_S.d AS e
    FROM
      t_4_S AS t_12_S, t_4_S AS t_13_S
    WHERE
      (t_13_S.v < t_12_S.v) AND
      (t_12_S.r = 'north') AND
      (t_13_S.r = 'north')
   UNION ALL
  
    SELECT
      t_16_S.d AS d,
      t_17_S.d AS e
    FROM
      t_4_S AS t_16_S, t_4_S AS t_17_S
    WHERE
      (t_17_S.d < t_16_S.d) AND
      (t_17_S.v = t_16_S.v) AND
      (t_16_S.r = 'north') AND
      (t_17_S.r = 'north')
  
) AS UNUSED_TABLE_NAME  ),
t_8_Before AS (SELECT
  Before_MultBodyAggAux.d AS d,
  Before_MultBodyAggAux.e AS e
FROM
  t_9_Before_MultBodyAggAux AS Before_MultBodyAggAux
GROUP BY Before_MultBodyAggAux.d, Before_MultBodyAggAux.e),
t_0_Mid AS (SELECT * FROM (
  
    SELECT
      S.v AS v
    FROM
      t_4_S AS S, t_5_N AS t_2_N
    WHERE
      ((CASE WHEN TYPEOF(((2) * (COALESCE((SELECT
        SUM(MagicalEntangle(1, x_24.value)) AS synalog_value
      FROM
        t_8_Before AS Before, JSON_EACH(JSON_ARRAY(0)) as x_24
      WHERE
        (Before.d = S.d)), 0))) + (1)) = 'real' AND TYPEOF(COALESCE((SELECT
        SUM(MagicalEntangle(1, x_24.value)) AS synalog_value
      FROM
        t_8_Before AS Before, JSON_EACH(JSON_ARRAY(0)) as x_24
      WHERE
        (Before.d = S.d)), 0)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((2) * (COALESCE((SELECT
        SUM(MagicalEntangle(1, x_24.value)) AS synalog_value
      FROM
        t_8_Before AS Before, JSON_EACH(JSON_ARRAY(0)) as x_24
      WHERE
        (Before.d = S.d)), 0))) + (1) END) = t_2_N.n) AND
      (S.r = 'north')
   UNION ALL
  
    SELECT
      t_21_S.v AS v
    FROM
      t_4_S AS t_21_S, t_5_N AS t_19_N
    WHERE
      ((CASE WHEN TYPEOF((2) * (COALESCE((SELECT
        SUM(MagicalEntangle(1, x_84.value)) AS synalog_value
      FROM
        t_8_Before AS t_24_Before, JSON_EACH(JSON_ARRAY(0)) as x_84
      WHERE
        (t_24_Before.d = t_21_S.d)), 0))) = 'real' AND TYPEOF(COALESCE((SELECT
        SUM(MagicalEntangle(1, x_84.value)) AS synalog_value
      FROM
        t_8_Before AS t_24_Before, JSON_EACH(JSON_ARRAY(0)) as x_84
      WHERE
        (t_24_Before.d = t_21_S.d)), 0)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (2) * (COALESCE((SELECT
        SUM(MagicalEntangle(1, x_84.value)) AS synalog_value
      FROM
        t_8_Before AS t_24_Before, JSON_EACH(JSON_ARRAY(0)) as x_84
      WHERE
        (t_24_Before.d = t_21_S.d)), 0)) END) = t_19_N.n) AND
      (t_21_S.r = 'north')
   UNION ALL
  
    SELECT
      t_37_S.v AS v
    FROM
      t_4_S AS t_37_S, t_5_N AS t_35_N
    WHERE
      ((CASE WHEN TYPEOF(((2) * (COALESCE((SELECT
        SUM(MagicalEntangle(1, x_138.value)) AS synalog_value
      FROM
        t_8_Before AS t_38_Before, JSON_EACH(JSON_ARRAY(0)) as x_138
      WHERE
        (t_38_Before.d = t_37_S.d)), 0))) + (2)) = 'real' AND TYPEOF(COALESCE((SELECT
        SUM(MagicalEntangle(1, x_138.value)) AS synalog_value
      FROM
        t_8_Before AS t_38_Before, JSON_EACH(JSON_ARRAY(0)) as x_138
      WHERE
        (t_38_Before.d = t_37_S.d)), 0)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((2) * (COALESCE((SELECT
        SUM(MagicalEntangle(1, x_138.value)) AS synalog_value
      FROM
        t_8_Before AS t_38_Before, JSON_EACH(JSON_ARRAY(0)) as x_138
      WHERE
        (t_38_Before.d = t_37_S.d)), 0))) + (2) END) = t_35_N.n) AND
      (t_37_S.r = 'north')
  
) AS UNUSED_TABLE_NAME  )
SELECT
  AVG(Mid.v) AS m
FROM
  t_0_Mid AS Mid;