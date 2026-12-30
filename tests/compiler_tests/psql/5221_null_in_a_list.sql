-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_Value AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      1 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      2 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      ((null) + (1)) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Value.id AS id,
  Value.x AS x,
  CASE WHEN (Value.x = ANY(ARRAY_REMOVE(ARRAY[2, null], null))) THEN 1 ELSE 0 END AS found,
  CASE WHEN NOT (Value.x = ANY(ARRAY_REMOVE(ARRAY[2, null], null))) THEN 1 ELSE 0 END AS missing
FROM
  t_0_Value AS Value ORDER BY id;