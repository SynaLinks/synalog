-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_30_L_MultBodyAggAux_recursive_head_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
  
) AS UNUSED_TABLE_NAME  ),
t_29_L_r0 AS (SELECT
  L_MultBodyAggAux_recursive_head_f1.n AS n,
  L_MultBodyAggAux_recursive_head_f1.d AS d
FROM
  t_30_L_MultBodyAggAux_recursive_head_f1 AS L_MultBodyAggAux_recursive_head_f1
GROUP BY n, d),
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
t_27_L_MultBodyAggAux_recursive_head_f2 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_28_E.b AS n,
      ((L_r0.d) + (1)) AS d
    FROM
      t_29_L_r0 AS L_r0, t_32_E AS t_28_E
    WHERE
      (t_28_E.a = L_r0.n)
  
) AS UNUSED_TABLE_NAME  ),
t_26_L_r1 AS (SELECT
  L_MultBodyAggAux_recursive_head_f2.n AS n,
  L_MultBodyAggAux_recursive_head_f2.d AS d
FROM
  t_27_L_MultBodyAggAux_recursive_head_f2 AS L_MultBodyAggAux_recursive_head_f2
GROUP BY n, d),
t_24_L_MultBodyAggAux_recursive_head_f3 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_25_E.b AS n,
      ((L_r1.d) + (1)) AS d
    FROM
      t_26_L_r1 AS L_r1, t_32_E AS t_25_E
    WHERE
      (t_25_E.a = L_r1.n)
  
) AS UNUSED_TABLE_NAME  ),
t_23_L_r2 AS (SELECT
  L_MultBodyAggAux_recursive_head_f3.n AS n,
  L_MultBodyAggAux_recursive_head_f3.d AS d
FROM
  t_24_L_MultBodyAggAux_recursive_head_f3 AS L_MultBodyAggAux_recursive_head_f3
GROUP BY n, d),
t_21_L_MultBodyAggAux_recursive_head_f4 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_22_E.b AS n,
      ((L_r2.d) + (1)) AS d
    FROM
      t_23_L_r2 AS L_r2, t_32_E AS t_22_E
    WHERE
      (t_22_E.a = L_r2.n)
  
) AS UNUSED_TABLE_NAME  ),
t_20_L_r3 AS (SELECT
  L_MultBodyAggAux_recursive_head_f4.n AS n,
  L_MultBodyAggAux_recursive_head_f4.d AS d
FROM
  t_21_L_MultBodyAggAux_recursive_head_f4 AS L_MultBodyAggAux_recursive_head_f4
GROUP BY n, d),
t_18_L_MultBodyAggAux_recursive_head_f5 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_19_E.b AS n,
      ((L_r3.d) + (1)) AS d
    FROM
      t_20_L_r3 AS L_r3, t_32_E AS t_19_E
    WHERE
      (t_19_E.a = L_r3.n)
  
) AS UNUSED_TABLE_NAME  ),
t_17_L_r4 AS (SELECT
  L_MultBodyAggAux_recursive_head_f5.n AS n,
  L_MultBodyAggAux_recursive_head_f5.d AS d
FROM
  t_18_L_MultBodyAggAux_recursive_head_f5 AS L_MultBodyAggAux_recursive_head_f5
GROUP BY n, d),
t_15_L_MultBodyAggAux_recursive_head_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_16_E.b AS n,
      ((L_r4.d) + (1)) AS d
    FROM
      t_17_L_r4 AS L_r4, t_32_E AS t_16_E
    WHERE
      (t_16_E.a = L_r4.n)
  
) AS UNUSED_TABLE_NAME  ),
t_14_L_r5 AS (SELECT
  L_MultBodyAggAux_recursive_head_f6.n AS n,
  L_MultBodyAggAux_recursive_head_f6.d AS d
FROM
  t_15_L_MultBodyAggAux_recursive_head_f6 AS L_MultBodyAggAux_recursive_head_f6
GROUP BY n, d),
t_12_L_MultBodyAggAux_recursive_head_f7 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_13_E.b AS n,
      ((L_r5.d) + (1)) AS d
    FROM
      t_14_L_r5 AS L_r5, t_32_E AS t_13_E
    WHERE
      (t_13_E.a = L_r5.n)
  
) AS UNUSED_TABLE_NAME  ),
t_11_L_r6 AS (SELECT
  L_MultBodyAggAux_recursive_head_f7.n AS n,
  L_MultBodyAggAux_recursive_head_f7.d AS d
FROM
  t_12_L_MultBodyAggAux_recursive_head_f7 AS L_MultBodyAggAux_recursive_head_f7
GROUP BY n, d),
t_9_L_MultBodyAggAux_recursive_head_f8 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_10_E.b AS n,
      ((L_r6.d) + (1)) AS d
    FROM
      t_11_L_r6 AS L_r6, t_32_E AS t_10_E
    WHERE
      (t_10_E.a = L_r6.n)
  
) AS UNUSED_TABLE_NAME  ),
t_8_L_r7 AS (SELECT
  L_MultBodyAggAux_recursive_head_f8.n AS n,
  L_MultBodyAggAux_recursive_head_f8.d AS d
FROM
  t_9_L_MultBodyAggAux_recursive_head_f8 AS L_MultBodyAggAux_recursive_head_f8
GROUP BY n, d),
t_6_L_MultBodyAggAux_recursive_head_f9 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_7_E.b AS n,
      ((L_r7.d) + (1)) AS d
    FROM
      t_8_L_r7 AS L_r7, t_32_E AS t_7_E
    WHERE
      (t_7_E.a = L_r7.n)
  
) AS UNUSED_TABLE_NAME  ),
t_5_L_r8 AS (SELECT
  L_MultBodyAggAux_recursive_head_f9.n AS n,
  L_MultBodyAggAux_recursive_head_f9.d AS d
FROM
  t_6_L_MultBodyAggAux_recursive_head_f9 AS L_MultBodyAggAux_recursive_head_f9
GROUP BY n, d),
t_3_L_MultBodyAggAux_recursive_head_f10 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      t_4_E.b AS n,
      ((L_r8.d) + (1)) AS d
    FROM
      t_5_L_r8 AS L_r8, t_32_E AS t_4_E
    WHERE
      (t_4_E.a = L_r8.n)
  
) AS UNUSED_TABLE_NAME  ),
t_2_L_r9 AS (SELECT
  L_MultBodyAggAux_recursive_head_f10.n AS n,
  L_MultBodyAggAux_recursive_head_f10.d AS d
FROM
  t_3_L_MultBodyAggAux_recursive_head_f10 AS L_MultBodyAggAux_recursive_head_f10
GROUP BY n, d),
t_1_L_MultBodyAggAux_recursive_head_f11 AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      0 AS d
   UNION ALL
  
    SELECT
      E.b AS n,
      ((L_r9.d) + (1)) AS d
    FROM
      t_2_L_r9 AS L_r9, t_32_E AS E
    WHERE
      (E.a = L_r9.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_L AS (SELECT
  L_MultBodyAggAux_recursive_head_f11.n AS n,
  L_MultBodyAggAux_recursive_head_f11.d AS d
FROM
  t_1_L_MultBodyAggAux_recursive_head_f11 AS L_MultBodyAggAux_recursive_head_f11
GROUP BY n, d)
SELECT
  MAX(L.d) AS m
FROM
  t_0_L AS L;