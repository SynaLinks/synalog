-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_0_T_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        1 AS n,
        1 AS t,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((1) + (1)) AS n,
        ((((1) + (1))) + (1)) AS t,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((1) + (1))) + (1)) AS n,
        ((((((((1) + (1))) + (1))) + (((1) + (1))))) + (1)) AS t,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((1) + (1)) < 6) AND
        (((0) + (1)) < 5000) AND
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((1) + (1))) + (1))) + (1)) AS n,
        ((((((((((((1) + (1))) + (1))) + (((1) + (1))))) + (1))) + (((((1) + (1))) + (1))))) + (1)) AS t,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((1) + (1))) + (1)) < 6) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((1) + (1)) < 6) AND
        (((0) + (1)) < 5000) AND
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((1) + (1))) + (1))) + (1))) + (1)) AS n,
        ((((((((((((((((1) + (1))) + (1))) + (((1) + (1))))) + (1))) + (((((1) + (1))) + (1))))) + (1))) + (((((((1) + (1))) + (1))) + (1))))) + (1)) AS t,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((1) + (1))) + (1))) + (1)) < 6) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((1) + (1))) + (1)) < 6) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((1) + (1)) < 6) AND
        (((0) + (1)) < 5000) AND
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((((1) + (1))) + (1))) + (1))) + (1))) + (1)) AS n,
        ((((((((((((((((((((1) + (1))) + (1))) + (((1) + (1))))) + (1))) + (((((1) + (1))) + (1))))) + (1))) + (((((((1) + (1))) + (1))) + (1))))) + (1))) + (((((((((1) + (1))) + (1))) + (1))) + (1))))) + (1)) AS t,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((((1) + (1))) + (1))) + (1))) + (1)) < 6) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5000) AND
        (((((((1) + (1))) + (1))) + (1)) < 6) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((1) + (1))) + (1)) < 6) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((1) + (1)) < 6) AND
        (((0) + (1)) < 5000) AND
        (1 < 6) AND
        (0 < 5000) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_20_T_RecursiveCte.n) + (1)) AS n,
  ((((t_20_T_RecursiveCte.t) + (t_20_T_RecursiveCte.n))) + (1)) AS t,
  ((t_20_T_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_T_RecursiveCte AS t_20_T_RecursiveCte
WHERE
  (t_20_T_RecursiveCte.n < 6) AND
  (t_20_T_RecursiveCte.synalog_step < 5000))
SELECT
  T_RecursiveCte.n AS n,
  T_RecursiveCte.t AS t
FROM
  t_0_T_RecursiveCte AS T_RecursiveCte
GROUP BY T_RecursiveCte.n, T_RecursiveCte.t ORDER BY n;