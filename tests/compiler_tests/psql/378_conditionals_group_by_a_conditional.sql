-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  CASE WHEN (x_2 > 5) THEN 'big' ELSE 'small' END AS size,
  SUM(1) AS n
FROM
  UNNEST(ARRAY[1, 2, 3, 10, 20]) as x_2
GROUP BY CASE WHEN (x_2 > 5) THEN 'big' ELSE 'small' END ORDER BY size;