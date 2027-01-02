-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_W AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      "Hello" AS s
   UNION ALL
  
    SELECT
      2 AS k,
      " a " AS s
   UNION ALL
  
    SELECT
      3 AS k,
      "" AS s
   UNION ALL
  
    SELECT
      4 AS k,
      "aaa" AS s
   UNION ALL
  
    SELECT
      5 AS k,
      CAST(null AS STRING) AS s
   UNION ALL
  
    SELECT
      6 AS k,
      "hello world" AS s
   UNION ALL
  
    SELECT
      7 AS k,
      "naïve" AS s
   UNION ALL
  
    SELECT
      8 AS k,
      "lol" AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W.k AS k,
  (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([LENGTH(W.s)]) AS synalog_v) AS v
FROM
  t_0_W AS W ORDER BY k NULLS LAST;