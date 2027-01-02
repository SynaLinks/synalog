-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_3_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_L_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        1 AS n,
        0 AS d,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        E.b AS n,
        ((0) + (1)) AS d,
        ((0) + (1)) AS synalog_step
      FROM
        t_3_E AS E
      WHERE
        (0 < 10) AND
        (1 = 0) AND
        (E.a = 1)
     UNION ALL
    
      SELECT
        t_5_E.b AS n,
        ((((0) + (1))) + (1)) AS d,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_3_E AS t_7_E, t_3_E AS t_5_E
      WHERE
        (((0) + (1)) < 10) AND
        (0 < 10) AND
        (1 = 0) AND
        (t_5_E.a = t_7_E.b) AND
        (t_7_E.a = 1)
     UNION ALL
    
      SELECT
        t_10_E.b AS n,
        ((((((0) + (1))) + (1))) + (1)) AS d,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_3_E AS t_14_E, t_3_E AS t_12_E, t_3_E AS t_10_E
      WHERE
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 10) AND
        (0 < 10) AND
        (1 = 0) AND
        (t_10_E.a = t_12_E.b) AND
        (t_12_E.a = t_14_E.b) AND
        (t_14_E.a = 1)
     UNION ALL
    
      SELECT
        t_17_E.b AS n,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS d,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_3_E AS t_23_E, t_3_E AS t_21_E, t_3_E AS t_19_E, t_3_E AS t_17_E
      WHERE
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 10) AND
        (0 < 10) AND
        (1 = 0) AND
        (t_17_E.a = t_19_E.b) AND
        (t_19_E.a = t_21_E.b) AND
        (t_21_E.a = t_23_E.b) AND
        (t_23_E.a = 1)
     UNION ALL
    
      SELECT
        t_26_E.b AS n,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS d,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_3_E AS t_34_E, t_3_E AS t_32_E, t_3_E AS t_30_E, t_3_E AS t_28_E, t_3_E AS t_26_E
      WHERE
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 10) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 10) AND
        (0 < 10) AND
        (1 = 0) AND
        (t_26_E.a = t_28_E.b) AND
        (t_28_E.a = t_30_E.b) AND
        (t_30_E.a = t_32_E.b) AND
        (t_32_E.a = t_34_E.b) AND
        (t_34_E.a = 1)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_37_E.b AS n,
  ((t_36_L_RecursiveCte.d) + (1)) AS d,
  ((t_36_L_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_1_L_RecursiveCte AS t_36_L_RecursiveCte, t_3_E AS t_37_E
WHERE
  (t_36_L_RecursiveCte.synalog_step < 10) AND
  (t_37_E.a = t_36_L_RecursiveCte.n)),
t_0_L AS (SELECT
  L_RecursiveCte.n AS n,
  L_RecursiveCte.d AS d
FROM
  t_1_L_RecursiveCte AS L_RecursiveCte
GROUP BY L_RecursiveCte.n, L_RecursiveCte.d)
SELECT
  MAX(L.d) AS m
FROM
  t_0_L AS L;