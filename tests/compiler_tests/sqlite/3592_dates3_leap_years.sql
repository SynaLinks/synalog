-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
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
  ((((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (4) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(4, 0) AS INTEGER))) = 0) AND ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (100) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(100, 0) AS INTEGER))) != 0)) OR ((((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) - (400) * CAST((SYNALOG_INT64(SUBSTR(V.d, 1, 4))) / NULLIF(400, 0) AS INTEGER))) = 0)) AS leap
FROM
  t_1_V AS V ORDER BY id NULLS LAST;