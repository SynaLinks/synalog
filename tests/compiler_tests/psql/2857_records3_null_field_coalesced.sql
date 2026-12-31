-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord3161975746234935019' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord3161975746234935019 as ("a" text, "b" numeric); end if; END $$;
WITH t_0_N AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ROW('x', 1)::synalog_home.synalogrecord3161975746234935019 AS r
   UNION ALL
  
    SELECT
      2 AS k,
      ROW(null, 2)::synalog_home.synalogrecord3161975746234935019 AS r
   UNION ALL
  
    SELECT
      3 AS k,
      ROW('z', null)::synalog_home.synalogrecord3161975746234935019 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  N.k AS k,
  COALESCE((N.r).b, 0) AS b
FROM
  t_0_N AS N ORDER BY k;