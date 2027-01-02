-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DROP TABLE IF EXISTS synalog_home.P;
CREATE TABLE synalog_home.P AS WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      5 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      CAST(null AS numeric) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ARRAY_AGG(DISTINCT T.x ORDER BY T.x) AS "some",
  ARRAY_AGG(DISTINCT T.i ORDER BY T.i) AS "all"
FROM
  t_0_T AS T;

-- Interacting with table synalog_home.P

SELECT * FROM (
SELECT
  P."some" AS "some",
  P."all" AS "all",
  ARRAY[1, 2] AS known
FROM
  synalog_home.P AS P
) AS UNUSED_TABLE_NAME ORDER BY ("some" IS NOT DISTINCT FROM NULL) ASC, "some" ASC;