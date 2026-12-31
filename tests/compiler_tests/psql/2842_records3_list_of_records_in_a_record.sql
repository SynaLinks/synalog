-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord4731752025327218895' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord4731752025327218895 as ("v" numeric); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord15294245037266734789' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord15294245037266734789 as ("name" text, "xs" synalog_home.synalogrecord4731752025327218895[]); end if; END $$;
WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      ROW('a', ARRAY[ROW(1)::synalog_home.synalogrecord4731752025327218895, ROW(2)::synalog_home.synalogrecord4731752025327218895])::synalog_home.synalogrecord15294245037266734789 AS r
   UNION ALL
  
    SELECT
      ROW('b', ARRAY[ROW(5)::synalog_home.synalogrecord4731752025327218895])::synalog_home.synalogrecord15294245037266734789 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (t_0_R.r).name AS name,
  (x_1).v AS v
FROM
  t_1_R AS t_0_R, LATERAL (SELECT UNNEST((t_0_R.r).xs) AS x_1) AS pushkin_x_1 ORDER BY name, v;