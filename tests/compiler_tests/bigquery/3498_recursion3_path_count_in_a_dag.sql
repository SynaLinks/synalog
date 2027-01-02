-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_30_Path_MultBodyAggAux_recursive_head_f1 AS (SELECT * FROM (
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_29_Path_r0 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f1.p AS p,
  Path_MultBodyAggAux_recursive_head_f1.last AS last
FROM
  t_30_Path_MultBodyAggAux_recursive_head_f1 AS Path_MultBodyAggAux_recursive_head_f1
GROUP BY p, last),
t_32_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_27_Path_MultBodyAggAux_recursive_head_f2 AS (SELECT * FROM (
  
    SELECT
      ((Path_r0.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_28_E.b]) AS synalog_v)) AS p,
      t_28_E.b AS last
    FROM
      t_29_Path_r0 AS Path_r0, t_32_E AS t_28_E
    WHERE
      (t_28_E.a = Path_r0.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_26_Path_r1 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f2.p AS p,
  Path_MultBodyAggAux_recursive_head_f2.last AS last
FROM
  t_27_Path_MultBodyAggAux_recursive_head_f2 AS Path_MultBodyAggAux_recursive_head_f2
GROUP BY p, last),
t_24_Path_MultBodyAggAux_recursive_head_f3 AS (SELECT * FROM (
  
    SELECT
      ((Path_r1.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_25_E.b]) AS synalog_v)) AS p,
      t_25_E.b AS last
    FROM
      t_26_Path_r1 AS Path_r1, t_32_E AS t_25_E
    WHERE
      (t_25_E.a = Path_r1.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_23_Path_r2 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f3.p AS p,
  Path_MultBodyAggAux_recursive_head_f3.last AS last
FROM
  t_24_Path_MultBodyAggAux_recursive_head_f3 AS Path_MultBodyAggAux_recursive_head_f3
GROUP BY p, last),
t_21_Path_MultBodyAggAux_recursive_head_f4 AS (SELECT * FROM (
  
    SELECT
      ((Path_r2.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_22_E.b]) AS synalog_v)) AS p,
      t_22_E.b AS last
    FROM
      t_23_Path_r2 AS Path_r2, t_32_E AS t_22_E
    WHERE
      (t_22_E.a = Path_r2.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_20_Path_r3 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f4.p AS p,
  Path_MultBodyAggAux_recursive_head_f4.last AS last
FROM
  t_21_Path_MultBodyAggAux_recursive_head_f4 AS Path_MultBodyAggAux_recursive_head_f4
GROUP BY p, last),
t_18_Path_MultBodyAggAux_recursive_head_f5 AS (SELECT * FROM (
  
    SELECT
      ((Path_r3.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_19_E.b]) AS synalog_v)) AS p,
      t_19_E.b AS last
    FROM
      t_20_Path_r3 AS Path_r3, t_32_E AS t_19_E
    WHERE
      (t_19_E.a = Path_r3.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_17_Path_r4 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f5.p AS p,
  Path_MultBodyAggAux_recursive_head_f5.last AS last
FROM
  t_18_Path_MultBodyAggAux_recursive_head_f5 AS Path_MultBodyAggAux_recursive_head_f5
GROUP BY p, last),
t_15_Path_MultBodyAggAux_recursive_head_f6 AS (SELECT * FROM (
  
    SELECT
      ((Path_r4.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_16_E.b]) AS synalog_v)) AS p,
      t_16_E.b AS last
    FROM
      t_17_Path_r4 AS Path_r4, t_32_E AS t_16_E
    WHERE
      (t_16_E.a = Path_r4.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_14_Path_r5 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f6.p AS p,
  Path_MultBodyAggAux_recursive_head_f6.last AS last
FROM
  t_15_Path_MultBodyAggAux_recursive_head_f6 AS Path_MultBodyAggAux_recursive_head_f6
GROUP BY p, last),
t_12_Path_MultBodyAggAux_recursive_head_f7 AS (SELECT * FROM (
  
    SELECT
      ((Path_r5.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_13_E.b]) AS synalog_v)) AS p,
      t_13_E.b AS last
    FROM
      t_14_Path_r5 AS Path_r5, t_32_E AS t_13_E
    WHERE
      (t_13_E.a = Path_r5.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_11_Path_r6 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f7.p AS p,
  Path_MultBodyAggAux_recursive_head_f7.last AS last
FROM
  t_12_Path_MultBodyAggAux_recursive_head_f7 AS Path_MultBodyAggAux_recursive_head_f7
GROUP BY p, last),
t_9_Path_MultBodyAggAux_recursive_head_f8 AS (SELECT * FROM (
  
    SELECT
      ((Path_r6.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_10_E.b]) AS synalog_v)) AS p,
      t_10_E.b AS last
    FROM
      t_11_Path_r6 AS Path_r6, t_32_E AS t_10_E
    WHERE
      (t_10_E.a = Path_r6.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_8_Path_r7 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f8.p AS p,
  Path_MultBodyAggAux_recursive_head_f8.last AS last
FROM
  t_9_Path_MultBodyAggAux_recursive_head_f8 AS Path_MultBodyAggAux_recursive_head_f8
GROUP BY p, last),
t_6_Path_MultBodyAggAux_recursive_head_f9 AS (SELECT * FROM (
  
    SELECT
      ((Path_r7.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_7_E.b]) AS synalog_v)) AS p,
      t_7_E.b AS last
    FROM
      t_8_Path_r7 AS Path_r7, t_32_E AS t_7_E
    WHERE
      (t_7_E.a = Path_r7.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_5_Path_r8 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f9.p AS p,
  Path_MultBodyAggAux_recursive_head_f9.last AS last
FROM
  t_6_Path_MultBodyAggAux_recursive_head_f9 AS Path_MultBodyAggAux_recursive_head_f9
GROUP BY p, last),
t_3_Path_MultBodyAggAux_recursive_head_f10 AS (SELECT * FROM (
  
    SELECT
      ((Path_r8.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([t_4_E.b]) AS synalog_v)) AS p,
      t_4_E.b AS last
    FROM
      t_5_Path_r8 AS Path_r8, t_32_E AS t_4_E
    WHERE
      (t_4_E.a = Path_r8.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_2_Path_r9 AS (SELECT
  Path_MultBodyAggAux_recursive_head_f10.p AS p,
  Path_MultBodyAggAux_recursive_head_f10.last AS last
FROM
  t_3_Path_MultBodyAggAux_recursive_head_f10 AS Path_MultBodyAggAux_recursive_head_f10
GROUP BY p, last),
t_1_Path_MultBodyAggAux_recursive_head_f11 AS (SELECT * FROM (
  
    SELECT
      ((Path_r9.p || "-") || (SELECT (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS INT64) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN REPLACE(CAST(synalog_v AS STRING), 'inf', 'Infinity') WHEN ABS(synalog_v) < 1 THEN CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15) AS STRING) ELSE CAST(ROUND(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC), 15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS STRING) AS BIGNUMERIC))) AS BIGNUMERIC) AS STRING))) AS STRING) END) FROM UNNEST([E.b]) AS synalog_v)) AS p,
      E.b AS last
    FROM
      t_2_Path_r9 AS Path_r9, t_32_E AS E
    WHERE
      (E.a = Path_r9.last)
   UNION ALL
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path AS (SELECT
  Path_MultBodyAggAux_recursive_head_f11.p AS p,
  Path_MultBodyAggAux_recursive_head_f11.last AS last
FROM
  t_1_Path_MultBodyAggAux_recursive_head_f11 AS Path_MultBodyAggAux_recursive_head_f11
GROUP BY p, last)
SELECT
  Path.last AS n,
  SUM(1) AS c
FROM
  t_0_Path AS Path
GROUP BY n ORDER BY n NULLS LAST;