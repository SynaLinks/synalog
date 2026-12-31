-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_20_P_MultBodyAggAux_recursive_head_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_19_P_r0 AS (SELECT
  P_MultBodyAggAux_recursive_head_f1.x AS x
FROM
  t_20_P_MultBodyAggAux_recursive_head_f1 AS P_MultBodyAggAux_recursive_head_f1
GROUP BY x),
t_18_P_MultBodyAggAux_recursive_head_f2 AS (SELECT * FROM (
  
    SELECT
      ((P_r0.x) * (2)) AS x
    FROM
      t_19_P_r0 AS P_r0
    WHERE
      (((P_r0.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_17_P_r1 AS (SELECT
  P_MultBodyAggAux_recursive_head_f2.x AS x
FROM
  t_18_P_MultBodyAggAux_recursive_head_f2 AS P_MultBodyAggAux_recursive_head_f2
GROUP BY x),
t_16_P_MultBodyAggAux_recursive_head_f3 AS (SELECT * FROM (
  
    SELECT
      ((P_r1.x) * (2)) AS x
    FROM
      t_17_P_r1 AS P_r1
    WHERE
      (((P_r1.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_15_P_r2 AS (SELECT
  P_MultBodyAggAux_recursive_head_f3.x AS x
FROM
  t_16_P_MultBodyAggAux_recursive_head_f3 AS P_MultBodyAggAux_recursive_head_f3
GROUP BY x),
t_14_P_MultBodyAggAux_recursive_head_f4 AS (SELECT * FROM (
  
    SELECT
      ((P_r2.x) * (2)) AS x
    FROM
      t_15_P_r2 AS P_r2
    WHERE
      (((P_r2.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_13_P_r3 AS (SELECT
  P_MultBodyAggAux_recursive_head_f4.x AS x
FROM
  t_14_P_MultBodyAggAux_recursive_head_f4 AS P_MultBodyAggAux_recursive_head_f4
GROUP BY x),
t_12_P_MultBodyAggAux_recursive_head_f5 AS (SELECT * FROM (
  
    SELECT
      ((P_r3.x) * (2)) AS x
    FROM
      t_13_P_r3 AS P_r3
    WHERE
      (((P_r3.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_11_P_r4 AS (SELECT
  P_MultBodyAggAux_recursive_head_f5.x AS x
FROM
  t_12_P_MultBodyAggAux_recursive_head_f5 AS P_MultBodyAggAux_recursive_head_f5
GROUP BY x),
t_10_P_MultBodyAggAux_recursive_head_f6 AS (SELECT * FROM (
  
    SELECT
      ((P_r4.x) * (2)) AS x
    FROM
      t_11_P_r4 AS P_r4
    WHERE
      (((P_r4.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_9_P_r5 AS (SELECT
  P_MultBodyAggAux_recursive_head_f6.x AS x
FROM
  t_10_P_MultBodyAggAux_recursive_head_f6 AS P_MultBodyAggAux_recursive_head_f6
GROUP BY x),
t_8_P_MultBodyAggAux_recursive_head_f7 AS (SELECT * FROM (
  
    SELECT
      ((P_r5.x) * (2)) AS x
    FROM
      t_9_P_r5 AS P_r5
    WHERE
      (((P_r5.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_7_P_r6 AS (SELECT
  P_MultBodyAggAux_recursive_head_f7.x AS x
FROM
  t_8_P_MultBodyAggAux_recursive_head_f7 AS P_MultBodyAggAux_recursive_head_f7
GROUP BY x),
t_6_P_MultBodyAggAux_recursive_head_f8 AS (SELECT * FROM (
  
    SELECT
      ((P_r6.x) * (2)) AS x
    FROM
      t_7_P_r6 AS P_r6
    WHERE
      (((P_r6.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_5_P_r7 AS (SELECT
  P_MultBodyAggAux_recursive_head_f8.x AS x
FROM
  t_6_P_MultBodyAggAux_recursive_head_f8 AS P_MultBodyAggAux_recursive_head_f8
GROUP BY x),
t_4_P_MultBodyAggAux_recursive_head_f9 AS (SELECT * FROM (
  
    SELECT
      ((P_r7.x) * (2)) AS x
    FROM
      t_5_P_r7 AS P_r7
    WHERE
      (((P_r7.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_3_P_r8 AS (SELECT
  P_MultBodyAggAux_recursive_head_f9.x AS x
FROM
  t_4_P_MultBodyAggAux_recursive_head_f9 AS P_MultBodyAggAux_recursive_head_f9
GROUP BY x),
t_2_P_MultBodyAggAux_recursive_head_f10 AS (SELECT * FROM (
  
    SELECT
      ((P_r8.x) * (2)) AS x
    FROM
      t_3_P_r8 AS P_r8
    WHERE
      (((P_r8.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_P_r9 AS (SELECT
  P_MultBodyAggAux_recursive_head_f10.x AS x
FROM
  t_2_P_MultBodyAggAux_recursive_head_f10 AS P_MultBodyAggAux_recursive_head_f10
GROUP BY x),
t_0_P_MultBodyAggAux_recursive_head_f11 AS (SELECT * FROM (
  
    SELECT
      ((P_r9.x) * (2)) AS x
    FROM
      t_1_P_r9 AS P_r9
    WHERE
      (((P_r9.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P_MultBodyAggAux_recursive_head_f11.x AS x
FROM
  t_0_P_MultBodyAggAux_recursive_head_f11 AS P_MultBodyAggAux_recursive_head_f11
GROUP BY x ORDER BY x NULLS LAST;