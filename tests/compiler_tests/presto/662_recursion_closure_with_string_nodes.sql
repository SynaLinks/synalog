-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_delta;
CREATE TABLE synalog_home.synalog_home.R_sn_delta AS WITH t_0_R_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  R_MultBodyAggAux_f2.n AS n
FROM
  t_0_R_MultBodyAggAux_f2 AS R_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.R_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_t0;
CREATE TABLE synalog_home.synalog_home.R_sn_t0 AS SELECT
  R_sn_delta.n AS n
FROM
  synalog_home.synalog_home.R_sn_delta AS R_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.R_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_t1;
CREATE TABLE synalog_home.synalog_home.R_sn_t1 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
   UNION ALL
  
    SELECT
      E.b AS n
    FROM
      synalog_home.synalog_home.R_sn_t0 AS R_sn_t0, t_2_E AS E
    WHERE
      (E.a = R_sn_t0.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r1 AS (SELECT
  R_MultBodyAggAux_f3.n AS n
FROM
  t_1_R_MultBodyAggAux_f3 AS R_MultBodyAggAux_f3
GROUP BY 1)
SELECT
  R_sn_r1.n AS n
FROM
  t_0_R_sn_r1 AS R_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.R_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_t2;
CREATE TABLE synalog_home.synalog_home.R_sn_t2 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
   UNION ALL
  
    SELECT
      E.b AS n
    FROM
      synalog_home.synalog_home.R_sn_t1 AS R_sn_t1, t_2_E AS E
    WHERE
      (E.a = R_sn_t1.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r2 AS (SELECT
  R_MultBodyAggAux_f4.n AS n
FROM
  t_1_R_MultBodyAggAux_f4 AS R_MultBodyAggAux_f4
GROUP BY 1)
SELECT
  R_sn_r2.n AS n
FROM
  t_0_R_sn_r2 AS R_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.R_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_t3;
CREATE TABLE synalog_home.synalog_home.R_sn_t3 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
   UNION ALL
  
    SELECT
      E.b AS n
    FROM
      synalog_home.synalog_home.R_sn_t2 AS R_sn_t2, t_2_E AS E
    WHERE
      (E.a = R_sn_t2.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_r3 AS (SELECT
  R_MultBodyAggAux_f5.n AS n
FROM
  t_1_R_MultBodyAggAux_f5 AS R_MultBodyAggAux_f5
GROUP BY 1)
SELECT
  R_sn_r3.n AS n
FROM
  t_0_R_sn_r3 AS R_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.R_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_full;
CREATE TABLE synalog_home.synalog_home.R_sn_full AS SELECT * FROM (
  
    SELECT
      R_sn_delta.n AS n
    FROM
      synalog_home.synalog_home.R_sn_delta AS R_sn_delta
   UNION ALL
  
    SELECT
      R_sn_t1.n AS n
    FROM
      synalog_home.synalog_home.R_sn_t1 AS R_sn_t1
   UNION ALL
  
    SELECT
      R_sn_t2.n AS n
    FROM
      synalog_home.synalog_home.R_sn_t2 AS R_sn_t2
   UNION ALL
  
    SELECT
      R_sn_t3.n AS n
    FROM
      synalog_home.synalog_home.R_sn_t3 AS R_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.R_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_new;
CREATE TABLE synalog_home.synalog_home.R_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
   UNION ALL
  
    SELECT
      E.b AS n
    FROM
      synalog_home.synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.n AS n
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_step.n AS synalog_v0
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
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.n IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_delta;
CREATE TABLE synalog_home.synalog_home.R_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
   UNION ALL
  
    SELECT
      E.b AS n
    FROM
      synalog_home.synalog_home.R_sn_new AS R_sn_new, t_2_E AS E
    WHERE
      (E.a = R_sn_new.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_back_step AS (SELECT
  R_MultBodyAggAux_f1.n AS n
FROM
  t_1_R_MultBodyAggAux_f1 AS R_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_back_step.n AS synalog_v0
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
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.n IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_new;
CREATE TABLE synalog_home.synalog_home.R_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
   UNION ALL
  
    SELECT
      E.b AS n
    FROM
      synalog_home.synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.n AS n
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_step.n AS synalog_v0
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
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.n IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_delta;
CREATE TABLE synalog_home.synalog_home.R_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
   UNION ALL
  
    SELECT
      E.b AS n
    FROM
      synalog_home.synalog_home.R_sn_new AS R_sn_new, t_2_E AS E
    WHERE
      (E.a = R_sn_new.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_back_step AS (SELECT
  R_MultBodyAggAux_f1.n AS n
FROM
  t_1_R_MultBodyAggAux_f1 AS R_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_back_step.n AS synalog_v0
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
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.n IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.R_sn_new;
CREATE TABLE synalog_home.synalog_home.R_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      'a' AS n
   UNION ALL
  
    SELECT
      E.b AS n
    FROM
      synalog_home.synalog_home.R_sn_delta AS R_sn_delta, t_2_E AS E
    WHERE
      (E.a = R_sn_delta.n)
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_sn_step AS (SELECT
  R_MultBodyAggAux_f6.n AS n
FROM
  t_1_R_MultBodyAggAux_f6 AS R_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      R_sn_step.n AS synalog_v0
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
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.R_sn_full AS R_sn_full
    WHERE
      (R_sn_full.n IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.R_sn_full SELECT * FROM synalog_home.synalog_home.R_sn_new;

SELECT
  R_sn_full.n AS n
FROM
  synalog_home.synalog_home.R_sn_full AS R_sn_full ORDER BY n;