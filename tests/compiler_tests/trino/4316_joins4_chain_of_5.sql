-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_delta;
CREATE TABLE synalog_home.synalog_home.Up_sn_delta AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Up_MultBodyAggAux_f2.id AS id
FROM
  t_0_Up_MultBodyAggAux_f2 AS Up_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.Up_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_t0;
CREATE TABLE synalog_home.synalog_home.Up_sn_t0 AS SELECT
  Up_sn_delta.id AS id
FROM
  synalog_home.synalog_home.Up_sn_delta AS Up_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Up_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_t1;
CREATE TABLE synalog_home.synalog_home.Up_sn_t1 AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_t0 AS Up_sn_t0, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_t0.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_r1 AS (SELECT
  Up_MultBodyAggAux_f3.id AS id
FROM
  t_1_Up_MultBodyAggAux_f3 AS Up_MultBodyAggAux_f3
GROUP BY 1)
SELECT
  Up_sn_r1.id AS id
FROM
  t_0_Up_sn_r1 AS Up_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Up_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_t2;
CREATE TABLE synalog_home.synalog_home.Up_sn_t2 AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_t1 AS Up_sn_t1, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_t1.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_r2 AS (SELECT
  Up_MultBodyAggAux_f4.id AS id
FROM
  t_1_Up_MultBodyAggAux_f4 AS Up_MultBodyAggAux_f4
GROUP BY 1)
SELECT
  Up_sn_r2.id AS id
FROM
  t_0_Up_sn_r2 AS Up_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Up_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_t3;
CREATE TABLE synalog_home.synalog_home.Up_sn_t3 AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_t2 AS Up_sn_t2, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_t2.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_r3 AS (SELECT
  Up_MultBodyAggAux_f5.id AS id
FROM
  t_1_Up_MultBodyAggAux_f5 AS Up_MultBodyAggAux_f5
GROUP BY 1)
SELECT
  Up_sn_r3.id AS id
FROM
  t_0_Up_sn_r3 AS Up_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Up_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_full;
CREATE TABLE synalog_home.synalog_home.Up_sn_full AS SELECT * FROM (
  
    SELECT
      Up_sn_delta.id AS id
    FROM
      synalog_home.synalog_home.Up_sn_delta AS Up_sn_delta
   UNION ALL
  
    SELECT
      Up_sn_t1.id AS id
    FROM
      synalog_home.synalog_home.Up_sn_t1 AS Up_sn_t1
   UNION ALL
  
    SELECT
      Up_sn_t2.id AS id
    FROM
      synalog_home.synalog_home.Up_sn_t2 AS Up_sn_t2
   UNION ALL
  
    SELECT
      Up_sn_t3.id AS id
    FROM
      synalog_home.synalog_home.Up_sn_t3 AS Up_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.Up_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_new;
CREATE TABLE synalog_home.synalog_home.Up_sn_new AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_delta AS Up_sn_delta, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_delta.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_step AS (SELECT
  Up_MultBodyAggAux_f6.id AS id
FROM
  t_1_Up_MultBodyAggAux_f6 AS Up_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_step.id AS synalog_v0
    FROM
      t_0_Up_sn_step AS Up_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_delta;
CREATE TABLE synalog_home.synalog_home.Up_sn_delta AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_new AS Up_sn_new, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_new.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_back_step AS (SELECT
  Up_MultBodyAggAux_f1.id AS id
FROM
  t_1_Up_MultBodyAggAux_f1 AS Up_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_back_step.id AS synalog_v0
    FROM
      t_0_Up_sn_back_step AS Up_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_new;
CREATE TABLE synalog_home.synalog_home.Up_sn_new AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_delta AS Up_sn_delta, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_delta.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_step AS (SELECT
  Up_MultBodyAggAux_f6.id AS id
FROM
  t_1_Up_MultBodyAggAux_f6 AS Up_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_step.id AS synalog_v0
    FROM
      t_0_Up_sn_step AS Up_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_delta;
CREATE TABLE synalog_home.synalog_home.Up_sn_delta AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_new AS Up_sn_new, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_new.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_back_step AS (SELECT
  Up_MultBodyAggAux_f1.id AS id
FROM
  t_1_Up_MultBodyAggAux_f1 AS Up_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_back_step.id AS synalog_v0
    FROM
      t_0_Up_sn_back_step AS Up_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_new;
CREATE TABLE synalog_home.synalog_home.Up_sn_new AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_delta AS Up_sn_delta, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_delta.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_step AS (SELECT
  Up_MultBodyAggAux_f6.id AS id
FROM
  t_1_Up_MultBodyAggAux_f6 AS Up_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_step.id AS synalog_v0
    FROM
      t_0_Up_sn_step AS Up_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_delta;
CREATE TABLE synalog_home.synalog_home.Up_sn_delta AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_new AS Up_sn_new, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_new.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_back_step AS (SELECT
  Up_MultBodyAggAux_f1.id AS id
FROM
  t_1_Up_MultBodyAggAux_f1 AS Up_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_back_step.id AS synalog_v0
    FROM
      t_0_Up_sn_back_step AS Up_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_new;
CREATE TABLE synalog_home.synalog_home.Up_sn_new AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_delta AS Up_sn_delta, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_delta.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_step AS (SELECT
  Up_MultBodyAggAux_f6.id AS id
FROM
  t_1_Up_MultBodyAggAux_f6 AS Up_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_step.id AS synalog_v0
    FROM
      t_0_Up_sn_step AS Up_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_delta;
CREATE TABLE synalog_home.synalog_home.Up_sn_delta AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_new AS Up_sn_new, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_new.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_back_step AS (SELECT
  Up_MultBodyAggAux_f1.id AS id
FROM
  t_1_Up_MultBodyAggAux_f1 AS Up_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_back_step.id AS synalog_v0
    FROM
      t_0_Up_sn_back_step AS Up_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_new;
CREATE TABLE synalog_home.synalog_home.Up_sn_new AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_delta AS Up_sn_delta, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_delta.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_step AS (SELECT
  Up_MultBodyAggAux_f6.id AS id
FROM
  t_1_Up_MultBodyAggAux_f6 AS Up_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_step.id AS synalog_v0
    FROM
      t_0_Up_sn_step AS Up_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Up_sn_delta;
CREATE TABLE synalog_home.synalog_home.Up_sn_delta AS WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  ),
t_1_Up_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      E.boss AS id
    FROM
      t_1_E AS E
    WHERE
      (E.id = 5)
   UNION ALL
  
    SELECT
      t_2_E.boss AS id
    FROM
      synalog_home.synalog_home.Up_sn_new AS Up_sn_new, t_1_E AS t_2_E
    WHERE
      (t_2_E.id = Up_sn_new.id)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Up_sn_back_step AS (SELECT
  Up_MultBodyAggAux_f1.id AS id
FROM
  t_1_Up_MultBodyAggAux_f1 AS Up_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Up_sn_back_step.id AS synalog_v0
    FROM
      t_0_Up_sn_back_step AS Up_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Up_sn_full AS Up_sn_full
    WHERE
      (Up_sn_full.id IS NOT DISTINCT FROM synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1;

INSERT INTO synalog_home.synalog_home.Up_sn_full SELECT * FROM synalog_home.synalog_home.Up_sn_delta;

WITH t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS n,
      null AS boss,
      10 AS d,
      5000 AS pay
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS n,
      1 AS boss,
      10 AS d,
      4000 AS pay
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS n,
      1 AS boss,
      20 AS d,
      4200 AS pay
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS n,
      2 AS boss,
      10 AS d,
      3000 AS pay
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS n,
      3 AS boss,
      20 AS d,
      3100 AS pay
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS n,
      3 AS boss,
      null AS d,
      2900 AS pay
   UNION ALL
  
    SELECT
      7 AS id,
      'gus' AS n,
      null AS boss,
      30 AS d,
      6000 AS pay
   UNION ALL
  
    SELECT
      8 AS id,
      'hal' AS n,
      7 AS boss,
      30 AS d,
      2500 AS pay
  
) AS UNUSED_TABLE_NAME  )
SELECT
  E.n AS n
FROM
  synalog_home.synalog_home.Up_sn_full AS Up_sn_full, t_1_E AS E
WHERE
  (E.id = Up_sn_full.id) ORDER BY n;