-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      ARRAY[to_jsonb(ARRAY[1, 2]), to_jsonb(ARRAY[3])] AS l
   UNION ALL
  
    SELECT
      2 AS i,
      ARRAY[to_jsonb(ARRAY[3]), to_jsonb(ARRAY[1])] AS l
   UNION ALL
  
    SELECT
      3 AS i,
      ARRAY[to_jsonb(ARRAY[7])] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  4 AS j
FROM
  t_1_L AS t_0_L
WHERE
  (t_0_L.l = ARRAY[to_jsonb(ARRAY[1, 2]), to_jsonb(ARRAY[3])]);