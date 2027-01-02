-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_delta;
CREATE TABLE synalog_home.synalog_home.Down_sn_delta AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Down_MultBodyAggAux_f2.a AS a,
  Down_MultBodyAggAux_f2.b AS b
FROM
  t_0_Down_MultBodyAggAux_f2 AS Down_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.synalog_home.Down_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_t0;
CREATE TABLE synalog_home.synalog_home.Down_sn_t0 AS SELECT
  Down_sn_delta.a AS a,
  Down_sn_delta.b AS b
FROM
  synalog_home.synalog_home.Down_sn_delta AS Down_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Down_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_t1;
CREATE TABLE synalog_home.synalog_home.Down_sn_t1 AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t0.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t0 AS Down_sn_t0, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t0.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r1 AS (SELECT
  Down_MultBodyAggAux_f3.a AS a,
  Down_MultBodyAggAux_f3.b AS b
FROM
  t_1_Down_MultBodyAggAux_f3 AS Down_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Down_sn_r1.a AS a,
  Down_sn_r1.b AS b
FROM
  t_0_Down_sn_r1 AS Down_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Down_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_t2;
CREATE TABLE synalog_home.synalog_home.Down_sn_t2 AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t1.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t1 AS Down_sn_t1, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t1.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r2 AS (SELECT
  Down_MultBodyAggAux_f4.a AS a,
  Down_MultBodyAggAux_f4.b AS b
FROM
  t_1_Down_MultBodyAggAux_f4 AS Down_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Down_sn_r2.a AS a,
  Down_sn_r2.b AS b
FROM
  t_0_Down_sn_r2 AS Down_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Down_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_t3;
CREATE TABLE synalog_home.synalog_home.Down_sn_t3 AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t2.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t2 AS Down_sn_t2, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t2.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r3 AS (SELECT
  Down_MultBodyAggAux_f5.a AS a,
  Down_MultBodyAggAux_f5.b AS b
FROM
  t_1_Down_MultBodyAggAux_f5 AS Down_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Down_sn_r3.a AS a,
  Down_sn_r3.b AS b
FROM
  t_0_Down_sn_r3 AS Down_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Down_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_t4;
CREATE TABLE synalog_home.synalog_home.Down_sn_t4 AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t3.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t3 AS Down_sn_t3, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t3.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r4 AS (SELECT
  Down_MultBodyAggAux_f6.a AS a,
  Down_MultBodyAggAux_f6.b AS b
FROM
  t_1_Down_MultBodyAggAux_f6 AS Down_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Down_sn_r4.a AS a,
  Down_sn_r4.b AS b
FROM
  t_0_Down_sn_r4 AS Down_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Down_sn_t4

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_t5;
CREATE TABLE synalog_home.synalog_home.Down_sn_t5 AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_t4.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t4 AS Down_sn_t4, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_t4.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_r5 AS (SELECT
  Down_MultBodyAggAux_f7.a AS a,
  Down_MultBodyAggAux_f7.b AS b
FROM
  t_1_Down_MultBodyAggAux_f7 AS Down_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Down_sn_r5.a AS a,
  Down_sn_r5.b AS b
FROM
  t_0_Down_sn_r5 AS Down_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Down_sn_t5

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_full;
CREATE TABLE synalog_home.synalog_home.Down_sn_full AS SELECT * FROM (
  
    SELECT
      Down_sn_delta.a AS a,
      Down_sn_delta.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_delta AS Down_sn_delta
   UNION ALL
  
    SELECT
      Down_sn_t1.a AS a,
      Down_sn_t1.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t1 AS Down_sn_t1
   UNION ALL
  
    SELECT
      Down_sn_t2.a AS a,
      Down_sn_t2.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t2 AS Down_sn_t2
   UNION ALL
  
    SELECT
      Down_sn_t3.a AS a,
      Down_sn_t3.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t3 AS Down_sn_t3
   UNION ALL
  
    SELECT
      Down_sn_t4.a AS a,
      Down_sn_t4.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t4 AS Down_sn_t4
   UNION ALL
  
    SELECT
      Down_sn_t5.a AS a,
      Down_sn_t5.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_t5 AS Down_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.Down_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_new;
CREATE TABLE synalog_home.synalog_home.Down_sn_new AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_delta.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_delta AS Down_sn_delta, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_step AS (SELECT
  Down_MultBodyAggAux_f8.a AS a,
  Down_MultBodyAggAux_f8.b AS b
FROM
  t_1_Down_MultBodyAggAux_f8 AS Down_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Down_sn_step.a AS synalog_v0,
      Down_sn_step.b AS synalog_v1
    FROM
      t_0_Down_sn_step AS Down_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Down_sn_full AS Down_sn_full
    WHERE
      (Down_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Down_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Down_sn_full SELECT * FROM synalog_home.synalog_home.Down_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_delta;
CREATE TABLE synalog_home.synalog_home.Down_sn_delta AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_new.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_new AS Down_sn_new, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_back_step AS (SELECT
  Down_MultBodyAggAux_f1.a AS a,
  Down_MultBodyAggAux_f1.b AS b
FROM
  t_1_Down_MultBodyAggAux_f1 AS Down_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Down_sn_back_step.a AS synalog_v0,
      Down_sn_back_step.b AS synalog_v1
    FROM
      t_0_Down_sn_back_step AS Down_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Down_sn_full AS Down_sn_full
    WHERE
      (Down_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Down_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Down_sn_full SELECT * FROM synalog_home.synalog_home.Down_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_new;
CREATE TABLE synalog_home.synalog_home.Down_sn_new AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_delta.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_delta AS Down_sn_delta, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_step AS (SELECT
  Down_MultBodyAggAux_f8.a AS a,
  Down_MultBodyAggAux_f8.b AS b
FROM
  t_1_Down_MultBodyAggAux_f8 AS Down_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Down_sn_step.a AS synalog_v0,
      Down_sn_step.b AS synalog_v1
    FROM
      t_0_Down_sn_step AS Down_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Down_sn_full AS Down_sn_full
    WHERE
      (Down_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Down_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Down_sn_full SELECT * FROM synalog_home.synalog_home.Down_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_delta;
CREATE TABLE synalog_home.synalog_home.Down_sn_delta AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_new.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_new AS Down_sn_new, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_back_step AS (SELECT
  Down_MultBodyAggAux_f1.a AS a,
  Down_MultBodyAggAux_f1.b AS b
FROM
  t_1_Down_MultBodyAggAux_f1 AS Down_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Down_sn_back_step.a AS synalog_v0,
      Down_sn_back_step.b AS synalog_v1
    FROM
      t_0_Down_sn_back_step AS Down_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Down_sn_full AS Down_sn_full
    WHERE
      (Down_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Down_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Down_sn_full SELECT * FROM synalog_home.synalog_home.Down_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_new;
CREATE TABLE synalog_home.synalog_home.Down_sn_new AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_delta.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_delta AS Down_sn_delta, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_step AS (SELECT
  Down_MultBodyAggAux_f8.a AS a,
  Down_MultBodyAggAux_f8.b AS b
FROM
  t_1_Down_MultBodyAggAux_f8 AS Down_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Down_sn_step.a AS synalog_v0,
      Down_sn_step.b AS synalog_v1
    FROM
      t_0_Down_sn_step AS Down_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Down_sn_full AS Down_sn_full
    WHERE
      (Down_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Down_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Down_sn_full SELECT * FROM synalog_home.synalog_home.Down_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Down_sn_delta;
CREATE TABLE synalog_home.synalog_home.Down_sn_delta AS WITH t_1_Influenced AS (SELECT * FROM (
  
    SELECT
      'austen' AS a,
      'tolkien' AS b
   UNION ALL
  
    SELECT
      'tolkien' AS a,
      'herbert' AS b
   UNION ALL
  
    SELECT
      'herbert' AS a,
      'gibson' AS b
   UNION ALL
  
    SELECT
      'asimov' AS a,
      'herbert' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Down_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Influenced.a AS a,
      Influenced.b AS b
    FROM
      t_1_Influenced AS Influenced
   UNION ALL
  
    SELECT
      Down_sn_new.a AS a,
      t_2_Influenced.b AS b
    FROM
      synalog_home.synalog_home.Down_sn_new AS Down_sn_new, t_1_Influenced AS t_2_Influenced
    WHERE
      (t_2_Influenced.a = Down_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Down_sn_back_step AS (SELECT
  Down_MultBodyAggAux_f1.a AS a,
  Down_MultBodyAggAux_f1.b AS b
FROM
  t_1_Down_MultBodyAggAux_f1 AS Down_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Down_sn_back_step.a AS synalog_v0,
      Down_sn_back_step.b AS synalog_v1
    FROM
      t_0_Down_sn_back_step AS Down_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Down_sn_full AS Down_sn_full
    WHERE
      (Down_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Down_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Down_sn_full SELECT * FROM synalog_home.synalog_home.Down_sn_delta;

WITH t_0_Book AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'The Hobbit' AS title,
      'tolkien' AS author,
      1937 AS year
   UNION ALL
  
    SELECT
      2 AS id,
      'The Fellowship' AS title,
      'tolkien' AS author,
      1954 AS year
   UNION ALL
  
    SELECT
      3 AS id,
      'The Two Towers' AS title,
      'tolkien' AS author,
      1954 AS year
   UNION ALL
  
    SELECT
      4 AS id,
      'Dune' AS title,
      'herbert' AS author,
      1965 AS year
   UNION ALL
  
    SELECT
      5 AS id,
      'Dune Messiah' AS title,
      'herbert' AS author,
      1969 AS year
   UNION ALL
  
    SELECT
      6 AS id,
      'Emma' AS title,
      'austen' AS author,
      1815 AS year
   UNION ALL
  
    SELECT
      7 AS id,
      'Persuasion' AS title,
      'austen' AS author,
      1817 AS year
   UNION ALL
  
    SELECT
      8 AS id,
      'Neuromancer' AS title,
      'gibson' AS author,
      1984 AS year
   UNION ALL
  
    SELECT
      9 AS id,
      'Count Zero' AS title,
      'gibson' AS author,
      1986 AS year
   UNION ALL
  
    SELECT
      10 AS id,
      'Foundation' AS title,
      'asimov' AS author,
      1951 AS year
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Book.title AS title
FROM
  synalog_home.synalog_home.Down_sn_full AS Down_sn_full, t_0_Book AS Book
WHERE
  ('austen' = Down_sn_full.a) AND
  (Book.author = Down_sn_full.b) ORDER BY title;