-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_0_F_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS a,
        1 AS b,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        1 AS a,
        ((0) + (1)) AS b,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((0) + (1)) AS a,
        ((1) + (((0) + (1)))) AS b,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((1) + (((0) + (1)))) AS a,
        ((((0) + (1))) + (((1) + (((0) + (1)))))) AS b,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((0) + (1))) + (((1) + (((0) + (1)))))) AS a,
        ((((1) + (((0) + (1))))) + (((((0) + (1))) + (((1) + (((0) + (1)))))))) AS b,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((0) + (1))) + (((1) + (((0) + (1)))))) < 20) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        x_130 AS a,
        ((((((0) + (1))) + (((1) + (((0) + (1))))))) + (x_130)) AS b,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        UNNEST(ARRAY[((((1) + (((0) + (1))))) + (((((0) + (1))) + (((1) + (((0) + (1))))))))]) as x_130
      WHERE
        (x_130 < 20) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 10) AND
        (((((0) + (1))) + (((1) + (((0) + (1)))))) < 20) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_20_F_RecursiveCte.b AS a,
  ((t_20_F_RecursiveCte.a) + (t_20_F_RecursiveCte.b)) AS b,
  ((t_20_F_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_F_RecursiveCte AS t_20_F_RecursiveCte
WHERE
  (t_20_F_RecursiveCte.b < 20) AND
  (t_20_F_RecursiveCte.synalog_step < 10))
SELECT
  F_RecursiveCte.a AS a,
  F_RecursiveCte.b AS b
FROM
  t_0_F_RecursiveCte AS F_RecursiveCte
GROUP BY F_RecursiveCte.a, F_RecursiveCte.b ORDER BY a, b;