-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_delta;
CREATE TABLE synalog_home.synalog_home.P_sn_delta AS WITH t_0_P_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P_MultBodyAggAux_f2.x AS x
FROM
  t_0_P_MultBodyAggAux_f2 AS P_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.P_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_t0;
CREATE TABLE synalog_home.synalog_home.P_sn_t0 AS SELECT
  P_sn_delta.x AS x
FROM
  synalog_home.synalog_home.P_sn_delta AS P_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.P_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_t1;
CREATE TABLE synalog_home.synalog_home.P_sn_t1 AS WITH t_1_P_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_t0.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_t0 AS P_sn_t0
    WHERE
      (((P_sn_t0.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_r1 AS (SELECT
  P_MultBodyAggAux_f3.x AS x
FROM
  t_1_P_MultBodyAggAux_f3 AS P_MultBodyAggAux_f3
GROUP BY 1)
SELECT
  P_sn_r1.x AS x
FROM
  t_0_P_sn_r1 AS P_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.P_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_t2;
CREATE TABLE synalog_home.synalog_home.P_sn_t2 AS WITH t_1_P_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_t1.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_t1 AS P_sn_t1
    WHERE
      (((P_sn_t1.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_r2 AS (SELECT
  P_MultBodyAggAux_f4.x AS x
FROM
  t_1_P_MultBodyAggAux_f4 AS P_MultBodyAggAux_f4
GROUP BY 1)
SELECT
  P_sn_r2.x AS x
FROM
  t_0_P_sn_r2 AS P_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.P_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_t3;
CREATE TABLE synalog_home.synalog_home.P_sn_t3 AS WITH t_1_P_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_t2.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_t2 AS P_sn_t2
    WHERE
      (((P_sn_t2.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_r3 AS (SELECT
  P_MultBodyAggAux_f5.x AS x
FROM
  t_1_P_MultBodyAggAux_f5 AS P_MultBodyAggAux_f5
GROUP BY 1)
SELECT
  P_sn_r3.x AS x
FROM
  t_0_P_sn_r3 AS P_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.P_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_full;
CREATE TABLE synalog_home.synalog_home.P_sn_full AS SELECT * FROM (
  
    SELECT
      P_sn_delta.x AS x
    FROM
      synalog_home.synalog_home.P_sn_delta AS P_sn_delta
   UNION ALL
  
    SELECT
      P_sn_t1.x AS x
    FROM
      synalog_home.synalog_home.P_sn_t1 AS P_sn_t1
   UNION ALL
  
    SELECT
      P_sn_t2.x AS x
    FROM
      synalog_home.synalog_home.P_sn_t2 AS P_sn_t2
   UNION ALL
  
    SELECT
      P_sn_t3.x AS x
    FROM
      synalog_home.synalog_home.P_sn_t3 AS P_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.P_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_new;
CREATE TABLE synalog_home.synalog_home.P_sn_new AS WITH t_1_P_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_delta.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_delta AS P_sn_delta
    WHERE
      (((P_sn_delta.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_step AS (SELECT
  P_MultBodyAggAux_f6.x AS x
FROM
  t_1_P_MultBodyAggAux_f6 AS P_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_step.x AS synalog_v0
    FROM
      t_0_P_sn_step AS P_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_delta;
CREATE TABLE synalog_home.synalog_home.P_sn_delta AS WITH t_1_P_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_new.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_new AS P_sn_new
    WHERE
      (((P_sn_new.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_back_step AS (SELECT
  P_MultBodyAggAux_f1.x AS x
FROM
  t_1_P_MultBodyAggAux_f1 AS P_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_back_step.x AS synalog_v0
    FROM
      t_0_P_sn_back_step AS P_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_new;
CREATE TABLE synalog_home.synalog_home.P_sn_new AS WITH t_1_P_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_delta.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_delta AS P_sn_delta
    WHERE
      (((P_sn_delta.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_step AS (SELECT
  P_MultBodyAggAux_f6.x AS x
FROM
  t_1_P_MultBodyAggAux_f6 AS P_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_step.x AS synalog_v0
    FROM
      t_0_P_sn_step AS P_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_delta;
CREATE TABLE synalog_home.synalog_home.P_sn_delta AS WITH t_1_P_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_new.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_new AS P_sn_new
    WHERE
      (((P_sn_new.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_back_step AS (SELECT
  P_MultBodyAggAux_f1.x AS x
FROM
  t_1_P_MultBodyAggAux_f1 AS P_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_back_step.x AS synalog_v0
    FROM
      t_0_P_sn_back_step AS P_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_new;
CREATE TABLE synalog_home.synalog_home.P_sn_new AS WITH t_1_P_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_delta.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_delta AS P_sn_delta
    WHERE
      (((P_sn_delta.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_step AS (SELECT
  P_MultBodyAggAux_f6.x AS x
FROM
  t_1_P_MultBodyAggAux_f6 AS P_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_step.x AS synalog_v0
    FROM
      t_0_P_sn_step AS P_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_delta;
CREATE TABLE synalog_home.synalog_home.P_sn_delta AS WITH t_1_P_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_new.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_new AS P_sn_new
    WHERE
      (((P_sn_new.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_back_step AS (SELECT
  P_MultBodyAggAux_f1.x AS x
FROM
  t_1_P_MultBodyAggAux_f1 AS P_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_back_step.x AS synalog_v0
    FROM
      t_0_P_sn_back_step AS P_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_new;
CREATE TABLE synalog_home.synalog_home.P_sn_new AS WITH t_1_P_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_delta.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_delta AS P_sn_delta
    WHERE
      (((P_sn_delta.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_step AS (SELECT
  P_MultBodyAggAux_f6.x AS x
FROM
  t_1_P_MultBodyAggAux_f6 AS P_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_step.x AS synalog_v0
    FROM
      t_0_P_sn_step AS P_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_delta;
CREATE TABLE synalog_home.synalog_home.P_sn_delta AS WITH t_1_P_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_new.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_new AS P_sn_new
    WHERE
      (((P_sn_new.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_back_step AS (SELECT
  P_MultBodyAggAux_f1.x AS x
FROM
  t_1_P_MultBodyAggAux_f1 AS P_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_back_step.x AS synalog_v0
    FROM
      t_0_P_sn_back_step AS P_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_new;
CREATE TABLE synalog_home.synalog_home.P_sn_new AS WITH t_1_P_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_delta.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_delta AS P_sn_delta
    WHERE
      (((P_sn_delta.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_step AS (SELECT
  P_MultBodyAggAux_f6.x AS x
FROM
  t_1_P_MultBodyAggAux_f6 AS P_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_step.x AS synalog_v0
    FROM
      t_0_P_sn_step AS P_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.P_sn_delta;
CREATE TABLE synalog_home.synalog_home.P_sn_delta AS WITH t_1_P_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      ((P_sn_new.x) * (2)) AS x
    FROM
      synalog_home.synalog_home.P_sn_new AS P_sn_new
    WHERE
      (((P_sn_new.x) * (2)) < 1000)
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_sn_back_step AS (SELECT
  P_MultBodyAggAux_f1.x AS x
FROM
  t_1_P_MultBodyAggAux_f1 AS P_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      P_sn_back_step.x AS synalog_v0
    FROM
      t_0_P_sn_back_step AS P_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.P_sn_full AS P_sn_full
    WHERE
      (P_sn_full.x IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.P_sn_full SELECT * FROM synalog_home.synalog_home.P_sn_delta;

SELECT
  P_sn_full.x AS x
FROM
  synalog_home.synalog_home.P_sn_full AS P_sn_full ORDER BY x;