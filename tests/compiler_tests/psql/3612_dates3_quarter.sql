-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      '2024-01-01' AS d
   UNION ALL
  
    SELECT
      2 AS id,
      '2024-02-28' AS d
   UNION ALL
  
    SELECT
      3 AS id,
      '2024-02-29' AS d
   UNION ALL
  
    SELECT
      4 AS id,
      '2023-03-01' AS d
   UNION ALL
  
    SELECT
      5 AS id,
      '2000-12-31' AS d
   UNION ALL
  
    SELECT
      6 AS id,
      '1999-07-15' AS d
   UNION ALL
  
    SELECT
      7 AS id,
      '2026-10-06' AS d
   UNION ALL
  
    SELECT
      8 AS id,
      '1970-01-01' AS d
   UNION ALL
  
    SELECT
      9 AS id,
      '2100-02-28' AS d
   UNION ALL
  
    SELECT
      10 AS id,
      '2004-08-09' AS d
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.id AS id,
  ((CAST((CASE WHEN ((((CAST(ROUND(CAST(SUBSTR(V.d, 6, 2) AS numeric)) AS BIGINT)) - (1))) < 0) <> ((3) < 0) THEN CEIL(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 6, 2) AS numeric)) AS BIGINT)) - (1)) AS double precision) / NULLIF(3, 0)) ELSE FLOOR(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 6, 2) AS numeric)) AS BIGINT)) - (1)) AS double precision) / NULLIF(3, 0)) END) AS BIGINT)) + (1)) AS q
FROM
  t_0_V AS V ORDER BY id;