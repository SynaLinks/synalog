-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_Words AS (SELECT * FROM (
  
    SELECT
      'apple' AS word
   UNION ALL
  
    SELECT
      'banana' AS word
   UNION ALL
  
    SELECT
      'cherry' AS word
  
) AS UNUSED_TABLE_NAME  )
SELECT
  CAST((SELECT
  MAX((CASE WHEN x_6 = 0 THEN Words.word ELSE NULL END)) AS synalog_value
FROM
  t_0_Words AS Words, UNNEST(ARRAY[0]) as x_6) AS text) AS longest ORDER BY longest;