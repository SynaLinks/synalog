-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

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
  ((((((((((((((365) * (((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1970))))) + (((CAST((CASE WHEN ((((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1969))) < 0) <> ((4) < 0) THEN CEIL(CAST(((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1969)) AS DOUBLE) / NULLIF(4, 0)) ELSE FLOOR(CAST(((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1969)) AS DOUBLE) / NULLIF(4, 0)) END) AS BIGINT)) - (CAST((CASE WHEN ((((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1901))) < 0) <> ((100) < 0) THEN CEIL(CAST(((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1901)) AS DOUBLE) / NULLIF(100, 0)) ELSE FLOOR(CAST(((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1901)) AS DOUBLE) / NULLIF(100, 0)) END) AS BIGINT)))))) + (CAST((CASE WHEN ((((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1601))) < 0) <> ((400) < 0) THEN CEIL(CAST(((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1601)) AS DOUBLE) / NULLIF(400, 0)) ELSE FLOOR(CAST(((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) - (1601)) AS DOUBLE) / NULLIF(400, 0)) END) AS BIGINT)))) + (CASE WHEN ((CAST(SUBSTR(t_0_V.d, 6, 2) AS BIGINT) > 2) AND (((((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) % NULLIF(4, 0)) = 0) AND (((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) % NULLIF(100, 0)) != 0)) OR (((CAST(SUBSTR(t_0_V.d, 1, 4) AS BIGINT)) % NULLIF(400, 0)) = 0))) THEN 1 ELSE 0 END))) + ((CASE WHEN ((CAST(SUBSTR(t_0_V.d, 6, 2) AS BIGINT)) - (1)) < 0 THEN NULL ELSE array_extract([0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334], CAST(((CAST(SUBSTR(t_0_V.d, 6, 2) AS BIGINT)) - (1)) + 1 AS BIGINT)) END)))) + (((CAST(SUBSTR(t_0_V.d, 9, 2) AS BIGINT)) - (1))))) - (((((((((((((365) * (((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1970))))) + (((CAST((CASE WHEN ((((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1969))) < 0) <> ((4) < 0) THEN CEIL(CAST(((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1969)) AS DOUBLE) / NULLIF(4, 0)) ELSE FLOOR(CAST(((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1969)) AS DOUBLE) / NULLIF(4, 0)) END) AS BIGINT)) - (CAST((CASE WHEN ((((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1901))) < 0) <> ((100) < 0) THEN CEIL(CAST(((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1901)) AS DOUBLE) / NULLIF(100, 0)) ELSE FLOOR(CAST(((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1901)) AS DOUBLE) / NULLIF(100, 0)) END) AS BIGINT)))))) + (CAST((CASE WHEN ((((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1601))) < 0) <> ((400) < 0) THEN CEIL(CAST(((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1601)) AS DOUBLE) / NULLIF(400, 0)) ELSE FLOOR(CAST(((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) - (1601)) AS DOUBLE) / NULLIF(400, 0)) END) AS BIGINT)))) + (CASE WHEN ((CAST(SUBSTR(V.d, 6, 2) AS BIGINT) > 2) AND (((((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) % NULLIF(4, 0)) = 0) AND (((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) % NULLIF(100, 0)) != 0)) OR (((CAST(SUBSTR(V.d, 1, 4) AS BIGINT)) % NULLIF(400, 0)) = 0))) THEN 1 ELSE 0 END))) + ((CASE WHEN ((CAST(SUBSTR(V.d, 6, 2) AS BIGINT)) - (1)) < 0 THEN NULL ELSE array_extract([0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334], CAST(((CAST(SUBSTR(V.d, 6, 2) AS BIGINT)) - (1)) + 1 AS BIGINT)) END)))) + (((CAST(SUBSTR(V.d, 9, 2) AS BIGINT)) - (1)))))) AS n
FROM
  t_7_V AS V, t_7_V AS t_0_V
WHERE
  (V.id = 8) AND
  (t_0_V.id = 7);