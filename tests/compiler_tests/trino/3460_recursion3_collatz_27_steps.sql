-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_0_C_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  C_MultBodyAggAux_f2.i AS i,
  C_MultBodyAggAux_f2.x AS x
FROM
  t_0_C_MultBodyAggAux_f2 AS C_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.synalog_home.C_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t0;
CREATE TABLE synalog_home.synalog_home.C_sn_t0 AS SELECT
  C_sn_delta.i AS i,
  C_sn_delta.x AS x
FROM
  synalog_home.synalog_home.C_sn_delta AS C_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t1;
CREATE TABLE synalog_home.synalog_home.C_sn_t1 AS WITH t_1_C_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_t0.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_t0.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_t0.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_t0.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_t0.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_t0.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_t0 AS C_sn_t0
    WHERE
      (C_sn_t0.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r1 AS (SELECT
  C_MultBodyAggAux_f3.i AS i,
  C_MultBodyAggAux_f3.x AS x
FROM
  t_1_C_MultBodyAggAux_f3 AS C_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  C_sn_r1.i AS i,
  C_sn_r1.x AS x
FROM
  t_0_C_sn_r1 AS C_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t2;
CREATE TABLE synalog_home.synalog_home.C_sn_t2 AS WITH t_1_C_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_t1.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_t1.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_t1.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_t1.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_t1.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_t1.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_t1 AS C_sn_t1
    WHERE
      (C_sn_t1.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r2 AS (SELECT
  C_MultBodyAggAux_f4.i AS i,
  C_MultBodyAggAux_f4.x AS x
FROM
  t_1_C_MultBodyAggAux_f4 AS C_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  C_sn_r2.i AS i,
  C_sn_r2.x AS x
FROM
  t_0_C_sn_r2 AS C_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t3;
CREATE TABLE synalog_home.synalog_home.C_sn_t3 AS WITH t_1_C_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_t2.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_t2.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_t2.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_t2.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_t2.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_t2.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_t2 AS C_sn_t2
    WHERE
      (C_sn_t2.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r3 AS (SELECT
  C_MultBodyAggAux_f5.i AS i,
  C_MultBodyAggAux_f5.x AS x
FROM
  t_1_C_MultBodyAggAux_f5 AS C_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  C_sn_r3.i AS i,
  C_sn_r3.x AS x
FROM
  t_0_C_sn_r3 AS C_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t4;
CREATE TABLE synalog_home.synalog_home.C_sn_t4 AS WITH t_1_C_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_t3.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_t3.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_t3.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_t3.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_t3.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_t3.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_t3 AS C_sn_t3
    WHERE
      (C_sn_t3.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r4 AS (SELECT
  C_MultBodyAggAux_f6.i AS i,
  C_MultBodyAggAux_f6.x AS x
FROM
  t_1_C_MultBodyAggAux_f6 AS C_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  C_sn_r4.i AS i,
  C_sn_r4.x AS x
FROM
  t_0_C_sn_r4 AS C_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t4

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_t5;
CREATE TABLE synalog_home.synalog_home.C_sn_t5 AS WITH t_1_C_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_t4.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_t4.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_t4.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_t4.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_t4.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_t4.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_t4 AS C_sn_t4
    WHERE
      (C_sn_t4.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_r5 AS (SELECT
  C_MultBodyAggAux_f7.i AS i,
  C_MultBodyAggAux_f7.x AS x
FROM
  t_1_C_MultBodyAggAux_f7 AS C_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  C_sn_r5.i AS i,
  C_sn_r5.x AS x
FROM
  t_0_C_sn_r5 AS C_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.C_sn_t5

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_full;
CREATE TABLE synalog_home.synalog_home.C_sn_full AS SELECT * FROM (
  
    SELECT
      C_sn_delta.i AS i,
      C_sn_delta.x AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
   UNION ALL
  
    SELECT
      C_sn_t1.i AS i,
      C_sn_t1.x AS x
    FROM
      synalog_home.synalog_home.C_sn_t1 AS C_sn_t1
   UNION ALL
  
    SELECT
      C_sn_t2.i AS i,
      C_sn_t2.x AS x
    FROM
      synalog_home.synalog_home.C_sn_t2 AS C_sn_t2
   UNION ALL
  
    SELECT
      C_sn_t3.i AS i,
      C_sn_t3.x AS x
    FROM
      synalog_home.synalog_home.C_sn_t3 AS C_sn_t3
   UNION ALL
  
    SELECT
      C_sn_t4.i AS i,
      C_sn_t4.x AS x
    FROM
      synalog_home.synalog_home.C_sn_t4 AS C_sn_t4
   UNION ALL
  
    SELECT
      C_sn_t5.i AS i,
      C_sn_t5.x AS x
    FROM
      synalog_home.synalog_home.C_sn_t5 AS C_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.C_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_new;
CREATE TABLE synalog_home.synalog_home.C_sn_new AS WITH t_1_C_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_delta.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_delta.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_delta.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_delta.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_delta.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_delta AS C_sn_delta
    WHERE
      (C_sn_delta.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_step AS (SELECT
  C_MultBodyAggAux_f8.i AS i,
  C_MultBodyAggAux_f8.x AS x
FROM
  t_1_C_MultBodyAggAux_f8 AS C_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  C_sn_step.i AS i,
  C_sn_step.x AS x
FROM
  t_0_C_sn_step AS C_sn_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.C_sn_delta;
CREATE TABLE synalog_home.synalog_home.C_sn_delta AS WITH t_1_C_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((C_sn_new.i) + (1)) AS i,
      CASE WHEN ((MOD(C_sn_new.x, NULLIF(2, 0))) = 0) THEN CAST((CASE WHEN ((C_sn_new.x) < 0) <> ((2) < 0) THEN CEIL(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(C_sn_new.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (C_sn_new.x))) + (1)) END AS x
    FROM
      synalog_home.synalog_home.C_sn_new AS C_sn_new
    WHERE
      (C_sn_new.x != 1)
   UNION ALL
  
    SELECT
      0 AS i,
      27 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C_sn_back_step AS (SELECT
  C_MultBodyAggAux_f1.i AS i,
  C_MultBodyAggAux_f1.x AS x
FROM
  t_1_C_MultBodyAggAux_f1 AS C_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  C_sn_back_step.i AS i,
  C_sn_back_step.x AS x
FROM
  t_0_C_sn_back_step AS C_sn_back_step
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    synalog_home.synalog_home.C_sn_full AS C_sn_full
  WHERE
    (C_sn_full.i IS NOT DISTINCT FROM C_sn_back_step.i) AND
    (C_sn_full.x IS NOT DISTINCT FROM C_sn_back_step.x)) IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.C_sn_full SELECT * FROM synalog_home.synalog_home.C_sn_delta;

SELECT
  MAX(C_sn_full.i) AS n
FROM
  synalog_home.synalog_home.C_sn_full AS C_sn_full;