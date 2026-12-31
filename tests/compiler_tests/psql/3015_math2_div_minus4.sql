-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      7 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      -7 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      CAST(2.5 AS double precision) AS x
   UNION ALL
  
    SELECT
      4 AS id,
      CAST(-2.5 AS double precision) AS x
   UNION ALL
  
    SELECT
      5 AS id,
      0 AS x
   UNION ALL
  
    SELECT
      6 AS id,
      3 AS x
   UNION ALL
  
    SELECT
      7 AS id,
      CAST(0.125 AS double precision) AS x
   UNION ALL
  
    SELECT
      8 AS id,
      1000000 AS x
   UNION ALL
  
    SELECT
      9 AS id,
      CAST(-0.75 AS double precision) AS x
   UNION ALL
  
    SELECT
      10 AS id,
      CAST(12.345 AS double precision) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.id AS id,
  CAST((CASE WHEN ((t_0_V.x) < 0) <> ((-4) < 0) THEN CEIL(CAST(t_0_V.x AS double precision) / NULLIF(-4, 0)) ELSE FLOOR(CAST(t_0_V.x AS double precision) / NULLIF(-4, 0)) END) AS BIGINT) AS v
FROM
  t_1_V AS t_0_V
WHERE
  (FLOOR(t_0_V.x) = t_0_V.x) ORDER BY id;