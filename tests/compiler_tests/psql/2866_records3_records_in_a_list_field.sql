-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord1627638053154733253' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord1627638053154733253 as ("n" text); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord10484862740030479295' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord10484862740030479295 as ("items" synalog_home.synalogrecord1627638053154733253[], "name" text); end if; END $$;
WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      ROW(ARRAY[ROW('p')::synalog_home.synalogrecord1627638053154733253, ROW('q')::synalog_home.synalogrecord1627638053154733253], 'a')::synalog_home.synalogrecord10484862740030479295 AS r
   UNION ALL
  
    SELECT
      ROW(ARRAY[ROW('r')::synalog_home.synalogrecord1627638053154733253], 'b')::synalog_home.synalogrecord10484862740030479295 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (T.r).name AS name,
  (x_1).n AS item
FROM
  t_0_T AS T, LATERAL (SELECT UNNEST((T.r).items) AS x_1) AS pushkin_x_1 ORDER BY name, item;