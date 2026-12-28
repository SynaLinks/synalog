-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_1_Child AS (SELECT * FROM (
  
    SELECT
      'root' AS p,
      'a' AS c
   UNION ALL
  
    SELECT
      'a' AS p,
      'b' AS c
   UNION ALL
  
    SELECT
      'b' AS p,
      'c' AS c
   UNION ALL
  
    SELECT
      'a' AS p,
      'd' AS c
  
) AS UNUSED_TABLE_NAME  ),
t_0_Below_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        Child.c AS n,
        0 AS synalog_step
      FROM
        t_1_Child AS Child
      WHERE
        (Child.p = 'root')
     UNION ALL
    
      SELECT
        t_2_Child.c AS n,
        ((0) + (1)) AS synalog_step
      FROM
        t_1_Child AS t_4_Child, t_1_Child AS t_2_Child
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_4_Child.p = 'root') AND
        (t_2_Child.p = t_4_Child.c)
     UNION ALL
    
      SELECT
        t_6_Child.c AS n,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_1_Child AS t_10_Child, t_1_Child AS t_8_Child, t_1_Child AS t_6_Child
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_6_Child.p = t_8_Child.c) AND
        (t_10_Child.p = 'root') AND
        (t_8_Child.p = t_10_Child.c)
     UNION ALL
    
      SELECT
        t_12_Child.c AS n,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_1_Child AS t_18_Child, t_1_Child AS t_16_Child, t_1_Child AS t_14_Child, t_1_Child AS t_12_Child
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_12_Child.p = t_14_Child.c) AND
        (t_14_Child.p = t_16_Child.c) AND
        (t_18_Child.p = 'root') AND
        (t_16_Child.p = t_18_Child.c)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_20_Child.c AS n,
  ((t_19_Below_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_Below_RecursiveCte AS t_19_Below_RecursiveCte, t_1_Child AS t_20_Child
WHERE
  (t_19_Below_RecursiveCte.synalog_step < 5000) AND
  (t_20_Child.p = t_19_Below_RecursiveCte.n))
SELECT
  Below_RecursiveCte.n AS n
FROM
  t_0_Below_RecursiveCte AS Below_RecursiveCte
GROUP BY Below_RecursiveCte.n ORDER BY n;