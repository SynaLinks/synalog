-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord1061218138678295706' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord1061218138678295706 as ("m" numeric, "xs" numeric[]); end if; END $$;
WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      ROW(CAST(2.0 AS double precision), ARRAY[1, 2])::synalog_home.synalogrecord1061218138678295706 AS r
   UNION ALL
  
    SELECT
      2 AS id,
      ROW(null, CAST('{}' AS numeric[]))::synalog_home.synalogrecord1061218138678295706 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.id AS id,
  CARDINALITY((t_0_R.r).xs) AS n,
  (t_0_R.r).m AS m
FROM
  t_1_R AS t_0_R ORDER BY id;