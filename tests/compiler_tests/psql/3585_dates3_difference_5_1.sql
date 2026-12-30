-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_7_V AS (SELECT * FROM (
  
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
  ((((((((((((((365) * (((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1970))))) + (((CAST((CASE WHEN ((((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1969))) < 0) <> ((4) < 0) THEN CEIL(CAST(((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1969)) AS double precision) / NULLIF(4, 0)) ELSE FLOOR(CAST(((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1969)) AS double precision) / NULLIF(4, 0)) END) AS BIGINT)) - (CAST((CASE WHEN ((((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1901))) < 0) <> ((100) < 0) THEN CEIL(CAST(((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1901)) AS double precision) / NULLIF(100, 0)) ELSE FLOOR(CAST(((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1901)) AS double precision) / NULLIF(100, 0)) END) AS BIGINT)))))) + (CAST((CASE WHEN ((((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1601))) < 0) <> ((400) < 0) THEN CEIL(CAST(((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1601)) AS double precision) / NULLIF(400, 0)) ELSE FLOOR(CAST(((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT)) - (1601)) AS double precision) / NULLIF(400, 0)) END) AS BIGINT)))) + (CASE WHEN ((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 6, 2) AS numeric)) AS BIGINT) > 2) AND ((((MOD(CAST(CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT) AS numeric), NULLIF(CAST(4 AS numeric), 0))) = 0) AND ((MOD(CAST(CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT) AS numeric), NULLIF(CAST(100 AS numeric), 0))) != 0)) OR ((MOD(CAST(CAST(ROUND(CAST(SUBSTR(t_0_V.d, 1, 4) AS numeric)) AS BIGINT) AS numeric), NULLIF(CAST(400 AS numeric), 0))) = 0))) THEN 1 ELSE 0 END))) + ((ARRAY[0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334])[((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 6, 2) AS numeric)) AS BIGINT)) - (1)) + 1]))) + (((CAST(ROUND(CAST(SUBSTR(t_0_V.d, 9, 2) AS numeric)) AS BIGINT)) - (1))))) - (((((((((((((365) * (((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1970))))) + (((CAST((CASE WHEN ((((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1969))) < 0) <> ((4) < 0) THEN CEIL(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1969)) AS double precision) / NULLIF(4, 0)) ELSE FLOOR(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1969)) AS double precision) / NULLIF(4, 0)) END) AS BIGINT)) - (CAST((CASE WHEN ((((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1901))) < 0) <> ((100) < 0) THEN CEIL(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1901)) AS double precision) / NULLIF(100, 0)) ELSE FLOOR(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1901)) AS double precision) / NULLIF(100, 0)) END) AS BIGINT)))))) + (CAST((CASE WHEN ((((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1601))) < 0) <> ((400) < 0) THEN CEIL(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1601)) AS double precision) / NULLIF(400, 0)) ELSE FLOOR(CAST(((CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT)) - (1601)) AS double precision) / NULLIF(400, 0)) END) AS BIGINT)))) + (CASE WHEN ((CAST(ROUND(CAST(SUBSTR(V.d, 6, 2) AS numeric)) AS BIGINT) > 2) AND ((((MOD(CAST(CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT) AS numeric), NULLIF(CAST(4 AS numeric), 0))) = 0) AND ((MOD(CAST(CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT) AS numeric), NULLIF(CAST(100 AS numeric), 0))) != 0)) OR ((MOD(CAST(CAST(ROUND(CAST(SUBSTR(V.d, 1, 4) AS numeric)) AS BIGINT) AS numeric), NULLIF(CAST(400 AS numeric), 0))) = 0))) THEN 1 ELSE 0 END))) + ((ARRAY[0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334])[((CAST(ROUND(CAST(SUBSTR(V.d, 6, 2) AS numeric)) AS BIGINT)) - (1)) + 1]))) + (((CAST(ROUND(CAST(SUBSTR(V.d, 9, 2) AS numeric)) AS BIGINT)) - (1)))))) AS n
FROM
  t_7_V AS V, t_7_V AS t_0_V
WHERE
  (V.id = 5) AND
  (t_0_V.id = 1);