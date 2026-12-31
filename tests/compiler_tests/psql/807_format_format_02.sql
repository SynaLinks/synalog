-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  (CASE WHEN LENGTH(CAST(CAST(7 AS BIGINT) AS VARCHAR)) >= 3 THEN CAST(CAST(7 AS BIGINT) AS VARCHAR) ELSE (CASE WHEN 7 < 0 THEN '-' || LPAD(SUBSTR(CAST(CAST(7 AS BIGINT) AS VARCHAR), 2), 2, '0') ELSE LPAD(CAST(CAST(7 AS BIGINT) AS VARCHAR), 3, '0') END) END) AS v;