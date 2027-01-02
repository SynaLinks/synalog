-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.Path_sn_delta AS WITH t_0_Path_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      "1" AS p,
      1 AS last
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Path_MultBodyAggAux_f2.p AS p,
  Path_MultBodyAggAux_f2.last AS last
FROM
  t_0_Path_MultBodyAggAux_f2 AS Path_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.Path_sn_delta

DROP TABLE IF EXISTS synalog_home.Path_sn_t0;
CREATE TABLE synalog_home.Path_sn_t0 AS SELECT
  Path_sn_delta.p AS p,
  Path_sn_delta.last AS last
FROM
  synalog_home.Path_sn_delta AS Path_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Path_sn_t0

DROP TABLE IF EXISTS synalog_home.Path_sn_t1;
CREATE TABLE synalog_home.Path_sn_t1 AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t0.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_t0 AS Path_sn_t0, t_2_E AS E
    WHERE
      (E.a = Path_sn_t0.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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

-- Interacting with table synalog_home.Path_sn_t1

DROP TABLE IF EXISTS synalog_home.Path_sn_t2;
CREATE TABLE synalog_home.Path_sn_t2 AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t1.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_t1 AS Path_sn_t1, t_2_E AS E
    WHERE
      (E.a = Path_sn_t1.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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

-- Interacting with table synalog_home.Path_sn_t2

DROP TABLE IF EXISTS synalog_home.Path_sn_t3;
CREATE TABLE synalog_home.Path_sn_t3 AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t2.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_t2 AS Path_sn_t2, t_2_E AS E
    WHERE
      (E.a = Path_sn_t2.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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

-- Interacting with table synalog_home.Path_sn_t3

DROP TABLE IF EXISTS synalog_home.Path_sn_t4;
CREATE TABLE synalog_home.Path_sn_t4 AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t3.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_t3 AS Path_sn_t3, t_2_E AS E
    WHERE
      (E.a = Path_sn_t3.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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

-- Interacting with table synalog_home.Path_sn_t4

DROP TABLE IF EXISTS synalog_home.Path_sn_t5;
CREATE TABLE synalog_home.Path_sn_t5 AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_t4.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_t4 AS Path_sn_t4, t_2_E AS E
    WHERE
      (E.a = Path_sn_t4.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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

-- Interacting with table synalog_home.Path_sn_t5

DROP TABLE IF EXISTS synalog_home.Path_sn_full;
CREATE TABLE synalog_home.Path_sn_full AS SELECT * FROM (
  
    SELECT
      Path_sn_delta.p AS p,
      Path_sn_delta.last AS last
    FROM
      synalog_home.Path_sn_delta AS Path_sn_delta
   UNION ALL
  
    SELECT
      Path_sn_t1.p AS p,
      Path_sn_t1.last AS last
    FROM
      synalog_home.Path_sn_t1 AS Path_sn_t1
   UNION ALL
  
    SELECT
      Path_sn_t2.p AS p,
      Path_sn_t2.last AS last
    FROM
      synalog_home.Path_sn_t2 AS Path_sn_t2
   UNION ALL
  
    SELECT
      Path_sn_t3.p AS p,
      Path_sn_t3.last AS last
    FROM
      synalog_home.Path_sn_t3 AS Path_sn_t3
   UNION ALL
  
    SELECT
      Path_sn_t4.p AS p,
      Path_sn_t4.last AS last
    FROM
      synalog_home.Path_sn_t4 AS Path_sn_t4
   UNION ALL
  
    SELECT
      Path_sn_t5.p AS p,
      Path_sn_t5.last AS last
    FROM
      synalog_home.Path_sn_t5 AS Path_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Path_sn_full

DROP TABLE IF EXISTS synalog_home.Path_sn_new;
CREATE TABLE synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_delta;

DROP TABLE IF EXISTS synalog_home.Path_sn_new;
CREATE TABLE synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_delta;

DROP TABLE IF EXISTS synalog_home.Path_sn_new;
CREATE TABLE synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_delta;

DROP TABLE IF EXISTS synalog_home.Path_sn_new;
CREATE TABLE synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_delta;

DROP TABLE IF EXISTS synalog_home.Path_sn_new;
CREATE TABLE synalog_home.Path_sn_new AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_delta.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_delta AS Path_sn_delta, t_2_E AS E
    WHERE
      (E.a = Path_sn_delta.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_new;

DROP TABLE IF EXISTS synalog_home.Path_sn_delta;
CREATE TABLE synalog_home.Path_sn_delta AS WITH t_2_E AS (SELECT * FROM VALUES
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 4),
  (3, 4)
AS UNUSED_TABLE_NAME(a, b)),
t_1_Path_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      (CONCAT((CONCAT(Path_sn_new.p, "-")), transform(array(E.b), synalog_v -> (CASE WHEN synalog_v IS NULL THEN NULL WHEN ABS(synalog_v) < 0.0000000000000005 THEN '0' WHEN synalog_v = FLOOR(synalog_v) AND ABS(synalog_v) < 1e18 THEN CAST(CAST(synalog_v AS BIGINT) AS STRING) WHEN ABS(synalog_v) >= 1e38 THEN CAST(synalog_v AS STRING) WHEN ABS(synalog_v) < 1 THEN TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM transform(array(CAST(ROUND(ABS(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,35))), 15) AS DECIMAL(37,15)) + CAST(1 AS DECIMAL(37,15))), synalog_u -> concat(CASE WHEN synalog_v < 0 THEN '-' ELSE '' END, CAST(CAST(synalog_u AS BIGINT) - 1 AS STRING), substr(CAST(synalog_u AS STRING), 2)))[0])) WHEN ABS(synalog_v) < 1e18 THEN transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,20))), synalog_t -> TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM CAST(CASE LENGTH(CAST(CAST(FLOOR(ABS(synalog_t)) AS BIGINT) AS STRING)) WHEN 1 THEN CAST(ROUND(synalog_t, 14) AS DECIMAL(38,20)) WHEN 2 THEN CAST(ROUND(synalog_t, 13) AS DECIMAL(38,20)) WHEN 3 THEN CAST(ROUND(synalog_t, 12) AS DECIMAL(38,20)) WHEN 4 THEN CAST(ROUND(synalog_t, 11) AS DECIMAL(38,20)) WHEN 5 THEN CAST(ROUND(synalog_t, 10) AS DECIMAL(38,20)) WHEN 6 THEN CAST(ROUND(synalog_t, 9) AS DECIMAL(38,20)) WHEN 7 THEN CAST(ROUND(synalog_t, 8) AS DECIMAL(38,20)) WHEN 8 THEN CAST(ROUND(synalog_t, 7) AS DECIMAL(38,20)) WHEN 9 THEN CAST(ROUND(synalog_t, 6) AS DECIMAL(38,20)) WHEN 10 THEN CAST(ROUND(synalog_t, 5) AS DECIMAL(38,20)) WHEN 11 THEN CAST(ROUND(synalog_t, 4) AS DECIMAL(38,20)) WHEN 12 THEN CAST(ROUND(synalog_t, 3) AS DECIMAL(38,20)) WHEN 13 THEN CAST(ROUND(synalog_t, 2) AS DECIMAL(38,20)) WHEN 14 THEN CAST(ROUND(synalog_t, 1) AS DECIMAL(38,20)) WHEN 15 THEN CAST(ROUND(synalog_t, 0) AS DECIMAL(38,20)) WHEN 16 THEN CAST(ROUND(synalog_t, -1) AS DECIMAL(38,20)) WHEN 17 THEN CAST(ROUND(synalog_t, -2) AS DECIMAL(38,20)) WHEN 18 THEN CAST(ROUND(synalog_t, -3) AS DECIMAL(38,20)) END AS STRING))))[0] ELSE transform(array(CAST(CAST(synalog_v AS STRING) AS DECIMAL(38,0))), synalog_t -> CAST(CASE LENGTH(CAST(ABS(synalog_t) AS STRING)) WHEN 19 THEN CAST(ROUND(synalog_t, -4) AS DECIMAL(38,0)) WHEN 20 THEN CAST(ROUND(synalog_t, -5) AS DECIMAL(38,0)) WHEN 21 THEN CAST(ROUND(synalog_t, -6) AS DECIMAL(38,0)) WHEN 22 THEN CAST(ROUND(synalog_t, -7) AS DECIMAL(38,0)) WHEN 23 THEN CAST(ROUND(synalog_t, -8) AS DECIMAL(38,0)) WHEN 24 THEN CAST(ROUND(synalog_t, -9) AS DECIMAL(38,0)) WHEN 25 THEN CAST(ROUND(synalog_t, -10) AS DECIMAL(38,0)) WHEN 26 THEN CAST(ROUND(synalog_t, -11) AS DECIMAL(38,0)) WHEN 27 THEN CAST(ROUND(synalog_t, -12) AS DECIMAL(38,0)) WHEN 28 THEN CAST(ROUND(synalog_t, -13) AS DECIMAL(38,0)) WHEN 29 THEN CAST(ROUND(synalog_t, -14) AS DECIMAL(38,0)) WHEN 30 THEN CAST(ROUND(synalog_t, -15) AS DECIMAL(38,0)) WHEN 31 THEN CAST(ROUND(synalog_t, -16) AS DECIMAL(38,0)) WHEN 32 THEN CAST(ROUND(synalog_t, -17) AS DECIMAL(38,0)) WHEN 33 THEN CAST(ROUND(synalog_t, -18) AS DECIMAL(38,0)) WHEN 34 THEN CAST(ROUND(synalog_t, -19) AS DECIMAL(38,0)) WHEN 35 THEN CAST(ROUND(synalog_t, -20) AS DECIMAL(38,0)) WHEN 36 THEN CAST(ROUND(synalog_t, -21) AS DECIMAL(38,0)) WHEN 37 THEN CAST(ROUND(synalog_t, -22) AS DECIMAL(38,0)) WHEN 38 THEN CAST(ROUND(synalog_t, -23) AS DECIMAL(38,0)) END AS STRING))[0] END))[0])) AS p,
      E.b AS last
    FROM
      synalog_home.Path_sn_new AS Path_sn_new, t_2_E AS E
    WHERE
      (E.a = Path_sn_new.last)
   UNION ALL
  
    SELECT
      "1" AS p,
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
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Path_sn_full AS Path_sn_full
    WHERE
      (Path_sn_full.p <=> synalog_outer.synalog_k0) AND
      (Path_sn_full.last <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Path_sn_full SELECT * FROM synalog_home.Path_sn_delta;

SELECT
  Path_sn_full.p AS p
FROM
  synalog_home.Path_sn_full AS Path_sn_full
WHERE
  (4 = Path_sn_full.last) ORDER BY p NULLS LAST;