-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord18303469541312490344' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord18303469541312490344 as ("n" text, "v" numeric); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord16314134696335372676' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord16314134696335372676 as ("a" synalog_home.synalogrecord18303469541312490344); end if; END $$;
SELECT
  ((x_1).a).n AS n,
  ((x_1).a).v AS v
FROM
  LATERAL (SELECT UNNEST(ARRAY[ROW(ROW('p', 1)::synalog_home.synalogrecord18303469541312490344)::synalog_home.synalogrecord16314134696335372676, ROW(ROW('q', 2)::synalog_home.synalogrecord18303469541312490344)::synalog_home.synalogrecord16314134696335372676]) AS x_1) AS pushkin_x_1 ORDER BY n;