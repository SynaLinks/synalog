-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_Total_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      'a' AS k,
      2 AS t
   UNION ALL
  
    SELECT
      'a' AS k,
      3 AS t
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Total_MultBodyAggAux.k AS k,
  SUM(Total_MultBodyAggAux.t) AS t
FROM
  t_0_Total_MultBodyAggAux AS Total_MultBodyAggAux
GROUP BY Total_MultBodyAggAux.k;