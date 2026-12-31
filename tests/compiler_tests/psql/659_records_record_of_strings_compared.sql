-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord18411727047540378482' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord18411727047540378482 as ("k" text, "v" text); end if; END $$;
WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      ROW('a', 'x')::synalog_home.synalogrecord18411727047540378482 AS r
   UNION ALL
  
    SELECT
      ROW('b', 'y')::synalog_home.synalogrecord18411727047540378482 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (t_0_V.r).v AS v
FROM
  t_1_V AS t_0_V
WHERE
  ((t_0_V.r).k = 'b');