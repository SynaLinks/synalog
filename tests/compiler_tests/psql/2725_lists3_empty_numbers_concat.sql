-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY[3, 4] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST('{}' AS numeric[]) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      ARRAY[5] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.k AS k,
  CARDINALITY((SELECT synalog_a || synalog_b FROM (SELECT F.l AS synalog_a, ARRAY[9] AS synalog_b) AS synalog_n WHERE synalog_a IS NOT NULL AND synalog_b IS NOT NULL)) AS n
FROM
  t_0_F AS F ORDER BY k;