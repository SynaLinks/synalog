-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Shares;
CREATE TABLE synalog_home.synalog_home.Shares AS WITH t_6_HasPhone AS (SELECT * FROM (
  
    SELECT
      'a1' AS account,
      '555-1' AS phone
   UNION ALL
  
    SELECT
      'a2' AS account,
      '555-1' AS phone
   UNION ALL
  
    SELECT
      'a2' AS account,
      '555-2' AS phone
   UNION ALL
  
    SELECT
      'a3' AS account,
      '555-2' AS phone
   UNION ALL
  
    SELECT
      'a4' AS account,
      '555-3' AS phone
   UNION ALL
  
    SELECT
      'a5' AS account,
      '555-4' AS phone
   UNION ALL
  
    SELECT
      'a6' AS account,
      '555-4' AS phone
   UNION ALL
  
    SELECT
      'a7' AS account,
      '555-9' AS phone
  
) AS UNUSED_TABLE_NAME  )
SELECT
  HasPhone.account AS a,
  t_0_HasPhone.account AS b
FROM
  t_6_HasPhone AS HasPhone, t_6_HasPhone AS t_0_HasPhone
WHERE
  (HasPhone.account != t_0_HasPhone.account) AND
  (t_0_HasPhone.phone = HasPhone.phone)
GROUP BY 1, 2;

-- Interacting with table synalog_home.synalog_home.Shares

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_delta;
CREATE TABLE synalog_home.synalog_home.Linked_sn_delta AS WITH t_0_Linked_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Linked_MultBodyAggAux_f2.a AS a,
  Linked_MultBodyAggAux_f2.b AS b
FROM
  t_0_Linked_MultBodyAggAux_f2 AS Linked_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.synalog_home.Linked_sn_delta

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_t0;
CREATE TABLE synalog_home.synalog_home.Linked_sn_t0 AS SELECT
  Linked_sn_delta.a AS a,
  Linked_sn_delta.b AS b
FROM
  synalog_home.synalog_home.Linked_sn_delta AS Linked_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Linked_sn_t0

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_t1;
CREATE TABLE synalog_home.synalog_home.Linked_sn_t1 AS WITH t_1_Linked_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_t0.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t0 AS Linked_sn_t0, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_t0.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_r1 AS (SELECT
  Linked_MultBodyAggAux_f3.a AS a,
  Linked_MultBodyAggAux_f3.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f3 AS Linked_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Linked_sn_r1.a AS a,
  Linked_sn_r1.b AS b
FROM
  t_0_Linked_sn_r1 AS Linked_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Linked_sn_t1

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_t2;
CREATE TABLE synalog_home.synalog_home.Linked_sn_t2 AS WITH t_1_Linked_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_t1.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t1 AS Linked_sn_t1, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_t1.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_r2 AS (SELECT
  Linked_MultBodyAggAux_f4.a AS a,
  Linked_MultBodyAggAux_f4.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f4 AS Linked_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Linked_sn_r2.a AS a,
  Linked_sn_r2.b AS b
FROM
  t_0_Linked_sn_r2 AS Linked_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Linked_sn_t2

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_t3;
CREATE TABLE synalog_home.synalog_home.Linked_sn_t3 AS WITH t_1_Linked_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_t2.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t2 AS Linked_sn_t2, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_t2.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_r3 AS (SELECT
  Linked_MultBodyAggAux_f5.a AS a,
  Linked_MultBodyAggAux_f5.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f5 AS Linked_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Linked_sn_r3.a AS a,
  Linked_sn_r3.b AS b
FROM
  t_0_Linked_sn_r3 AS Linked_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Linked_sn_t3

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_t4;
CREATE TABLE synalog_home.synalog_home.Linked_sn_t4 AS WITH t_1_Linked_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_t3.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t3 AS Linked_sn_t3, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_t3.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_r4 AS (SELECT
  Linked_MultBodyAggAux_f6.a AS a,
  Linked_MultBodyAggAux_f6.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f6 AS Linked_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Linked_sn_r4.a AS a,
  Linked_sn_r4.b AS b
FROM
  t_0_Linked_sn_r4 AS Linked_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Linked_sn_t4

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_t5;
CREATE TABLE synalog_home.synalog_home.Linked_sn_t5 AS WITH t_1_Linked_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_t4.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t4 AS Linked_sn_t4, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_t4.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_r5 AS (SELECT
  Linked_MultBodyAggAux_f7.a AS a,
  Linked_MultBodyAggAux_f7.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f7 AS Linked_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Linked_sn_r5.a AS a,
  Linked_sn_r5.b AS b
FROM
  t_0_Linked_sn_r5 AS Linked_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.synalog_home.Linked_sn_t5

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_full;
CREATE TABLE synalog_home.synalog_home.Linked_sn_full AS SELECT * FROM (
  
    SELECT
      Linked_sn_delta.a AS a,
      Linked_sn_delta.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_delta AS Linked_sn_delta
   UNION ALL
  
    SELECT
      Linked_sn_t1.a AS a,
      Linked_sn_t1.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t1 AS Linked_sn_t1
   UNION ALL
  
    SELECT
      Linked_sn_t2.a AS a,
      Linked_sn_t2.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t2 AS Linked_sn_t2
   UNION ALL
  
    SELECT
      Linked_sn_t3.a AS a,
      Linked_sn_t3.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t3 AS Linked_sn_t3
   UNION ALL
  
    SELECT
      Linked_sn_t4.a AS a,
      Linked_sn_t4.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t4 AS Linked_sn_t4
   UNION ALL
  
    SELECT
      Linked_sn_t5.a AS a,
      Linked_sn_t5.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_t5 AS Linked_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.synalog_home.Linked_sn_full

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_new;
CREATE TABLE synalog_home.synalog_home.Linked_sn_new AS WITH t_1_Linked_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_delta.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_delta AS Linked_sn_delta, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_step AS (SELECT
  Linked_MultBodyAggAux_f8.a AS a,
  Linked_MultBodyAggAux_f8.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f8 AS Linked_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Linked_sn_step.a AS synalog_v0,
      Linked_sn_step.b AS synalog_v1
    FROM
      t_0_Linked_sn_step AS Linked_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
    WHERE
      (Linked_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Linked_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Linked_sn_full SELECT * FROM synalog_home.synalog_home.Linked_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_delta;
CREATE TABLE synalog_home.synalog_home.Linked_sn_delta AS WITH t_1_Linked_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_new.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_new AS Linked_sn_new, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_back_step AS (SELECT
  Linked_MultBodyAggAux_f1.a AS a,
  Linked_MultBodyAggAux_f1.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f1 AS Linked_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Linked_sn_back_step.a AS synalog_v0,
      Linked_sn_back_step.b AS synalog_v1
    FROM
      t_0_Linked_sn_back_step AS Linked_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
    WHERE
      (Linked_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Linked_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Linked_sn_full SELECT * FROM synalog_home.synalog_home.Linked_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_new;
CREATE TABLE synalog_home.synalog_home.Linked_sn_new AS WITH t_1_Linked_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_delta.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_delta AS Linked_sn_delta, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_step AS (SELECT
  Linked_MultBodyAggAux_f8.a AS a,
  Linked_MultBodyAggAux_f8.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f8 AS Linked_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Linked_sn_step.a AS synalog_v0,
      Linked_sn_step.b AS synalog_v1
    FROM
      t_0_Linked_sn_step AS Linked_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
    WHERE
      (Linked_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Linked_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Linked_sn_full SELECT * FROM synalog_home.synalog_home.Linked_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_delta;
CREATE TABLE synalog_home.synalog_home.Linked_sn_delta AS WITH t_1_Linked_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_new.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_new AS Linked_sn_new, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_back_step AS (SELECT
  Linked_MultBodyAggAux_f1.a AS a,
  Linked_MultBodyAggAux_f1.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f1 AS Linked_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Linked_sn_back_step.a AS synalog_v0,
      Linked_sn_back_step.b AS synalog_v1
    FROM
      t_0_Linked_sn_back_step AS Linked_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
    WHERE
      (Linked_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Linked_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Linked_sn_full SELECT * FROM synalog_home.synalog_home.Linked_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_new;
CREATE TABLE synalog_home.synalog_home.Linked_sn_new AS WITH t_1_Linked_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_delta.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_delta AS Linked_sn_delta, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_step AS (SELECT
  Linked_MultBodyAggAux_f8.a AS a,
  Linked_MultBodyAggAux_f8.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f8 AS Linked_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Linked_sn_step.a AS synalog_v0,
      Linked_sn_step.b AS synalog_v1
    FROM
      t_0_Linked_sn_step AS Linked_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
    WHERE
      (Linked_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Linked_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Linked_sn_full SELECT * FROM synalog_home.synalog_home.Linked_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_delta;
CREATE TABLE synalog_home.synalog_home.Linked_sn_delta AS WITH t_1_Linked_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_new.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_new AS Linked_sn_new, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_back_step AS (SELECT
  Linked_MultBodyAggAux_f1.a AS a,
  Linked_MultBodyAggAux_f1.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f1 AS Linked_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Linked_sn_back_step.a AS synalog_v0,
      Linked_sn_back_step.b AS synalog_v1
    FROM
      t_0_Linked_sn_back_step AS Linked_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
    WHERE
      (Linked_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Linked_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Linked_sn_full SELECT * FROM synalog_home.synalog_home.Linked_sn_delta;

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_new;
CREATE TABLE synalog_home.synalog_home.Linked_sn_new AS WITH t_1_Linked_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_delta.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_delta AS Linked_sn_delta, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_step AS (SELECT
  Linked_MultBodyAggAux_f8.a AS a,
  Linked_MultBodyAggAux_f8.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f8 AS Linked_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Linked_sn_step.a AS synalog_v0,
      Linked_sn_step.b AS synalog_v1
    FROM
      t_0_Linked_sn_step AS Linked_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
    WHERE
      (Linked_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Linked_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Linked_sn_full SELECT * FROM synalog_home.synalog_home.Linked_sn_new;

DROP TABLE IF EXISTS synalog_home.synalog_home.Linked_sn_delta;
CREATE TABLE synalog_home.synalog_home.Linked_sn_delta AS WITH t_1_Linked_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      Shares.a AS a,
      Shares.b AS b
    FROM
      synalog_home.synalog_home.Shares AS Shares
   UNION ALL
  
    SELECT
      Linked_sn_new.a AS a,
      t_2_Shares.b AS b
    FROM
      synalog_home.synalog_home.Linked_sn_new AS Linked_sn_new, synalog_home.synalog_home.Shares AS t_2_Shares
    WHERE
      (t_2_Shares.a = Linked_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Linked_sn_back_step AS (SELECT
  Linked_MultBodyAggAux_f1.a AS a,
  Linked_MultBodyAggAux_f1.b AS b
FROM
  t_1_Linked_MultBodyAggAux_f1 AS Linked_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Linked_sn_back_step.a AS synalog_v0,
      Linked_sn_back_step.b AS synalog_v1
    FROM
      t_0_Linked_sn_back_step AS Linked_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0,
      synalog_outer.synalog_h1 AS synalog_h1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[synalog_v0] AS JSON)) AS synalog_h0, synalog_v1 AS synalog_k1, JSON_FORMAT(CAST(ARRAY[synalog_v1] AS JSON)) AS synalog_h1 FROM synalog_read0) AS synalog_outer, synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
    WHERE
      (Linked_sn_full.a IS NOT DISTINCT FROM synalog_outer.synalog_k0) AND
      (Linked_sn_full.b IS NOT DISTINCT FROM synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_h0, synalog_outer.synalog_h1
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v0] AS JSON)) AND synalog_s0.synalog_h1 = JSON_FORMAT(CAST(ARRAY[synalog_read0.synalog_v1] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.synalog_home.Linked_sn_full SELECT * FROM synalog_home.synalog_home.Linked_sn_delta;

WITH t_6_HasPhone AS (SELECT * FROM (
  
    SELECT
      'a1' AS account,
      '555-1' AS phone
   UNION ALL
  
    SELECT
      'a2' AS account,
      '555-1' AS phone
   UNION ALL
  
    SELECT
      'a2' AS account,
      '555-2' AS phone
   UNION ALL
  
    SELECT
      'a3' AS account,
      '555-2' AS phone
   UNION ALL
  
    SELECT
      'a4' AS account,
      '555-3' AS phone
   UNION ALL
  
    SELECT
      'a5' AS account,
      '555-4' AS phone
   UNION ALL
  
    SELECT
      'a6' AS account,
      '555-4' AS phone
   UNION ALL
  
    SELECT
      'a7' AS account,
      '555-9' AS phone
  
) AS UNUSED_TABLE_NAME  ),
t_5_Account AS (SELECT
  HasPhone.account AS account
FROM
  t_6_HasPhone AS HasPhone
GROUP BY 1),
t_3_Member_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_4_Account.account AS account,
      t_4_Account.account AS other
    FROM
      t_5_Account AS t_4_Account
   UNION ALL
  
    SELECT
      Linked_sn_full.a AS account,
      Linked_sn_full.b AS other
    FROM
      synalog_home.synalog_home.Linked_sn_full AS Linked_sn_full
  
) AS UNUSED_TABLE_NAME  ),
t_2_Member AS (SELECT
  Member_MultBodyAggAux.account AS account,
  Member_MultBodyAggAux.other AS other
FROM
  t_3_Member_MultBodyAggAux AS Member_MultBodyAggAux
GROUP BY 1, 2),
t_1_Root AS (SELECT
  Member.account AS account,
  MIN(Member.other) AS root
FROM
  t_2_Member AS Member
GROUP BY 1)
SELECT
  t_0_Root.root AS root,
  SUM(1) AS n
FROM
  t_1_Root AS t_0_Root
GROUP BY 1 ORDER BY root;