-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_C AS (SELECT
  ARRAY_AGG(DISTINCT x_3 ORDER BY x_3) AS s
FROM
  UNNEST((CASE WHEN 'a b a' = '' THEN ARRAY[''] ELSE STRING_TO_ARRAY('a b a', ' ') END)) as x_3)
SELECT
  CARDINALITY(C.s) AS n
FROM
  t_0_C AS C;