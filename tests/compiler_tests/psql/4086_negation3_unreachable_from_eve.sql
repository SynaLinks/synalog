-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_1_U AS (SELECT * FROM (
  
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
t_4_F AS (SELECT * FROM (
  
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
t_3_R_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        F.b AS v,
        0 AS synalog_step
      FROM
        t_4_F AS F
      WHERE
        (F.a = 'eve')
     UNION ALL
    
      SELECT
        t_5_F.b AS v,
        ((0) + (1)) AS synalog_step
      FROM
        t_4_F AS t_7_F, t_4_F AS t_5_F
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_7_F.a = 'eve') AND
        (t_5_F.a = t_7_F.b)
     UNION ALL
    
      SELECT
        t_9_F.b AS v,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_4_F AS t_13_F, t_4_F AS t_11_F, t_4_F AS t_9_F
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_9_F.a = t_11_F.b) AND
        (t_13_F.a = 'eve') AND
        (t_11_F.a = t_13_F.b)
     UNION ALL
    
      SELECT
        t_15_F.b AS v,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_4_F AS t_21_F, t_4_F AS t_19_F, t_4_F AS t_17_F, t_4_F AS t_15_F
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_15_F.a = t_17_F.b) AND
        (t_17_F.a = t_19_F.b) AND
        (t_21_F.a = 'eve') AND
        (t_19_F.a = t_21_F.b)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_23_F.b AS v,
  ((t_22_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_3_R_RecursiveCte AS t_22_R_RecursiveCte, t_4_F AS t_23_F
WHERE
  (t_22_R_RecursiveCte.synalog_step < 5000) AND
  (t_23_F.a = t_22_R_RecursiveCte.v)),
t_2_R AS (SELECT
  R_RecursiveCte.v AS v
FROM
  t_3_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.v)
SELECT
  t_0_U.u AS v
FROM
  t_1_U AS t_0_U
WHERE
  (CAST((SELECT
    MIN((CASE WHEN x_4 = 0 THEN 1 ELSE NULL END)) AS synalog_value
  FROM
    t_2_R AS R, UNNEST(ARRAY[0]) as x_4
  WHERE
    (R.v = t_0_U.u)) AS numeric) IS NULL) ORDER BY v;