-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_2_S_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        98765 AS rest,
        0 AS sum,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS rest,
        ((0) + ((MOD(CAST(98765 AS numeric), NULLIF(CAST(10 AS numeric), 0))))) AS sum,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS rest,
        ((((0) + ((MOD(CAST(98765 AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0))))) AS sum,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((0) + (1)) < 10) AND
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS rest,
        ((((((0) + ((MOD(CAST(98765 AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0))))) AS sum,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((((0) + (1))) + (1)) < 10) AND
        (CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((0) + (1)) < 10) AND
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS rest,
        ((((((((0) + ((MOD(CAST(98765 AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0))))) AS sum,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((((0) + (1))) + (1)) < 10) AND
        (CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((0) + (1)) < 10) AND
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS rest,
        ((((((((((0) + ((MOD(CAST(98765 AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0)))))) + ((MOD(CAST(CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(CAST(10 AS numeric), 0))))) AS sum,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 10) AND
        (CAST(DIV(CAST(CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (CAST(DIV(CAST(CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((((0) + (1))) + (1)) < 10) AND
        (CAST(DIV(CAST(98765 AS numeric), NULLIF(10, 0)) AS BIGINT) > 0) AND
        (((0) + (1)) < 10) AND
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  CAST(DIV(CAST(t_22_S_RecursiveCte.rest AS numeric), NULLIF(10, 0)) AS BIGINT) AS rest,
  ((t_22_S_RecursiveCte.sum) + ((MOD(CAST(t_22_S_RecursiveCte.rest AS numeric), NULLIF(CAST(10 AS numeric), 0))))) AS sum,
  ((t_22_S_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_2_S_RecursiveCte AS t_22_S_RecursiveCte
WHERE
  (t_22_S_RecursiveCte.rest > 0) AND
  (t_22_S_RecursiveCte.synalog_step < 10)),
t_1_S AS (SELECT
  S_RecursiveCte.rest AS rest,
  S_RecursiveCte.sum AS sum
FROM
  t_2_S_RecursiveCte AS S_RecursiveCte
GROUP BY S_RecursiveCte.rest, S_RecursiveCte.sum)
SELECT
  t_0_S.sum AS s
FROM
  t_1_S AS t_0_S
WHERE
  (t_0_S.rest = 0);