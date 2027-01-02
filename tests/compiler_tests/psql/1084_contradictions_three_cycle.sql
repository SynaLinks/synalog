-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  x_5 AS a
FROM
  UNNEST(ARRAY[1, 2]) as x_5, UNNEST(ARRAY[1, 2]) as x_7, UNNEST(ARRAY[1, 2]) as x_9
WHERE
  (x_5 < x_7) AND
  (x_7 < x_9) AND
  (x_9 < x_5);