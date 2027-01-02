-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_delta;
CREATE TABLE synalog_home.synalog_home.R_sn_delta AS WITH t_0_R_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  R_MultBodyAggAux_f2.x AS x
FROM
  t_0_R_MultBodyAggAux_f2 AS R_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.R_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_t0;
CREATE TABLE synalog_home.synalog_home.R_sn_t0 AS SELECT
  R_sn_delta.x AS x
FROM
  synalog_home.synalog_home.R_sn_delta AS R_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.R_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_t1;
CREATE TABLE synalog_home.synalog_home.R_sn_t1 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.synalog_home.R_sn_t0 AS R_sn_t0, t_2_E AS E
    WHERE
      (E.a = R_sn_t0.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r1 AS (SELECT
  R_MultBodyAggAux_f3.x AS x
FROM
  t_1_R_MultBodyAggAux_f3 AS R_MultBodyAggAux_f3
GROUP BY 1)
SELECT
  R_sn_r1.x AS x
FROM
  t_0_R_sn_r1 AS R_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.R_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_t2;
CREATE TABLE synalog_home.synalog_home.R_sn_t2 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.synalog_home.R_sn_t1 AS R_sn_t1, t_2_E AS E
    WHERE
      (E.a = R_sn_t1.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r2 AS (SELECT
  R_MultBodyAggAux_f4.x AS x
FROM
  t_1_R_MultBodyAggAux_f4 AS R_MultBodyAggAux_f4
GROUP BY 1)
SELECT
  R_sn_r2.x AS x
FROM
  t_0_R_sn_r2 AS R_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.R_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_t3;
CREATE TABLE synalog_home.synalog_home.R_sn_t3 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.synalog_home.R_sn_t2 AS R_sn_t2, t_2_E AS E
    WHERE
      (E.a = R_sn_t2.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r3 AS (SELECT
  R_MultBodyAggAux_f5.x AS x
FROM
  t_1_R_MultBodyAggAux_f5 AS R_MultBodyAggAux_f5
GROUP BY 1)
SELECT
  R_sn_r3.x AS x
FROM
  t_0_R_sn_r3 AS R_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.R_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_full;
CREATE TABLE synalog_home.synalog_home.R_sn_full AS SELECT * FROM (
  
    SELECT
      R_sn_delta.x AS x
    FROM
      synalog_home.synalog_home.R_sn_delta AS R_sn_delta
   UNION ALL
  
    SELECT
      R_sn_t1.x AS x
    FROM
      synalog_home.synalog_home.R_sn_t1 AS R_sn_t1
   UNION ALL
  
    SELECT
      R_sn_t2.x AS x
    FROM
      synalog_home.synalog_home.R_sn_t2 AS R_sn_t2
   UNION ALL
  
    SELECT
      R_sn_t3.x AS x
    FROM
      synalog_home.synalog_home.R_sn_t3 AS R_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.R_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_0_S_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      3 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S_MultBodyAggAux_f8.x AS x
FROM
  t_0_S_MultBodyAggAux_f8 AS S_MultBodyAggAux_f8
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.S_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t0;
CREATE TABLE synalog_home.synalog_home.S_sn_t0 AS SELECT
  S_sn_delta.x AS x
FROM
  synalog_home.synalog_home.S_sn_delta AS S_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t1;
CREATE TABLE synalog_home.synalog_home.S_sn_t1 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f9 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.synalog_home.S_sn_t0 AS S_sn_t0, t_2_E AS E
    WHERE
      (E.b = S_sn_t0.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r1 AS (SELECT
  S_MultBodyAggAux_f9.x AS x
FROM
  t_1_S_MultBodyAggAux_f9 AS S_MultBodyAggAux_f9
GROUP BY 1)
SELECT
  S_sn_r1.x AS x
FROM
  t_0_S_sn_r1 AS S_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t2;
CREATE TABLE synalog_home.synalog_home.S_sn_t2 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f10 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.synalog_home.S_sn_t1 AS S_sn_t1, t_2_E AS E
    WHERE
      (E.b = S_sn_t1.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r2 AS (SELECT
  S_MultBodyAggAux_f10.x AS x
FROM
  t_1_S_MultBodyAggAux_f10 AS S_MultBodyAggAux_f10
GROUP BY 1)
SELECT
  S_sn_r2.x AS x
FROM
  t_0_S_sn_r2 AS S_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_t3;
CREATE TABLE synalog_home.synalog_home.S_sn_t3 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f11 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.synalog_home.S_sn_t2 AS S_sn_t2, t_2_E AS E
    WHERE
      (E.b = S_sn_t2.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_r3 AS (SELECT
  S_MultBodyAggAux_f11.x AS x
FROM
  t_1_S_MultBodyAggAux_f11 AS S_MultBodyAggAux_f11
GROUP BY 1)
SELECT
  S_sn_r3.x AS x
FROM
  t_0_S_sn_r3 AS S_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.S_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_full;
CREATE TABLE synalog_home.synalog_home.S_sn_full AS SELECT * FROM (
  
    SELECT
      S_sn_delta.x AS x
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta
   UNION ALL
  
    SELECT
      S_sn_t1.x AS x
    FROM
      synalog_home.synalog_home.S_sn_t1 AS S_sn_t1
   UNION ALL
  
    SELECT
      S_sn_t2.x AS x
    FROM
      synalog_home.synalog_home.S_sn_t2 AS S_sn_t2
   UNION ALL
  
    SELECT
      S_sn_t3.x AS x
    FROM
      synalog_home.synalog_home.S_sn_t3 AS S_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.S_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_new;
CREATE TABLE synalog_home.synalog_home.R_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.x AS x
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_step.x AS synalog_v0
    FROM
      t_0_R_sn_step AS R_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_delta;
CREATE TABLE synalog_home.synalog_home.R_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.synalog_home.R_sn_new AS R_sn_new, t_2_E AS E
    WHERE
      (E.a = R_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_back_step AS (SELECT
  R_MultBodyAggAux_f1.x AS x
FROM
  t_1_R_MultBodyAggAux_f1 AS R_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_back_step.x AS synalog_v0
    FROM
      t_0_R_sn_back_step AS R_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_new;
CREATE TABLE synalog_home.synalog_home.R_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.x AS x
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_step.x AS synalog_v0
    FROM
      t_0_R_sn_step AS R_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_delta;
CREATE TABLE synalog_home.synalog_home.R_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.synalog_home.R_sn_new AS R_sn_new, t_2_E AS E
    WHERE
      (E.a = R_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_back_step AS (SELECT
  R_MultBodyAggAux_f1.x AS x
FROM
  t_1_R_MultBodyAggAux_f1 AS R_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_back_step.x AS synalog_v0
    FROM
      t_0_R_sn_back_step AS R_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_new;
CREATE TABLE synalog_home.synalog_home.R_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      E.b AS x
    FROM
      synalog_home.synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.x AS x
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_step.x AS synalog_v0
    FROM
      t_0_R_sn_step AS R_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_new;
CREATE TABLE synalog_home.synalog_home.S_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta, t_2_E AS E
    WHERE
      (E.b = S_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f12.x AS x
FROM
  t_1_S_MultBodyAggAux_f12 AS S_MultBodyAggAux_f12
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_step.x AS synalog_v0
    FROM
      t_0_S_sn_step AS S_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.synalog_home.S_sn_new AS S_sn_new, t_2_E AS E
    WHERE
      (E.b = S_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f7.x AS x
FROM
  t_1_S_MultBodyAggAux_f7 AS S_MultBodyAggAux_f7
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_back_step.x AS synalog_v0
    FROM
      t_0_S_sn_back_step AS S_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_new;
CREATE TABLE synalog_home.synalog_home.S_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta, t_2_E AS E
    WHERE
      (E.b = S_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f12.x AS x
FROM
  t_1_S_MultBodyAggAux_f12 AS S_MultBodyAggAux_f12
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_step.x AS synalog_v0
    FROM
      t_0_S_sn_step AS S_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_delta;
CREATE TABLE synalog_home.synalog_home.S_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.synalog_home.S_sn_new AS S_sn_new, t_2_E AS E
    WHERE
      (E.b = S_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_back_step AS (SELECT
  S_MultBodyAggAux_f7.x AS x
FROM
  t_1_S_MultBodyAggAux_f7 AS S_MultBodyAggAux_f7
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_back_step.x AS synalog_v0
    FROM
      t_0_S_sn_back_step AS S_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.S_sn_new;
CREATE TABLE synalog_home.synalog_home.S_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_S_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      E.a AS x
    FROM
      synalog_home.synalog_home.S_sn_delta AS S_sn_delta, t_2_E AS E
    WHERE
      (E.b = S_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_sn_step AS (SELECT
  S_MultBodyAggAux_f12.x AS x
FROM
  t_1_S_MultBodyAggAux_f12 AS S_MultBodyAggAux_f12
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      S_sn_step.x AS synalog_v0
    FROM
      t_0_S_sn_step AS S_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.S_sn_full AS S_sn_full
    WHERE
      (S_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.S_sn_full SELECT * FROM synalog_home.synalog_home.S_sn_new;

SELECT
  R_sn_full.x AS x
FROM
  synalog_home.synalog_home.R_sn_full AS R_sn_full, synalog_home.synalog_home.S_sn_full AS S_sn_full
WHERE
  (R_sn_full.x > 2) AND
  (S_sn_full.x = R_sn_full.x);