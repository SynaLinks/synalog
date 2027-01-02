-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord10303692402198018067' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord10303692402198018067 as ("a" numeric); end if; END $$;
WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      ROW(1)::synalog_home.synalogrecord10303692402198018067 AS r
   UNION ALL
  
    SELECT
      ROW(1)::synalog_home.synalogrecord10303692402198018067 AS r
  
) AS UNUSED_TABLE_NAME  ),
t_0_D AS (SELECT
  V.r AS r
FROM
  t_1_V AS V
GROUP BY V.r)
SELECT
  SUM(1) AS n
FROM
  t_0_D AS D;