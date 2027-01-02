-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      t_1_Own.owner AS owner,
      t_1_Own.owned AS entity,
      1 AS hops,
      t_1_Own.percent AS stake
    FROM
      t_2_Own AS t_1_Own
  
) AS UNUSED_TABLE_NAME  )
SELECT
  C_MultBodyAggAux_f2.owner AS owner,
  C_MultBodyAggAux_f2.entity AS entity,
  C_MultBodyAggAux_f2.hops AS hops,
  C_MultBodyAggAux_f2.stake AS stake
FROM
  t_0_C_MultBodyAggAux_f2 AS C_MultBodyAggAux_f2
GROUP BY 1, 2, 3, 4;

-- Interacting with table synalog_home.synalog_home.C_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t0;
CREATE TABLE synalog_home.synalog_home.C_sn_t0 AS SELECT
  C_sn_delta.owner AS owner,
  C_sn_delta.entity AS entity,
  C_sn_delta.hops AS hops,
  C_sn_delta.stake AS stake
FROM
  synalog_home.synalog_home.C_sn_delta AS C_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t1;
CREATE TABLE synalog_home.synalog_home.C_sn_t1 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      C_sn_t0.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t0.hops) + (1)) AS hops,
      ((C_sn_t0.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t0 AS C_sn_t0, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t0.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r1 AS (SELECT
  C_MultBodyAggAux_f3.owner AS owner,
  C_MultBodyAggAux_f3.entity AS entity,
  C_MultBodyAggAux_f3.hops AS hops,
  C_MultBodyAggAux_f3.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f3 AS C_MultBodyAggAux_f3
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r1.owner AS owner,
  C_sn_r1.entity AS entity,
  C_sn_r1.hops AS hops,
  C_sn_r1.stake AS stake
FROM
  t_0_C_sn_r1 AS C_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t2;
CREATE TABLE synalog_home.synalog_home.C_sn_t2 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      C_sn_t1.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t1.hops) + (1)) AS hops,
      ((C_sn_t1.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t1 AS C_sn_t1, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t1.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r2 AS (SELECT
  C_MultBodyAggAux_f4.owner AS owner,
  C_MultBodyAggAux_f4.entity AS entity,
  C_MultBodyAggAux_f4.hops AS hops,
  C_MultBodyAggAux_f4.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f4 AS C_MultBodyAggAux_f4
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r2.owner AS owner,
  C_sn_r2.entity AS entity,
  C_sn_r2.hops AS hops,
  C_sn_r2.stake AS stake
FROM
  t_0_C_sn_r2 AS C_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t3;
CREATE TABLE synalog_home.synalog_home.C_sn_t3 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      C_sn_t2.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t2.hops) + (1)) AS hops,
      ((C_sn_t2.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t2 AS C_sn_t2, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t2.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r3 AS (SELECT
  C_MultBodyAggAux_f5.owner AS owner,
  C_MultBodyAggAux_f5.entity AS entity,
  C_MultBodyAggAux_f5.hops AS hops,
  C_MultBodyAggAux_f5.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f5 AS C_MultBodyAggAux_f5
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r3.owner AS owner,
  C_sn_r3.entity AS entity,
  C_sn_r3.hops AS hops,
  C_sn_r3.stake AS stake
FROM
  t_0_C_sn_r3 AS C_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t4;
CREATE TABLE synalog_home.synalog_home.C_sn_t4 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      C_sn_t3.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t3.hops) + (1)) AS hops,
      ((C_sn_t3.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t3 AS C_sn_t3, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t3.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r4 AS (SELECT
  C_MultBodyAggAux_f6.owner AS owner,
  C_MultBodyAggAux_f6.entity AS entity,
  C_MultBodyAggAux_f6.hops AS hops,
  C_MultBodyAggAux_f6.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f6 AS C_MultBodyAggAux_f6
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r4.owner AS owner,
  C_sn_r4.entity AS entity,
  C_sn_r4.hops AS hops,
  C_sn_r4.stake AS stake
FROM
  t_0_C_sn_r4 AS C_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t4

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t5;
CREATE TABLE synalog_home.synalog_home.C_sn_t5 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      C_sn_t4.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t4.hops) + (1)) AS hops,
      ((C_sn_t4.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t4 AS C_sn_t4, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t4.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r5 AS (SELECT
  C_MultBodyAggAux_f7.owner AS owner,
  C_MultBodyAggAux_f7.entity AS entity,
  C_MultBodyAggAux_f7.hops AS hops,
  C_MultBodyAggAux_f7.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f7 AS C_MultBodyAggAux_f7
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r5.owner AS owner,
  C_sn_r5.entity AS entity,
  C_sn_r5.hops AS hops,
  C_sn_r5.stake AS stake
FROM
  t_0_C_sn_r5 AS C_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t5

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t6;
CREATE TABLE synalog_home.synalog_home.C_sn_t6 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      C_sn_t5.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t5.hops) + (1)) AS hops,
      ((C_sn_t5.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t5 AS C_sn_t5, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t5.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r6 AS (SELECT
  C_MultBodyAggAux_f8.owner AS owner,
  C_MultBodyAggAux_f8.entity AS entity,
  C_MultBodyAggAux_f8.hops AS hops,
  C_MultBodyAggAux_f8.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r6.owner AS owner,
  C_sn_r6.entity AS entity,
  C_sn_r6.hops AS hops,
  C_sn_r6.stake AS stake
FROM
  t_0_C_sn_r6 AS C_sn_r6
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t6

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t7;
CREATE TABLE synalog_home.synalog_home.C_sn_t7 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      C_sn_t6.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t6.hops) + (1)) AS hops,
      ((C_sn_t6.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t6 AS C_sn_t6, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t6.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r7 AS (SELECT
  C_MultBodyAggAux_f9.owner AS owner,
  C_MultBodyAggAux_f9.entity AS entity,
  C_MultBodyAggAux_f9.hops AS hops,
  C_MultBodyAggAux_f9.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f9 AS C_MultBodyAggAux_f9
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r7.owner AS owner,
  C_sn_r7.entity AS entity,
  C_sn_r7.hops AS hops,
  C_sn_r7.stake AS stake
FROM
  t_0_C_sn_r7 AS C_sn_r7
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t7

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t8;
CREATE TABLE synalog_home.synalog_home.C_sn_t8 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f10 AS (SELECT * FROM (
  
    SELECT
      C_sn_t7.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t7.hops) + (1)) AS hops,
      ((C_sn_t7.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t7 AS C_sn_t7, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t7.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r8 AS (SELECT
  C_MultBodyAggAux_f10.owner AS owner,
  C_MultBodyAggAux_f10.entity AS entity,
  C_MultBodyAggAux_f10.hops AS hops,
  C_MultBodyAggAux_f10.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f10 AS C_MultBodyAggAux_f10
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r8.owner AS owner,
  C_sn_r8.entity AS entity,
  C_sn_r8.hops AS hops,
  C_sn_r8.stake AS stake
FROM
  t_0_C_sn_r8 AS C_sn_r8
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t8

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t9;
CREATE TABLE synalog_home.synalog_home.C_sn_t9 AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f11 AS (SELECT * FROM (
  
    SELECT
      C_sn_t8.owner AS owner,
      Own.owned AS entity,
      ((C_sn_t8.hops) + (1)) AS hops,
      ((C_sn_t8.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_t8 AS C_sn_t8, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_t8.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r9 AS (SELECT
  C_MultBodyAggAux_f11.owner AS owner,
  C_MultBodyAggAux_f11.entity AS entity,
  C_MultBodyAggAux_f11.hops AS hops,
  C_MultBodyAggAux_f11.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f11 AS C_MultBodyAggAux_f11
GROUP BY 1, 2, 3, 4)
SELECT
  C_sn_r9.owner AS owner,
  C_sn_r9.entity AS entity,
  C_sn_r9.hops AS hops,
  C_sn_r9.stake AS stake
FROM
  t_0_C_sn_r9 AS C_sn_r9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t9

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_full;
CREATE TABLE synalog_home.synalog_home.C_sn_full AS SELECT * FROM (
  
    SELECT
      C_sn_delta.owner AS owner,
      C_sn_delta.entity AS entity,
      C_sn_delta.hops AS hops,
      C_sn_delta.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
   UNION ALL
  
    SELECT
      C_sn_t1.owner AS owner,
      C_sn_t1.entity AS entity,
      C_sn_t1.hops AS hops,
      C_sn_t1.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t1 AS C_sn_t1
   UNION ALL
  
    SELECT
      C_sn_t2.owner AS owner,
      C_sn_t2.entity AS entity,
      C_sn_t2.hops AS hops,
      C_sn_t2.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t2 AS C_sn_t2
   UNION ALL
  
    SELECT
      C_sn_t3.owner AS owner,
      C_sn_t3.entity AS entity,
      C_sn_t3.hops AS hops,
      C_sn_t3.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t3 AS C_sn_t3
   UNION ALL
  
    SELECT
      C_sn_t4.owner AS owner,
      C_sn_t4.entity AS entity,
      C_sn_t4.hops AS hops,
      C_sn_t4.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t4 AS C_sn_t4
   UNION ALL
  
    SELECT
      C_sn_t5.owner AS owner,
      C_sn_t5.entity AS entity,
      C_sn_t5.hops AS hops,
      C_sn_t5.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t5 AS C_sn_t5
   UNION ALL
  
    SELECT
      C_sn_t6.owner AS owner,
      C_sn_t6.entity AS entity,
      C_sn_t6.hops AS hops,
      C_sn_t6.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t6 AS C_sn_t6
   UNION ALL
  
    SELECT
      C_sn_t7.owner AS owner,
      C_sn_t7.entity AS entity,
      C_sn_t7.hops AS hops,
      C_sn_t7.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t7 AS C_sn_t7
   UNION ALL
  
    SELECT
      C_sn_t8.owner AS owner,
      C_sn_t8.entity AS entity,
      C_sn_t8.hops AS hops,
      C_sn_t8.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t8 AS C_sn_t8
   UNION ALL
  
    SELECT
      C_sn_t9.owner AS owner,
      C_sn_t9.entity AS entity,
      C_sn_t9.hops AS hops,
      C_sn_t9.stake AS stake
    FROM
      synalog_home.synalog_home.C_sn_t9 AS C_sn_t9
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.C_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      C_sn_delta.owner AS owner,
      Own.owned AS entity,
      ((C_sn_delta.hops) + (1)) AS hops,
      ((C_sn_delta.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_delta.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f12.owner AS owner,
  C_MultBodyAggAux_f12.entity AS entity,
  C_MultBodyAggAux_f12.hops AS hops,
  C_MultBodyAggAux_f12.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f12 AS C_MultBodyAggAux_f12
GROUP BY 1, 2, 3, 4)
SELECT
  synalog_computed.synalog_v2 AS owner,
  synalog_computed.synalog_v3 AS entity,
  synalog_computed.synalog_v0 AS hops,
  synalog_computed.synalog_v1 AS stake
FROM
  (WITH synalog_read0 AS (
    SELECT
      C_sn_step.hops AS synalog_v0,
      C_sn_step.stake AS synalog_v1,
      C_sn_step.owner AS synalog_v2,
      C_sn_step.entity AS synalog_v3
    FROM
      t_0_C_sn_step AS C_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_read0.synalog_v3 AS synalog_v3, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1,
      synalog_outer.synalog_h2 AS synalog_h2,
      synalog_outer.synalog_h3 AS synalog_h3
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1, synalog_v2 AS synalog_k2, JSON_FORMAT(CAST(ARRAY[synalog_v2] AS JSON)) AS synalog_h2, synalog_v3 AS synalog_k3, JSON_FORMAT(CAST(ARRAY[synalog_v3] AS JSON)) AS synalog_h3 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.C_sn_full AS C_sn_full
    WHERE
      (C_sn_full.owner IS NOT DISTINCT FROM synalog_outer.synalog_k2) AND
      (C_sn_full.entity IS NOT DISTINCT FROM synalog_outer.synalog_k3) AND
      (C_sn_full.hops IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (C_sn_full.stake IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1, synalog_outer.synalog_h2, synalog_outer.synalog_h3
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON)) AND synalog_s0.synalog_h2 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v2] AS JSON)) AND synalog_s0.synalog_h3 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v3] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2, 3, 4;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      C_sn_new.owner AS owner,
      Own.owned AS entity,
      ((C_sn_new.hops) + (1)) AS hops,
      ((C_sn_new.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_new.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.owner AS owner,
  C_MultBodyAggAux_f1.entity AS entity,
  C_MultBodyAggAux_f1.hops AS hops,
  C_MultBodyAggAux_f1.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2, 3, 4)
SELECT
  synalog_computed.synalog_v2 AS owner,
  synalog_computed.synalog_v3 AS entity,
  synalog_computed.synalog_v0 AS hops,
  synalog_computed.synalog_v1 AS stake
FROM
  (WITH synalog_read0 AS (
    SELECT
      C_sn_back_step.hops AS synalog_v0,
      C_sn_back_step.stake AS synalog_v1,
      C_sn_back_step.owner AS synalog_v2,
      C_sn_back_step.entity AS synalog_v3
    FROM
      t_0_C_sn_back_step AS C_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_read0.synalog_v3 AS synalog_v3, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1,
      synalog_outer.synalog_h2 AS synalog_h2,
      synalog_outer.synalog_h3 AS synalog_h3
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1, synalog_v2 AS synalog_k2, JSON_FORMAT(CAST(ARRAY[synalog_v2] AS JSON)) AS synalog_h2, synalog_v3 AS synalog_k3, JSON_FORMAT(CAST(ARRAY[synalog_v3] AS JSON)) AS synalog_h3 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.C_sn_full AS C_sn_full
    WHERE
      (C_sn_full.owner IS NOT DISTINCT FROM synalog_outer.synalog_k2) AND
      (C_sn_full.entity IS NOT DISTINCT FROM synalog_outer.synalog_k3) AND
      (C_sn_full.hops IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (C_sn_full.stake IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1, synalog_outer.synalog_h2, synalog_outer.synalog_h3
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON)) AND synalog_s0.synalog_h2 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v2] AS JSON)) AND synalog_s0.synalog_h3 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v3] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2, 3, 4;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      C_sn_delta.owner AS owner,
      Own.owned AS entity,
      ((C_sn_delta.hops) + (1)) AS hops,
      ((C_sn_delta.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_delta.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f12.owner AS owner,
  C_MultBodyAggAux_f12.entity AS entity,
  C_MultBodyAggAux_f12.hops AS hops,
  C_MultBodyAggAux_f12.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f12 AS C_MultBodyAggAux_f12
GROUP BY 1, 2, 3, 4)
SELECT
  synalog_computed.synalog_v2 AS owner,
  synalog_computed.synalog_v3 AS entity,
  synalog_computed.synalog_v0 AS hops,
  synalog_computed.synalog_v1 AS stake
FROM
  (WITH synalog_read0 AS (
    SELECT
      C_sn_step.hops AS synalog_v0,
      C_sn_step.stake AS synalog_v1,
      C_sn_step.owner AS synalog_v2,
      C_sn_step.entity AS synalog_v3
    FROM
      t_0_C_sn_step AS C_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_read0.synalog_v3 AS synalog_v3, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1,
      synalog_outer.synalog_h2 AS synalog_h2,
      synalog_outer.synalog_h3 AS synalog_h3
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1, synalog_v2 AS synalog_k2, JSON_FORMAT(CAST(ARRAY[synalog_v2] AS JSON)) AS synalog_h2, synalog_v3 AS synalog_k3, JSON_FORMAT(CAST(ARRAY[synalog_v3] AS JSON)) AS synalog_h3 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.C_sn_full AS C_sn_full
    WHERE
      (C_sn_full.owner IS NOT DISTINCT FROM synalog_outer.synalog_k2) AND
      (C_sn_full.entity IS NOT DISTINCT FROM synalog_outer.synalog_k3) AND
      (C_sn_full.hops IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (C_sn_full.stake IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1, synalog_outer.synalog_h2, synalog_outer.synalog_h3
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON)) AND synalog_s0.synalog_h2 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v2] AS JSON)) AND synalog_s0.synalog_h3 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v3] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2, 3, 4;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_2_Own AS (SELECT * FROM (
  
    SELECT
      'a' AS owner,
      'b' AS owned,
      50 AS percent
   UNION ALL
  
    SELECT
      'b' AS owner,
      'c' AS owned,
      40 AS percent
   UNION ALL
  
    SELECT
      'c' AS owner,
      'a' AS owned,
      10 AS percent
  
) AS UNUSED_TABLE_NAME  ),
t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      C_sn_new.owner AS owner,
      Own.owned AS entity,
      ((C_sn_new.hops) + (1)) AS hops,
      ((C_sn_new.stake) * ((CAST(Own.percent AS DOUBLE) / NULLIF(100, 0)))) AS stake
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new, t_2_Own AS Own
    WHERE
      (Own.owner = C_sn_new.entity)
   UNION ALL
  
    SELECT
      t_2_Own.owner AS owner,
      t_2_Own.owned AS entity,
      1 AS hops,
      t_2_Own.percent AS stake
    FROM
      t_2_Own
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.owner AS owner,
  C_MultBodyAggAux_f1.entity AS entity,
  C_MultBodyAggAux_f1.hops AS hops,
  C_MultBodyAggAux_f1.stake AS stake
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2, 3, 4)
SELECT
  synalog_computed.synalog_v2 AS owner,
  synalog_computed.synalog_v3 AS entity,
  synalog_computed.synalog_v0 AS hops,
  synalog_computed.synalog_v1 AS stake
FROM
  (WITH synalog_read0 AS (
    SELECT
      C_sn_back_step.hops AS synalog_v0,
      C_sn_back_step.stake AS synalog_v1,
      C_sn_back_step.owner AS synalog_v2,
      C_sn_back_step.entity AS synalog_v3
    FROM
      t_0_C_sn_back_step AS C_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_read0.synalog_v3 AS synalog_v3, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1,
      synalog_outer.synalog_h2 AS synalog_h2,
      synalog_outer.synalog_h3 AS synalog_h3
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1, synalog_v2 AS synalog_k2, JSON_FORMAT(CAST(ARRAY[synalog_v2] AS JSON)) AS synalog_h2, synalog_v3 AS synalog_k3, JSON_FORMAT(CAST(ARRAY[synalog_v3] AS JSON)) AS synalog_h3 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.C_sn_full AS C_sn_full
    WHERE
      (C_sn_full.owner IS NOT DISTINCT FROM synalog_outer.synalog_k2) AND
      (C_sn_full.entity IS NOT DISTINCT FROM synalog_outer.synalog_k3) AND
      (C_sn_full.hops IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (C_sn_full.stake IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1, synalog_outer.synalog_h2, synalog_outer.synalog_h3
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON)) AND synalog_s0.synalog_h2 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v2] AS JSON)) AND synalog_s0.synalog_h3 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v3] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2, 3, 4;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

SELECT
  C_sn_full.owner AS owner,
  C_sn_full.entity AS entity,
  C_sn_full.hops AS hops,
  C_sn_full.stake AS stake
FROM
  synalog_home.synalog_home.C_sn_full AS C_sn_full ORDER BY hops, owner, entity;