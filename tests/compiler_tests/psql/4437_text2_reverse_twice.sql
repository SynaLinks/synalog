-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_W AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      'naïve' AS s
   UNION ALL
  
    SELECT
      2 AS k,
      '' AS s
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(null AS text) AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W.k AS k,
  REVERSE(REVERSE(W.s)) AS v,
  REVERSE(W.s) AS r
FROM
  t_0_W AS W ORDER BY k;