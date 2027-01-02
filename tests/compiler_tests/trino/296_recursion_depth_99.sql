-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_0_Reach_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      0 AS y
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Reach_MultBodyAggAux_f2.y AS y
FROM
  t_0_Reach_MultBodyAggAux_f2 AS Reach_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.Reach_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t0;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t0 AS SELECT
  Reach_sn_delta.y AS y
FROM
  synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t1;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t1 AS WITH t_1_Reach_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_9) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_t0 AS Reach_sn_t0, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_9)
    WHERE
      (Reach_sn_t0.y = x_9)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r1 AS (SELECT
  Reach_MultBodyAggAux_f3.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f3 AS Reach_MultBodyAggAux_f3
GROUP BY 1)
SELECT
  Reach_sn_r1.y AS y
FROM
  t_0_Reach_sn_r1 AS Reach_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t2;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t2 AS WITH t_1_Reach_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_9) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_t1 AS Reach_sn_t1, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_9)
    WHERE
      (Reach_sn_t1.y = x_9)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r2 AS (SELECT
  Reach_MultBodyAggAux_f4.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f4 AS Reach_MultBodyAggAux_f4
GROUP BY 1)
SELECT
  Reach_sn_r2.y AS y
FROM
  t_0_Reach_sn_r2 AS Reach_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_t3;
CREATE TABLE synalog_home.synalog_home.Reach_sn_t3 AS WITH t_1_Reach_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_9) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_t2 AS Reach_sn_t2, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_9)
    WHERE
      (Reach_sn_t2.y = x_9)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r3 AS (SELECT
  Reach_MultBodyAggAux_f5.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f5 AS Reach_MultBodyAggAux_f5
GROUP BY 1)
SELECT
  Reach_sn_r3.y AS y
FROM
  t_0_Reach_sn_r3 AS Reach_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Reach_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_full;
CREATE TABLE synalog_home.synalog_home.Reach_sn_full AS SELECT * FROM (
  
    SELECT
      Reach_sn_delta.y AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta
   UNION ALL
  
    SELECT
      Reach_sn_t1.y AS y
    FROM
      synalog_home.synalog_home.Reach_sn_t1 AS Reach_sn_t1
   UNION ALL
  
    SELECT
      Reach_sn_t2.y AS y
    FROM
      synalog_home.synalog_home.Reach_sn_t2 AS Reach_sn_t2
   UNION ALL
  
    SELECT
      Reach_sn_t3.y AS y
    FROM
      synalog_home.synalog_home.Reach_sn_t3 AS Reach_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.Reach_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_delta;
CREATE TABLE synalog_home.synalog_home.Reach_sn_delta AS WITH t_1_Reach_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_new AS Reach_sn_new, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_new.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step AS (SELECT
  Reach_MultBodyAggAux_f1.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f1 AS Reach_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_back_step AS Reach_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Reach_sn_new;
CREATE TABLE synalog_home.synalog_home.Reach_sn_new AS WITH t_1_Reach_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      0 AS y
   UNION ALL
  
    SELECT
      ((x_10) + (1)) AS y
    FROM
      synalog_home.synalog_home.Reach_sn_delta AS Reach_sn_delta, UNNEST(TRANSFORM(FILTER(SEQUENCE(0, 200), x -> x < 200), synalog_e -> ROW(synalog_e))) as pushkin(x_10)
    WHERE
      (Reach_sn_delta.y = x_10)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step AS (SELECT
  Reach_MultBodyAggAux_f6.y AS y
FROM
  t_1_Reach_MultBodyAggAux_f6 AS Reach_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS y
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step.y AS synalog_v0
    FROM
      t_0_Reach_sn_step AS Reach_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full
    WHERE
      (Reach_sn_full.y IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Reach_sn_full SELECT * FROM synalog_home.synalog_home.Reach_sn_new;

SELECT
  MAX(Reach_sn_full.y) AS m
FROM
  synalog_home.synalog_home.Reach_sn_full AS Reach_sn_full;