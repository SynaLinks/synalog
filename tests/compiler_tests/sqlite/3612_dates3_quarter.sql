-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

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
  (SELECT (CASE WHEN TYPEOF((synalog_o0) + (1)) = 'real' AND TYPEOF(synalog_o0) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (synalog_o0) + (1) END) FROM (SELECT CAST((CASE WHEN (((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 6, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1) END)) < 0) <> ((3) < 0) THEN CEIL(CAST((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 6, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1) END) AS REAL) / NULLIF(3, 0)) ELSE FLOOR(CAST((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 6, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1) END) AS REAL) / NULLIF(3, 0)) END) AS INTEGER) AS synalog_o0)) AS q
FROM
  t_0_V AS V ORDER BY id NULLS LAST;