-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.synalog_home.Path_sn_delta AS WITH t_0_Path_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Path_MultBodyAggAux_f2.p AS p,
  Path_MultBodyAggAux_f2.last AS last
FROM
  t_0_Path_MultBodyAggAux_f2 AS Path_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.synalog_home.Path_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_t0;
CREATE TABLE synalog_home.synalog_home.Path_sn_t0 AS SELECT
  Path_sn_delta.p AS p,
  Path_sn_delta.last AS last
FROM
  synalog_home.synalog_home.Path_sn_delta AS Path_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Path_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_t1;
CREATE TABLE synalog_home.synalog_home.Path_sn_t1 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t0.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_t0 AS Path_sn_t0, t_2_E AS E
    WHERE
      (E.a = Path_sn_t0.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_r1 AS (SELECT
  Path_MultBodyAggAux_f3.p AS p,
  Path_MultBodyAggAux_f3.last AS last
FROM
  t_1_Path_MultBodyAggAux_f3 AS Path_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Path_sn_r1.p AS p,
  Path_sn_r1.last AS last
FROM
  t_0_Path_sn_r1 AS Path_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Path_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_t2;
CREATE TABLE synalog_home.synalog_home.Path_sn_t2 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t1.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_t1 AS Path_sn_t1, t_2_E AS E
    WHERE
      (E.a = Path_sn_t1.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_r2 AS (SELECT
  Path_MultBodyAggAux_f4.p AS p,
  Path_MultBodyAggAux_f4.last AS last
FROM
  t_1_Path_MultBodyAggAux_f4 AS Path_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Path_sn_r2.p AS p,
  Path_sn_r2.last AS last
FROM
  t_0_Path_sn_r2 AS Path_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Path_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_t3;
CREATE TABLE synalog_home.synalog_home.Path_sn_t3 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t2.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_t2 AS Path_sn_t2, t_2_E AS E
    WHERE
      (E.a = Path_sn_t2.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_r3 AS (SELECT
  Path_MultBodyAggAux_f5.p AS p,
  Path_MultBodyAggAux_f5.last AS last
FROM
  t_1_Path_MultBodyAggAux_f5 AS Path_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Path_sn_r3.p AS p,
  Path_sn_r3.last AS last
FROM
  t_0_Path_sn_r3 AS Path_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Path_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_t4;
CREATE TABLE synalog_home.synalog_home.Path_sn_t4 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t3.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_t3 AS Path_sn_t3, t_2_E AS E
    WHERE
      (E.a = Path_sn_t3.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_r4 AS (SELECT
  Path_MultBodyAggAux_f6.p AS p,
  Path_MultBodyAggAux_f6.last AS last
FROM
  t_1_Path_MultBodyAggAux_f6 AS Path_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Path_sn_r4.p AS p,
  Path_sn_r4.last AS last
FROM
  t_0_Path_sn_r4 AS Path_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Path_sn_t4

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_t5;
CREATE TABLE synalog_home.synalog_home.Path_sn_t5 AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t4.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_t4 AS Path_sn_t4, t_2_E AS E
    WHERE
      (E.a = Path_sn_t4.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_r5 AS (SELECT
  Path_MultBodyAggAux_f7.p AS p,
  Path_MultBodyAggAux_f7.last AS last
FROM
  t_1_Path_MultBodyAggAux_f7 AS Path_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Path_sn_r5.p AS p,
  Path_sn_r5.last AS last
FROM
  t_0_Path_sn_r5 AS Path_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Path_sn_t5

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_full;
CREATE TABLE synalog_home.synalog_home.Path_sn_full AS SELECT * FROM (
  
    SELECT
      Path_sn_delta.p AS p,
      Path_sn_delta.last AS last
    FROM
      synalog_home.synalog_home.Path_sn_delta AS Path_sn_delta
   UNION ALL
  
    SELECT
      Path_sn_t1.p AS p,
      Path_sn_t1.last AS last
    FROM
      synalog_home.synalog_home.Path_sn_t1 AS Path_sn_t1
   UNION ALL
  
    SELECT
      Path_sn_t2.p AS p,
      Path_sn_t2.last AS last
    FROM
      synalog_home.synalog_home.Path_sn_t2 AS Path_sn_t2
   UNION ALL
  
    SELECT
      Path_sn_t3.p AS p,
      Path_sn_t3.last AS last
    FROM
      synalog_home.synalog_home.Path_sn_t3 AS Path_sn_t3
   UNION ALL
  
    SELECT
      Path_sn_t4.p AS p,
      Path_sn_t4.last AS last
    FROM
      synalog_home.synalog_home.Path_sn_t4 AS Path_sn_t4
   UNION ALL
  
    SELECT
      Path_sn_t5.p AS p,
      Path_sn_t5.last AS last
    FROM
      synalog_home.synalog_home.Path_sn_t5 AS Path_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.Path_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_new;
CREATE TABLE synalog_home.synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_step AS (SELECT
  Path_MultBodyAggAux_f8.p AS p,
  Path_MultBodyAggAux_f8.last AS last
FROM
  t_1_Path_MultBodyAggAux_f8 AS Path_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_step.p AS synalog_v0,
      Path_sn_step.last AS synalog_v1
    FROM
      t_0_Path_sn_step AS Path_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_back_step AS (SELECT
  Path_MultBodyAggAux_f1.p AS p,
  Path_MultBodyAggAux_f1.last AS last
FROM
  t_1_Path_MultBodyAggAux_f1 AS Path_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_back_step.p AS synalog_v0,
      Path_sn_back_step.last AS synalog_v1
    FROM
      t_0_Path_sn_back_step AS Path_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_new;
CREATE TABLE synalog_home.synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_step AS (SELECT
  Path_MultBodyAggAux_f8.p AS p,
  Path_MultBodyAggAux_f8.last AS last
FROM
  t_1_Path_MultBodyAggAux_f8 AS Path_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_step.p AS synalog_v0,
      Path_sn_step.last AS synalog_v1
    FROM
      t_0_Path_sn_step AS Path_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_back_step AS (SELECT
  Path_MultBodyAggAux_f1.p AS p,
  Path_MultBodyAggAux_f1.last AS last
FROM
  t_1_Path_MultBodyAggAux_f1 AS Path_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_back_step.p AS synalog_v0,
      Path_sn_back_step.last AS synalog_v1
    FROM
      t_0_Path_sn_back_step AS Path_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_new;
CREATE TABLE synalog_home.synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_step AS (SELECT
  Path_MultBodyAggAux_f8.p AS p,
  Path_MultBodyAggAux_f8.last AS last
FROM
  t_1_Path_MultBodyAggAux_f8 AS Path_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_step.p AS synalog_v0,
      Path_sn_step.last AS synalog_v1
    FROM
      t_0_Path_sn_step AS Path_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_back_step AS (SELECT
  Path_MultBodyAggAux_f1.p AS p,
  Path_MultBodyAggAux_f1.last AS last
FROM
  t_1_Path_MultBodyAggAux_f1 AS Path_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_back_step.p AS synalog_v0,
      Path_sn_back_step.last AS synalog_v1
    FROM
      t_0_Path_sn_back_step AS Path_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_new;
CREATE TABLE synalog_home.synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_step AS (SELECT
  Path_MultBodyAggAux_f8.p AS p,
  Path_MultBodyAggAux_f8.last AS last
FROM
  t_1_Path_MultBodyAggAux_f8 AS Path_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_step.p AS synalog_v0,
      Path_sn_step.last AS synalog_v1
    FROM
      t_0_Path_sn_step AS Path_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_back_step AS (SELECT
  Path_MultBodyAggAux_f1.p AS p,
  Path_MultBodyAggAux_f1.last AS last
FROM
  t_1_Path_MultBodyAggAux_f1 AS Path_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_back_step.p AS synalog_v0,
      Path_sn_back_step.last AS synalog_v1
    FROM
      t_0_Path_sn_back_step AS Path_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_new;
CREATE TABLE synalog_home.synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_step AS (SELECT
  Path_MultBodyAggAux_f8.p AS p,
  Path_MultBodyAggAux_f8.last AS last
FROM
  t_1_Path_MultBodyAggAux_f8 AS Path_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_step.p AS synalog_v0,
      Path_sn_step.last AS synalog_v1
    FROM
      t_0_Path_sn_step AS Path_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, '-')), element_at(transform(ARRAY[E.b], synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN synalog_v <> synalog_v THEN 'NaN' WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS VARCHAR) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS VARCHAR) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,35)), 15) AS DECIMAL(38,35)) AS VARCHAR))) WHEN ABS(synalog_v) < 1e18 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)), CAST(15 - LENGTH(CAST(CAST(FLOOR(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,20)))) AS BIGINT) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,20)) AS VARCHAR))) ELSE CAST(CAST(ROUND(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0)), CAST(15 - LENGTH(CAST(ABS(CAST(CAST(synalog_v AS VARCHAR) AS DECIMAL(38,0))) AS VARCHAR)) AS INTEGER)) AS DECIMAL(38,0)) AS VARCHAR) END)), 1))) AS p,
      E.b AS last
    FROM
      synalog_home.synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      '1' AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  ),
t_0_Path_sn_back_step AS (SELECT
  Path_MultBodyAggAux_f1.p AS p,
  Path_MultBodyAggAux_f1.last AS last
FROM
  t_1_Path_MultBodyAggAux_f1 AS Path_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS p,
  synalog_computed.synalog_v1 AS last
FROM
  (WITH synalog_read0 AS (
    SELECT
      Path_sn_back_step.p AS synalog_v0,
      Path_sn_back_step.last AS synalog_v1
    FROM
      t_0_Path_sn_back_step AS Path_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[if(synalog_v1 = 0, abs(synalog_v1), synalog_v1)] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Path_sn_full.last IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v1 = 0, abs(synalog_read0.synalog_v1), synalog_read0.synalog_v1)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Path_sn_full SELECT * FROM synalog_home.synalog_home.Path_sn_delta;

SELECT
  Path_sn_full.p AS p
FROM
  synalog_home.synalog_home.Path_sn_full AS Path_sn_full
WHERE
  (4 = Path_sn_full.last) ORDER BY p;