-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  x_7 AS a,
  x_9 AS b,
  x_11 AS c
FROM
  UNNEST(ARRAY[1, 2, 3]) as x_11, UNNEST(ARRAY[1, 2, 3]) as x_7, UNNEST(ARRAY[1, 2, 3]) as x_9
WHERE
  (x_7 < x_9) AND
  (x_9 < x_11);