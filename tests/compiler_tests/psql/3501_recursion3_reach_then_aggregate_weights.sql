-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b,
      1 AS w
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      1 AS b,
      3 AS w
   UNION ALL
  
    SELECT
      4 AS a,
      5 AS b,
      10 AS w
  
) AS UNUSED_TABLE_NAME  ),
t_3_R_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        1 AS x,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        t_4_E.b AS x,
        ((0) + (1)) AS synalog_step
      FROM
        t_1_E AS t_4_E
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_4_E.a = 1)
     UNION ALL
    
      SELECT
        t_7_E.b AS x,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_1_E AS t_9_E, t_1_E AS t_7_E
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_7_E.a = t_9_E.b) AND
        (t_9_E.a = 1)
     UNION ALL
    
      SELECT
        t_12_E.b AS x,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_1_E AS t_16_E, t_1_E AS t_14_E, t_1_E AS t_12_E
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_12_E.a = t_14_E.b) AND
        (t_14_E.a = t_16_E.b) AND
        (t_16_E.a = 1)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_19_E.b AS x,
  ((t_18_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_3_R_RecursiveCte AS t_18_R_RecursiveCte, t_1_E AS t_19_E
WHERE
  (t_18_R_RecursiveCte.synalog_step < 5000) AND
  (t_19_E.a = t_18_R_RecursiveCte.x)),
t_2_R AS (SELECT
  R_RecursiveCte.x AS x
FROM
  t_3_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x)
SELECT
  SUM(E.w) AS t
FROM
  t_1_E AS E, t_2_R AS R, t_2_R AS t_0_R
WHERE
  (R.x = E.a) AND
  (t_0_R.x = E.b);