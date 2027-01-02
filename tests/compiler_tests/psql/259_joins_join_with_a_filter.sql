-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_B AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'a' AS v
   UNION ALL
  
    SELECT
      2 AS id,
      'b' AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  B.id AS id,
  B.v AS v
FROM
  t_0_B AS B, UNNEST(ARRAY[1, 2]) as x_6
WHERE
  (B.id > 1) AND
  (x_6 = B.id);