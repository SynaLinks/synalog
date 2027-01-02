-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord7601809876318556955' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord7601809876318556955 as ("name" text, "xs" numeric[]); end if; END $$;
WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ROW('a', ARRAY[1, 2, 3])::synalog_home.synalogrecord7601809876318556955 AS r
   UNION ALL
  
    SELECT
      2 AS k,
      ROW('b', ARRAY[4])::synalog_home.synalogrecord7601809876318556955 AS r
   UNION ALL
  
    SELECT
      3 AS k,
      ROW('c', CAST('{}' AS numeric[]))::synalog_home.synalogrecord7601809876318556955 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (S.r).name AS name,
  SUM(x_1) AS t
FROM
  t_0_S AS S, UNNEST((S.r).xs) as x_1
GROUP BY (S.r).name ORDER BY name;