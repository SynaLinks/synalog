-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  (MOD(CAST(7 AS numeric), NULLIF(CAST(3 AS numeric), 0))) AS a,
  (MOD(CAST(9 AS numeric), NULLIF(CAST(3 AS numeric), 0))) AS b,
  (MOD(CAST(2 AS numeric), NULLIF(CAST(5 AS numeric), 0))) AS c;