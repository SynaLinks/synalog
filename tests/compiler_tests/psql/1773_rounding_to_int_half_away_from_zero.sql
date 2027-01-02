-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  CAST(ROUND(CAST((CAST(5 AS double precision) / NULLIF(2, 0)) AS numeric)) AS BIGINT) AS a,
  CAST(ROUND(CAST(- (CAST(5 AS double precision) / NULLIF(2, 0)) AS numeric)) AS BIGINT) AS b,
  CAST(ROUND(CAST(CAST(3.7 AS double precision) AS numeric)) AS BIGINT) AS c,
  CAST(ROUND(CAST((CAST(9 AS double precision) / NULLIF(4, 0)) AS numeric)) AS BIGINT) AS d;