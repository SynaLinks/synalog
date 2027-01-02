-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_20_F_MultBodyAggAux_recursive_head_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_19_F_r0 AS (SELECT
  F_MultBodyAggAux_recursive_head_f1.a AS a,
  F_MultBodyAggAux_recursive_head_f1.b AS b
FROM
  t_20_F_MultBodyAggAux_recursive_head_f1 AS F_MultBodyAggAux_recursive_head_f1
GROUP BY a, b),
t_18_F_MultBodyAggAux_recursive_head_f2 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r0.b AS a,
      ((F_r0.a) + (F_r0.b)) AS b
    FROM
      t_19_F_r0 AS F_r0
    WHERE
      (F_r0.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_17_F_r1 AS (SELECT
  F_MultBodyAggAux_recursive_head_f2.a AS a,
  F_MultBodyAggAux_recursive_head_f2.b AS b
FROM
  t_18_F_MultBodyAggAux_recursive_head_f2 AS F_MultBodyAggAux_recursive_head_f2
GROUP BY a, b),
t_16_F_MultBodyAggAux_recursive_head_f3 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r1.b AS a,
      ((F_r1.a) + (F_r1.b)) AS b
    FROM
      t_17_F_r1 AS F_r1
    WHERE
      (F_r1.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_15_F_r2 AS (SELECT
  F_MultBodyAggAux_recursive_head_f3.a AS a,
  F_MultBodyAggAux_recursive_head_f3.b AS b
FROM
  t_16_F_MultBodyAggAux_recursive_head_f3 AS F_MultBodyAggAux_recursive_head_f3
GROUP BY a, b),
t_14_F_MultBodyAggAux_recursive_head_f4 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r2.b AS a,
      ((F_r2.a) + (F_r2.b)) AS b
    FROM
      t_15_F_r2 AS F_r2
    WHERE
      (F_r2.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_13_F_r3 AS (SELECT
  F_MultBodyAggAux_recursive_head_f4.a AS a,
  F_MultBodyAggAux_recursive_head_f4.b AS b
FROM
  t_14_F_MultBodyAggAux_recursive_head_f4 AS F_MultBodyAggAux_recursive_head_f4
GROUP BY a, b),
t_12_F_MultBodyAggAux_recursive_head_f5 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r3.b AS a,
      ((F_r3.a) + (F_r3.b)) AS b
    FROM
      t_13_F_r3 AS F_r3
    WHERE
      (F_r3.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_11_F_r4 AS (SELECT
  F_MultBodyAggAux_recursive_head_f5.a AS a,
  F_MultBodyAggAux_recursive_head_f5.b AS b
FROM
  t_12_F_MultBodyAggAux_recursive_head_f5 AS F_MultBodyAggAux_recursive_head_f5
GROUP BY a, b),
t_10_F_MultBodyAggAux_recursive_head_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r4.b AS a,
      ((F_r4.a) + (F_r4.b)) AS b
    FROM
      t_11_F_r4 AS F_r4
    WHERE
      (F_r4.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_9_F_r5 AS (SELECT
  F_MultBodyAggAux_recursive_head_f6.a AS a,
  F_MultBodyAggAux_recursive_head_f6.b AS b
FROM
  t_10_F_MultBodyAggAux_recursive_head_f6 AS F_MultBodyAggAux_recursive_head_f6
GROUP BY a, b),
t_8_F_MultBodyAggAux_recursive_head_f7 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r5.b AS a,
      ((F_r5.a) + (F_r5.b)) AS b
    FROM
      t_9_F_r5 AS F_r5
    WHERE
      (F_r5.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_7_F_r6 AS (SELECT
  F_MultBodyAggAux_recursive_head_f7.a AS a,
  F_MultBodyAggAux_recursive_head_f7.b AS b
FROM
  t_8_F_MultBodyAggAux_recursive_head_f7 AS F_MultBodyAggAux_recursive_head_f7
GROUP BY a, b),
t_6_F_MultBodyAggAux_recursive_head_f8 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r6.b AS a,
      ((F_r6.a) + (F_r6.b)) AS b
    FROM
      t_7_F_r6 AS F_r6
    WHERE
      (F_r6.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_5_F_r7 AS (SELECT
  F_MultBodyAggAux_recursive_head_f8.a AS a,
  F_MultBodyAggAux_recursive_head_f8.b AS b
FROM
  t_6_F_MultBodyAggAux_recursive_head_f8 AS F_MultBodyAggAux_recursive_head_f8
GROUP BY a, b),
t_4_F_MultBodyAggAux_recursive_head_f9 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r7.b AS a,
      ((F_r7.a) + (F_r7.b)) AS b
    FROM
      t_5_F_r7 AS F_r7
    WHERE
      (F_r7.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_3_F_r8 AS (SELECT
  F_MultBodyAggAux_recursive_head_f9.a AS a,
  F_MultBodyAggAux_recursive_head_f9.b AS b
FROM
  t_4_F_MultBodyAggAux_recursive_head_f9 AS F_MultBodyAggAux_recursive_head_f9
GROUP BY a, b),
t_2_F_MultBodyAggAux_recursive_head_f10 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r8.b AS a,
      ((F_r8.a) + (F_r8.b)) AS b
    FROM
      t_3_F_r8 AS F_r8
    WHERE
      (F_r8.b < 20)
  
) AS UNUSED_TABLE_NAME  ),
t_1_F_r9 AS (SELECT
  F_MultBodyAggAux_recursive_head_f10.a AS a,
  F_MultBodyAggAux_recursive_head_f10.b AS b
FROM
  t_2_F_MultBodyAggAux_recursive_head_f10 AS F_MultBodyAggAux_recursive_head_f10
GROUP BY a, b),
t_0_F_MultBodyAggAux_recursive_head_f11 AS (SELECT * FROM (
  
    SELECT
      0 AS a,
      1 AS b
   UNION ALL
  
    SELECT
      F_r9.b AS a,
      ((F_r9.a) + (F_r9.b)) AS b
    FROM
      t_1_F_r9 AS F_r9
    WHERE
      (F_r9.b < 20)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F_MultBodyAggAux_recursive_head_f11.a AS a,
  F_MultBodyAggAux_recursive_head_f11.b AS b
FROM
  t_0_F_MultBodyAggAux_recursive_head_f11 AS F_MultBodyAggAux_recursive_head_f11
GROUP BY a, b ORDER BY a NULLS LAST, b NULLS LAST;