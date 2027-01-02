-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      true AS b
   UNION ALL
  
    SELECT
      1 AS k,
      false AS b
   UNION ALL
  
    SELECT
      2 AS k,
      true AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  BOOL_AND(V.b) AS lo,
  BOOL_OR(V.b) AS hi
FROM
  t_0_V AS V
GROUP BY V.k ORDER BY k;