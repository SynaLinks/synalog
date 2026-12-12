-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_5_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      10 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      4 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      5 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      CAST(null AS numeric) AS x
   UNION ALL
  
    SELECT
      'd' AS g,
      CAST(null AS numeric) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  PERCENTILE_CONT(0) WITHIN GROUP (ORDER BY V.x) AS low,
  PERCENTILE_CONT(CAST(0.25 AS double precision)) WITHIN GROUP (ORDER BY V.x) AS p25,
  PERCENTILE_CONT(CAST(0.5 AS double precision)) WITHIN GROUP (ORDER BY V.x) AS half,
  PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY V.x) AS median,
  PERCENTILE_CONT(CAST(0.9 AS double precision)) WITHIN GROUP (ORDER BY V.x) AS p90,
  PERCENTILE_CONT(1) WITHIN GROUP (ORDER BY V.x) AS high
FROM
  t_5_V AS V
GROUP BY V.g;