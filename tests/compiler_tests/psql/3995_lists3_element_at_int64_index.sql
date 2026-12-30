-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  (ARRAY[10, 20, 30])[CAST(ROUND(CAST('1' AS numeric)) AS BIGINT) + 1] AS e,
  (ARRAY['a', 'b'])[CAST(ROUND(CAST(CAST(1.0 AS double precision) AS numeric)) AS BIGINT) + 1] AS f,
  (ARRAY[1])[CAST(5 AS BIGINT) + 1] AS g;