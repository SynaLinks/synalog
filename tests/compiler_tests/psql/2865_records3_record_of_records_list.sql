-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord18303469541312490344' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord18303469541312490344 as ("n" text, "v" numeric); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord6348723105968605122' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord6348723105968605122 as ("p" synalog_home.synalogrecord18303469541312490344); end if; END $$;
SELECT
  ((x_1).p).n AS n,
  ((x_1).p).v AS v
FROM
  LATERAL (SELECT UNNEST(ARRAY[ROW(ROW('x', 1)::synalog_home.synalogrecord18303469541312490344)::synalog_home.synalogrecord6348723105968605122, ROW(ROW('y', 2)::synalog_home.synalogrecord18303469541312490344)::synalog_home.synalogrecord6348723105968605122]) AS x_1) AS pushkin_x_1 ORDER BY n;