-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord14986968547863547003' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord14986968547863547003 as ("k" numeric, "s" text); end if; END $$;
WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      ROW(1, 'a')::synalog_home.synalogrecord14986968547863547003 AS r
   UNION ALL
  
    SELECT
      ROW(2, 'b')::synalog_home.synalogrecord14986968547863547003 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (V.r).s AS s
FROM
  t_0_V AS V
WHERE
  ((V.r).k > 1);