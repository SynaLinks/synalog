-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      'Alice' AS name,
      30 AS age
   UNION ALL
  
    SELECT
      'Bob' AS name,
      25 AS age
   UNION ALL
  
    SELECT
      'Charlie' AS name,
      35 AS age
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.name AS name
FROM
  t_0_Person AS Person ORDER BY name;