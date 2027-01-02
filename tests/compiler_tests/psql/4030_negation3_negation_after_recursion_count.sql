-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_2_U AS (SELECT * FROM (
  
    SELECT
      'ann' AS u,
      31 AS age
   UNION ALL
  
    SELECT
      'bob' AS u,
      25 AS age
   UNION ALL
  
    SELECT
      'cid' AS u,
      40 AS age
   UNION ALL
  
    SELECT
      'dee' AS u,
      19 AS age
   UNION ALL
  
    SELECT
      'eve' AS u,
      52 AS age
   UNION ALL
  
    SELECT
      'fay' AS u,
      28 AS age
   UNION ALL
  
    SELECT
      'gus' AS u,
      35 AS age
  
) AS UNUSED_TABLE_NAME  ),
t_5_F AS (SELECT * FROM (
  
    SELECT
      'ann' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'cid' AS b
   UNION ALL
  
    SELECT
      'cid' AS a,
      'dee' AS b
   UNION ALL
  
    SELECT
      'dee' AS a,
      'cid' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'fay' AS a,
      'fay' AS b
   UNION ALL
  
    SELECT
      'ann' AS a,
      'cid' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_4_R_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        F.a AS u,
        F.b AS v,
        0 AS synalog_step
      FROM
        t_5_F AS F
     UNION ALL
    
      SELECT
        t_8_F.a AS u,
        t_6_F.b AS v,
        ((0) + (1)) AS synalog_step
      FROM
        t_5_F AS t_8_F, t_5_F AS t_6_F
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_6_F.a = t_8_F.b)
     UNION ALL
    
      SELECT
        t_14_F.a AS u,
        t_10_F.b AS v,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_5_F AS t_14_F, t_5_F AS t_12_F, t_5_F AS t_10_F
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_10_F.a = t_12_F.b) AND
        (t_12_F.a = t_14_F.b)
     UNION ALL
    
      SELECT
        t_22_F.a AS u,
        t_16_F.b AS v,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_5_F AS t_22_F, t_5_F AS t_20_F, t_5_F AS t_18_F, t_5_F AS t_16_F
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_16_F.a = t_18_F.b) AND
        (t_18_F.a = t_20_F.b) AND
        (t_20_F.a = t_22_F.b)
     UNION ALL
    
      SELECT
        t_32_F.a AS u,
        t_24_F.b AS v,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_5_F AS t_32_F, t_5_F AS t_30_F, t_5_F AS t_28_F, t_5_F AS t_26_F, t_5_F AS t_24_F
      WHERE
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_24_F.a = t_26_F.b) AND
        (t_26_F.a = t_28_F.b) AND
        (t_28_F.a = t_30_F.b) AND
        (t_30_F.a = t_32_F.b)
     UNION ALL
    
      SELECT
        t_44_F.a AS u,
        t_34_F.b AS v,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_5_F AS t_44_F, t_5_F AS t_42_F, t_5_F AS t_40_F, t_5_F AS t_38_F, t_5_F AS t_36_F, t_5_F AS t_34_F
      WHERE
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5000) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_34_F.a = t_36_F.b) AND
        (t_36_F.a = t_38_F.b) AND
        (t_38_F.a = t_40_F.b) AND
        (t_40_F.a = t_42_F.b) AND
        (t_42_F.a = t_44_F.b)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_45_R_RecursiveCte.u AS u,
  t_46_F.b AS v,
  ((t_45_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_4_R_RecursiveCte AS t_45_R_RecursiveCte, t_5_F AS t_46_F
WHERE
  (t_45_R_RecursiveCte.synalog_step < 5000) AND
  (t_46_F.a = t_45_R_RecursiveCte.v)),
t_3_R AS (SELECT
  R_RecursiveCte.u AS u,
  R_RecursiveCte.v AS v
FROM
  t_4_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.u, R_RecursiveCte.v)
SELECT
  t_0_U.u AS u,
  SUM(1) AS n
FROM
  t_2_U AS t_0_U, t_2_U AS t_1_U
WHERE
  (CAST((SELECT
    MIN((CASE WHEN x_6 = 0 THEN 1 ELSE NULL END)) AS synalog_value
  FROM
    t_3_R AS R, UNNEST(ARRAY[0]) as x_6
  WHERE
    (R.u = t_0_U.u) AND
    (R.v = t_1_U.u)) AS numeric) IS NULL)
GROUP BY t_0_U.u ORDER BY u;