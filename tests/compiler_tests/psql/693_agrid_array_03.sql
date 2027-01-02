-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  CARDINALITY((SELECT synalog_a || synalog_b FROM (SELECT COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 2 - 1) as x), '{}') AS synalog_a, COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 3 - 1) as x), '{}') AS synalog_b) AS synalog_n WHERE synalog_a IS NOT NULL AND synalog_b IS NOT NULL)) AS v;