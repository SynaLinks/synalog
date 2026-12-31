-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  (CASE WHEN LENGTH(CAST(CAST(-42 AS BIGINT) AS VARCHAR)) >= 5 THEN CAST(CAST(-42 AS BIGINT) AS VARCHAR) ELSE (CASE WHEN -42 < 0 THEN '-' || LPAD(SUBSTR(CAST(CAST(-42 AS BIGINT) AS VARCHAR), 2), 4, '0') ELSE LPAD(CAST(CAST(-42 AS BIGINT) AS VARCHAR), 5, '0') END) END) AS a,
  CAST(CAST(CAST(3.14159 AS double precision) AS DECIMAL(38, 2)) AS VARCHAR) AS b,
  (CASE WHEN LENGTH('a') >= 3 THEN 'a' ELSE LPAD('a', 3, ' ') END) || '|' || (CASE WHEN LENGTH('b') >= 3 THEN 'b' ELSE RPAD('b', 3, ' ') END) || '|' AS c,
  '100%' AS d,
  CAST(CAST(1234567 AS BIGINT) AS VARCHAR) AS e;