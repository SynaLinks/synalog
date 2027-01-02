-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_0_S_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S_MultBodyAggAux_f2.rest AS rest,
  S_MultBodyAggAux_f2.sum AS sum
FROM
  t_0_S_MultBodyAggAux_f2 AS S_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.synalog_home.S_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t0;
CREATE TABLE synalog_home.synalog_home.S_sn_t0 AS SELECT
  S_sn_delta.rest AS rest,
  S_sn_delta.sum AS sum
FROM
  synalog_home.synalog_home.S_sn_delta AS S_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t1;
CREATE TABLE synalog_home.synalog_home.S_sn_t1 AS WITH t_1_S_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      (S_sn_t0.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_t0.sum) + ((MOD(S_sn_t0.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_t0 AS S_sn_t0
    WHERE
      (S_sn_t0.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r1 AS (SELECT
  S_MultBodyAggAux_f3.rest AS rest,
  S_MultBodyAggAux_f3.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f3 AS S_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  S_sn_r1.rest AS rest,
  S_sn_r1.sum AS sum
FROM
  t_0_S_sn_r1 AS S_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t2;
CREATE TABLE synalog_home.synalog_home.S_sn_t2 AS WITH t_1_S_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      (S_sn_t1.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_t1.sum) + ((MOD(S_sn_t1.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_t1 AS S_sn_t1
    WHERE
      (S_sn_t1.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r2 AS (SELECT
  S_MultBodyAggAux_f4.rest AS rest,
  S_MultBodyAggAux_f4.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f4 AS S_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  S_sn_r2.rest AS rest,
  S_sn_r2.sum AS sum
FROM
  t_0_S_sn_r2 AS S_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t3;
CREATE TABLE synalog_home.synalog_home.S_sn_t3 AS WITH t_1_S_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      (S_sn_t2.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_t2.sum) + ((MOD(S_sn_t2.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_t2 AS S_sn_t2
    WHERE
      (S_sn_t2.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r3 AS (SELECT
  S_MultBodyAggAux_f5.rest AS rest,
  S_MultBodyAggAux_f5.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f5 AS S_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  S_sn_r3.rest AS rest,
  S_sn_r3.sum AS sum
FROM
  t_0_S_sn_r3 AS S_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t4;
CREATE TABLE synalog_home.synalog_home.S_sn_t4 AS WITH t_1_S_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      (S_sn_t3.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_t3.sum) + ((MOD(S_sn_t3.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_t3 AS S_sn_t3
    WHERE
      (S_sn_t3.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r4 AS (SELECT
  S_MultBodyAggAux_f6.rest AS rest,
  S_MultBodyAggAux_f6.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f6 AS S_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  S_sn_r4.rest AS rest,
  S_sn_r4.sum AS sum
FROM
  t_0_S_sn_r4 AS S_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t4

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t5;
CREATE TABLE synalog_home.synalog_home.S_sn_t5 AS WITH t_1_S_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      (S_sn_t4.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_t4.sum) + ((MOD(S_sn_t4.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_t4 AS S_sn_t4
    WHERE
      (S_sn_t4.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r5 AS (SELECT
  S_MultBodyAggAux_f7.rest AS rest,
  S_MultBodyAggAux_f7.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f7 AS S_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  S_sn_r5.rest AS rest,
  S_sn_r5.sum AS sum
FROM
  t_0_S_sn_r5 AS S_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t5

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_full;
CREATE TABLE synalog_home.synalog_home.S_sn_full AS SELECT * FROM (
  
    SELECT
      S_sn_delta.rest AS rest,
      S_sn_delta.sum AS sum
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta
   UNION ALL
  
    SELECT
      S_sn_t1.rest AS rest,
      S_sn_t1.sum AS sum
    FROM
      synalog_home.synalog_home.S_sn_t1 AS S_sn_t1
   UNION ALL
  
    SELECT
      S_sn_t2.rest AS rest,
      S_sn_t2.sum AS sum
    FROM
      synalog_home.synalog_home.S_sn_t2 AS S_sn_t2
   UNION ALL
  
    SELECT
      S_sn_t3.rest AS rest,
      S_sn_t3.sum AS sum
    FROM
      synalog_home.synalog_home.S_sn_t3 AS S_sn_t3
   UNION ALL
  
    SELECT
      S_sn_t4.rest AS rest,
      S_sn_t4.sum AS sum
    FROM
      synalog_home.synalog_home.S_sn_t4 AS S_sn_t4
   UNION ALL
  
    SELECT
      S_sn_t5.rest AS rest,
      S_sn_t5.sum AS sum
    FROM
      synalog_home.synalog_home.S_sn_t5 AS S_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.S_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_new;
CREATE TABLE synalog_home.synalog_home.S_sn_new AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (S_sn_delta.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_delta.sum) + ((MOD(S_sn_delta.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_step.rest AS synalog_v0,
      S_sn_step.sum AS synalog_v1
    FROM
      t_0_S_sn_step AS S_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (S_sn_new.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_new.sum) + ((MOD(S_sn_new.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_back_step.rest AS synalog_v0,
      S_sn_back_step.sum AS synalog_v1
    FROM
      t_0_S_sn_back_step AS S_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_new;
CREATE TABLE synalog_home.synalog_home.S_sn_new AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (S_sn_delta.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_delta.sum) + ((MOD(S_sn_delta.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_step.rest AS synalog_v0,
      S_sn_step.sum AS synalog_v1
    FROM
      t_0_S_sn_step AS S_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (S_sn_new.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_new.sum) + ((MOD(S_sn_new.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_back_step.rest AS synalog_v0,
      S_sn_back_step.sum AS synalog_v1
    FROM
      t_0_S_sn_back_step AS S_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_new;
CREATE TABLE synalog_home.synalog_home.S_sn_new AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (S_sn_delta.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_delta.sum) + ((MOD(S_sn_delta.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_step.rest AS synalog_v0,
      S_sn_step.sum AS synalog_v1
    FROM
      t_0_S_sn_step AS S_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (S_sn_new.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_new.sum) + ((MOD(S_sn_new.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_back_step.rest AS synalog_v0,
      S_sn_back_step.sum AS synalog_v1
    FROM
      t_0_S_sn_back_step AS S_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_new;
CREATE TABLE synalog_home.synalog_home.S_sn_new AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (S_sn_delta.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_delta.sum) + ((MOD(S_sn_delta.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_step.rest AS synalog_v0,
      S_sn_step.sum AS synalog_v1
    FROM
      t_0_S_sn_step AS S_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (S_sn_new.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_new.sum) + ((MOD(S_sn_new.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_back_step.rest AS synalog_v0,
      S_sn_back_step.sum AS synalog_v1
    FROM
      t_0_S_sn_back_step AS S_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_new;
CREATE TABLE synalog_home.synalog_home.S_sn_new AS WITH t_1_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (S_sn_delta.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_delta.sum) + ((MOD(S_sn_delta.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta
    WHERE
      (S_sn_delta.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f8.rest AS rest,
  S_MultBodyAggAux_f8.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_step.rest AS synalog_v0,
      S_sn_step.sum AS synalog_v1
    FROM
      t_0_S_sn_step AS S_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_1_S_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (S_sn_new.rest) / NULLIF(10, 0) AS rest,
      ((S_sn_new.sum) + ((MOD(S_sn_new.rest, NULLIF(10, 0))))) AS sum
    FROM
      synalog_home.synalog_home.S_sn_new AS S_sn_new
    WHERE
      (S_sn_new.rest > 0)
   UNION ALL
  
    SELECT
      98765 AS rest,
      0 AS sum
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f1.rest AS rest,
  S_MultBodyAggAux_f1.sum AS sum
FROM
  t_1_S_MultBodyAggAux_f1 AS S_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS rest,
  synalog_computed.synalog_v1 AS sum
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_back_step.rest AS synalog_v0,
      S_sn_back_step.sum AS synalog_v1
    FROM
      t_0_S_sn_back_step AS S_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.rest IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (S_sn_full.sum IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_delta;

SELECT
  S_sn_full.sum AS s
FROM
  synalog_home.synalog_home.S_sn_full AS S_sn_full
WHERE
  (0 = S_sn_full.rest);