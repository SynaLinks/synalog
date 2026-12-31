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
      CAST(null AS text) AS s
   UNION ALL
  
    SELECT
      2 AS k,
      'ab' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  UPPER(V.s) AS a,
  LENGTH(V.s) AS b,
  SUBSTR(V.s, 1, 1) AS c
FROM
  t_0_V AS V ORDER BY k;