-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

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
  
) AS UNUSED_TABLE_NAME  ),
t_0_S AS (SELECT
  MIN((SELECT (CASE WHEN TYPEOF(((((((365) * ((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1970))) + ((synalog_o3) - (synalog_o4))) + (synalog_o5)) + (CASE WHEN ((SYNALOG_INT64(SUBSTR(V.d, 6, 2)) > 2) AND ((((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (4) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(4, 0) AS INTEGER))) = 0) AND ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (100) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(100, 0) AS INTEGER))) != 0)) OR ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (400) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(400, 0) AS INTEGER))) = 0))) THEN 1 ELSE 0 END)) + (synalog_o7)) + ((SYNALOG_INT64(SUBSTR(V.d, 9, 2))) - (1))) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 1, 4))) = 'integer' AND TYPEOF(synalog_o3) = 'integer' AND TYPEOF(synalog_o4) = 'integer' AND TYPEOF(synalog_o5) = 'integer' AND TYPEOF(CASE WHEN ((SYNALOG_INT64(SUBSTR(V.d, 6, 2)) > 2) AND ((((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (4) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(4, 0) AS INTEGER))) = 0) AND ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (100) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(100, 0) AS INTEGER))) != 0)) OR ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (400) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(400, 0) AS INTEGER))) = 0))) THEN 1 ELSE 0 END) = 'integer' AND TYPEOF(synalog_o7) = 'integer' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 9, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((((((365) * ((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1970))) + ((synalog_o3) - (synalog_o4))) + (synalog_o5)) + (CASE WHEN ((SYNALOG_INT64(SUBSTR(V.d, 6, 2)) > 2) AND ((((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (4) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(4, 0) AS INTEGER))) = 0) AND ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (100) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(100, 0) AS INTEGER))) != 0)) OR ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (400) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(400, 0) AS INTEGER))) = 0))) THEN 1 ELSE 0 END)) + (synalog_o7)) + ((SYNALOG_INT64(SUBSTR(V.d, 9, 2))) - (1)) END) FROM (SELECT ((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1969)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 1, 4))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1969) END)) / NULLIF(4, 0) AS synalog_o3, ((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1901)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 1, 4))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1901) END)) / NULLIF(100, 0) AS synalog_o4, ((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1601)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 1, 4))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1601) END)) / NULLIF(400, 0) AS synalog_o5, (CASE WHEN (CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 6, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334), '$[' || (CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 6, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1) END) || ']') END) AS synalog_o7))) AS lo,
  MAX((SELECT (CASE WHEN TYPEOF(((((((365) * ((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1970))) + ((synalog_o3) - (synalog_o4))) + (synalog_o5)) + (CASE WHEN ((SYNALOG_INT64(SUBSTR(V.d, 6, 2)) > 2) AND ((((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (4) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(4, 0) AS INTEGER))) = 0) AND ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (100) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(100, 0) AS INTEGER))) != 0)) OR ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (400) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(400, 0) AS INTEGER))) = 0))) THEN 1 ELSE 0 END)) + (synalog_o7)) + ((SYNALOG_INT64(SUBSTR(V.d, 9, 2))) - (1))) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 1, 4))) = 'integer' AND TYPEOF(synalog_o3) = 'integer' AND TYPEOF(synalog_o4) = 'integer' AND TYPEOF(synalog_o5) = 'integer' AND TYPEOF(CASE WHEN ((SYNALOG_INT64(SUBSTR(V.d, 6, 2)) > 2) AND ((((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (4) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(4, 0) AS INTEGER))) = 0) AND ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (100) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(100, 0) AS INTEGER))) != 0)) OR ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (400) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(400, 0) AS INTEGER))) = 0))) THEN 1 ELSE 0 END) = 'integer' AND TYPEOF(synalog_o7) = 'integer' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 9, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((((((365) * ((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1970))) + ((synalog_o3) - (synalog_o4))) + (synalog_o5)) + (CASE WHEN ((SYNALOG_INT64(SUBSTR(V.d, 6, 2)) > 2) AND ((((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (4) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(4, 0) AS INTEGER))) = 0) AND ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (100) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(100, 0) AS INTEGER))) != 0)) OR ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (400) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(400, 0) AS INTEGER))) = 0))) THEN 1 ELSE 0 END)) + (synalog_o7)) + ((SYNALOG_INT64(SUBSTR(V.d, 9, 2))) - (1)) END) FROM (SELECT ((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1969)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 1, 4))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1969) END)) / NULLIF(4, 0) AS synalog_o3, ((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1901)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 1, 4))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1901) END)) / NULLIF(100, 0) AS synalog_o4, ((CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1601)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 1, 4))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (1601) END)) / NULLIF(400, 0) AS synalog_o5, (CASE WHEN (CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 6, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1) END) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334), '$[' || (CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR(V.d, 6, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR(V.d, 6, 2))) - (1) END) || ']') END) AS synalog_o7))) AS hi
FROM
  t_7_V AS V)
SELECT
  (CASE WHEN TYPEOF((S.hi) - (S.lo)) = 'real' AND TYPEOF(S.hi) = 'integer' AND TYPEOF(S.lo) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (S.hi) - (S.lo) END) AS n
FROM
  t_0_S AS S;