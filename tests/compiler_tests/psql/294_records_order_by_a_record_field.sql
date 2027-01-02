-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord8137050810109687124' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord8137050810109687124 as ("k" numeric); end if; END $$;
WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      ROW(2)::synalog_home.synalogrecord8137050810109687124 AS r
   UNION ALL
  
    SELECT
      ROW(1)::synalog_home.synalogrecord8137050810109687124 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (t_0_R.r).k AS k
FROM
  t_1_R AS t_0_R ORDER BY k;