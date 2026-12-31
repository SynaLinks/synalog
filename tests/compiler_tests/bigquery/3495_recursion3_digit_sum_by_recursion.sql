-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_22_S_MultBodyAggAux_recursive_head_f1 AS (SELECT * FROM (
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_21_S_r0 AS (SELECT
  S_MultBodyAggAux_recursive_head_f1.rest AS rest,
  S_MultBodyAggAux_recursive_head_f1.sum AS sum
FROM
  t_22_S_MultBodyAggAux_recursive_head_f1 AS S_MultBodyAggAux_recursive_head_f1
GROUP BY rest, sum),
t_20_S_MultBodyAggAux_recursive_head_f2 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r0.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r0.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r0.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r0.sum) + ((MOD(S_r0.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_21_S_r0 AS S_r0
    WHERE
      (S_r0.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_19_S_r1 AS (SELECT
  S_MultBodyAggAux_recursive_head_f2.rest AS rest,
  S_MultBodyAggAux_recursive_head_f2.sum AS sum
FROM
  t_20_S_MultBodyAggAux_recursive_head_f2 AS S_MultBodyAggAux_recursive_head_f2
GROUP BY rest, sum),
t_18_S_MultBodyAggAux_recursive_head_f3 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r1.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r1.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r1.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r1.sum) + ((MOD(S_r1.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_19_S_r1 AS S_r1
    WHERE
      (S_r1.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_17_S_r2 AS (SELECT
  S_MultBodyAggAux_recursive_head_f3.rest AS rest,
  S_MultBodyAggAux_recursive_head_f3.sum AS sum
FROM
  t_18_S_MultBodyAggAux_recursive_head_f3 AS S_MultBodyAggAux_recursive_head_f3
GROUP BY rest, sum),
t_16_S_MultBodyAggAux_recursive_head_f4 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r2.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r2.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r2.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r2.sum) + ((MOD(S_r2.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_17_S_r2 AS S_r2
    WHERE
      (S_r2.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_15_S_r3 AS (SELECT
  S_MultBodyAggAux_recursive_head_f4.rest AS rest,
  S_MultBodyAggAux_recursive_head_f4.sum AS sum
FROM
  t_16_S_MultBodyAggAux_recursive_head_f4 AS S_MultBodyAggAux_recursive_head_f4
GROUP BY rest, sum),
t_14_S_MultBodyAggAux_recursive_head_f5 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r3.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r3.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r3.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r3.sum) + ((MOD(S_r3.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_15_S_r3 AS S_r3
    WHERE
      (S_r3.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_13_S_r4 AS (SELECT
  S_MultBodyAggAux_recursive_head_f5.rest AS rest,
  S_MultBodyAggAux_recursive_head_f5.sum AS sum
FROM
  t_14_S_MultBodyAggAux_recursive_head_f5 AS S_MultBodyAggAux_recursive_head_f5
GROUP BY rest, sum),
t_12_S_MultBodyAggAux_recursive_head_f6 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r4.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r4.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r4.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r4.sum) + ((MOD(S_r4.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_13_S_r4 AS S_r4
    WHERE
      (S_r4.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_11_S_r5 AS (SELECT
  S_MultBodyAggAux_recursive_head_f6.rest AS rest,
  S_MultBodyAggAux_recursive_head_f6.sum AS sum
FROM
  t_12_S_MultBodyAggAux_recursive_head_f6 AS S_MultBodyAggAux_recursive_head_f6
GROUP BY rest, sum),
t_10_S_MultBodyAggAux_recursive_head_f7 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r5.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r5.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r5.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r5.sum) + ((MOD(S_r5.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_11_S_r5 AS S_r5
    WHERE
      (S_r5.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_9_S_r6 AS (SELECT
  S_MultBodyAggAux_recursive_head_f7.rest AS rest,
  S_MultBodyAggAux_recursive_head_f7.sum AS sum
FROM
  t_10_S_MultBodyAggAux_recursive_head_f7 AS S_MultBodyAggAux_recursive_head_f7
GROUP BY rest, sum),
t_8_S_MultBodyAggAux_recursive_head_f8 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r6.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r6.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r6.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r6.sum) + ((MOD(S_r6.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_9_S_r6 AS S_r6
    WHERE
      (S_r6.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_7_S_r7 AS (SELECT
  S_MultBodyAggAux_recursive_head_f8.rest AS rest,
  S_MultBodyAggAux_recursive_head_f8.sum AS sum
FROM
  t_8_S_MultBodyAggAux_recursive_head_f8 AS S_MultBodyAggAux_recursive_head_f8
GROUP BY rest, sum),
t_6_S_MultBodyAggAux_recursive_head_f9 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r7.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r7.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r7.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r7.sum) + ((MOD(S_r7.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_7_S_r7 AS S_r7
    WHERE
      (S_r7.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_5_S_r8 AS (SELECT
  S_MultBodyAggAux_recursive_head_f9.rest AS rest,
  S_MultBodyAggAux_recursive_head_f9.sum AS sum
FROM
  t_6_S_MultBodyAggAux_recursive_head_f9 AS S_MultBodyAggAux_recursive_head_f9
GROUP BY rest, sum),
t_4_S_MultBodyAggAux_recursive_head_f10 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r8.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r8.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r8.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r8.sum) + ((MOD(S_r8.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_5_S_r8 AS S_r8
    WHERE
      (S_r8.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_3_S_r9 AS (SELECT
  S_MultBodyAggAux_recursive_head_f10.rest AS rest,
  S_MultBodyAggAux_recursive_head_f10.sum AS sum
FROM
  t_4_S_MultBodyAggAux_recursive_head_f10 AS S_MultBodyAggAux_recursive_head_f10
GROUP BY rest, sum),
t_2_S_MultBodyAggAux_recursive_head_f11 AS (SELECT * FROM (
  
    SELECT
      CAST((CASE WHEN ((S_r9.rest) < 0) <> ((10) < 0) THEN CEIL(CAST(S_r9.rest AS FLOAT64) / NULLIF(10, 0)) ELSE FLOOR(CAST(S_r9.rest AS FLOAT64) / NULLIF(10, 0)) END) AS INT64) AS rest,
      ((S_r9.sum) + ((MOD(S_r9.rest, NULLIF(10, 0))))) AS sum
    FROM
      t_3_S_r9 AS S_r9
    WHERE
      (S_r9.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_1_S AS (SELECT
  S_MultBodyAggAux_recursive_head_f11.rest AS rest,
  S_MultBodyAggAux_recursive_head_f11.sum AS sum
FROM
  t_2_S_MultBodyAggAux_recursive_head_f11 AS S_MultBodyAggAux_recursive_head_f11
GROUP BY rest, sum)
SELECT
  t_0_S.sum AS s
FROM
  t_1_S AS t_0_S
WHERE
  (t_0_S.rest = 0);