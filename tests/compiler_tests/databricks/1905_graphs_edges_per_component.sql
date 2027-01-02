-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.Conn_sn_delta;
CREATE TABLE synalog_home.Conn_sn_delta AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_0_Conn_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Conn_MultBodyAggAux_f2.a AS a,
  Conn_MultBodyAggAux_f2.b AS b
FROM
  t_0_Conn_MultBodyAggAux_f2 AS Conn_MultBodyAggAux_f2
GROUP BY 1, 2;

-- Interacting with table synalog_home.Conn_sn_delta

DROP TABLE IF EXISTS synalog_home.Conn_sn_t0;
CREATE TABLE synalog_home.Conn_sn_t0 AS SELECT
  Conn_sn_delta.a AS a,
  Conn_sn_delta.b AS b
FROM
  synalog_home.Conn_sn_delta AS Conn_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Conn_sn_t0

DROP TABLE IF EXISTS synalog_home.Conn_sn_t1;
CREATE TABLE synalog_home.Conn_sn_t1 AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_t0.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_t0 AS Conn_sn_t0, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_t0.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_r1 AS (SELECT
  Conn_MultBodyAggAux_f3.a AS a,
  Conn_MultBodyAggAux_f3.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f3 AS Conn_MultBodyAggAux_f3
GROUP BY 1, 2)
SELECT
  Conn_sn_r1.a AS a,
  Conn_sn_r1.b AS b
FROM
  t_0_Conn_sn_r1 AS Conn_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Conn_sn_t1

DROP TABLE IF EXISTS synalog_home.Conn_sn_t2;
CREATE TABLE synalog_home.Conn_sn_t2 AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_t1.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_t1 AS Conn_sn_t1, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_t1.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_r2 AS (SELECT
  Conn_MultBodyAggAux_f4.a AS a,
  Conn_MultBodyAggAux_f4.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f4 AS Conn_MultBodyAggAux_f4
GROUP BY 1, 2)
SELECT
  Conn_sn_r2.a AS a,
  Conn_sn_r2.b AS b
FROM
  t_0_Conn_sn_r2 AS Conn_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Conn_sn_t2

DROP TABLE IF EXISTS synalog_home.Conn_sn_t3;
CREATE TABLE synalog_home.Conn_sn_t3 AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_t2.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_t2 AS Conn_sn_t2, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_t2.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_r3 AS (SELECT
  Conn_MultBodyAggAux_f5.a AS a,
  Conn_MultBodyAggAux_f5.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f5 AS Conn_MultBodyAggAux_f5
GROUP BY 1, 2)
SELECT
  Conn_sn_r3.a AS a,
  Conn_sn_r3.b AS b
FROM
  t_0_Conn_sn_r3 AS Conn_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Conn_sn_t3

DROP TABLE IF EXISTS synalog_home.Conn_sn_t4;
CREATE TABLE synalog_home.Conn_sn_t4 AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_t3.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_t3 AS Conn_sn_t3, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_t3.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_r4 AS (SELECT
  Conn_MultBodyAggAux_f6.a AS a,
  Conn_MultBodyAggAux_f6.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f6 AS Conn_MultBodyAggAux_f6
GROUP BY 1, 2)
SELECT
  Conn_sn_r4.a AS a,
  Conn_sn_r4.b AS b
FROM
  t_0_Conn_sn_r4 AS Conn_sn_r4
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Conn_sn_t4

DROP TABLE IF EXISTS synalog_home.Conn_sn_t5;
CREATE TABLE synalog_home.Conn_sn_t5 AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f7 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_t4.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_t4 AS Conn_sn_t4, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_t4.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_r5 AS (SELECT
  Conn_MultBodyAggAux_f7.a AS a,
  Conn_MultBodyAggAux_f7.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f7 AS Conn_MultBodyAggAux_f7
GROUP BY 1, 2)
SELECT
  Conn_sn_r5.a AS a,
  Conn_sn_r5.b AS b
FROM
  t_0_Conn_sn_r5 AS Conn_sn_r5
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Conn_sn_t5

DROP TABLE IF EXISTS synalog_home.Conn_sn_full;
CREATE TABLE synalog_home.Conn_sn_full AS SELECT * FROM (
  
    SELECT
      Conn_sn_delta.a AS a,
      Conn_sn_delta.b AS b
    FROM
      synalog_home.Conn_sn_delta AS Conn_sn_delta
   UNION ALL
  
    SELECT
      Conn_sn_t1.a AS a,
      Conn_sn_t1.b AS b
    FROM
      synalog_home.Conn_sn_t1 AS Conn_sn_t1
   UNION ALL
  
    SELECT
      Conn_sn_t2.a AS a,
      Conn_sn_t2.b AS b
    FROM
      synalog_home.Conn_sn_t2 AS Conn_sn_t2
   UNION ALL
  
    SELECT
      Conn_sn_t3.a AS a,
      Conn_sn_t3.b AS b
    FROM
      synalog_home.Conn_sn_t3 AS Conn_sn_t3
   UNION ALL
  
    SELECT
      Conn_sn_t4.a AS a,
      Conn_sn_t4.b AS b
    FROM
      synalog_home.Conn_sn_t4 AS Conn_sn_t4
   UNION ALL
  
    SELECT
      Conn_sn_t5.a AS a,
      Conn_sn_t5.b AS b
    FROM
      synalog_home.Conn_sn_t5 AS Conn_sn_t5
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Conn_sn_full

DROP TABLE IF EXISTS synalog_home.Conn_sn_new;
CREATE TABLE synalog_home.Conn_sn_new AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_delta.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_delta AS Conn_sn_delta, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_step AS (SELECT
  Conn_MultBodyAggAux_f8.a AS a,
  Conn_MultBodyAggAux_f8.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f8 AS Conn_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_step.a AS synalog_v0,
      Conn_sn_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_step AS Conn_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_new;

DROP TABLE IF EXISTS synalog_home.Conn_sn_delta;
CREATE TABLE synalog_home.Conn_sn_delta AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_new.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_new AS Conn_sn_new, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_back_step AS (SELECT
  Conn_MultBodyAggAux_f1.a AS a,
  Conn_MultBodyAggAux_f1.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f1 AS Conn_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_back_step.a AS synalog_v0,
      Conn_sn_back_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_back_step AS Conn_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_delta;

DROP TABLE IF EXISTS synalog_home.Conn_sn_new;
CREATE TABLE synalog_home.Conn_sn_new AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_delta.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_delta AS Conn_sn_delta, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_step AS (SELECT
  Conn_MultBodyAggAux_f8.a AS a,
  Conn_MultBodyAggAux_f8.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f8 AS Conn_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_step.a AS synalog_v0,
      Conn_sn_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_step AS Conn_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_new;

DROP TABLE IF EXISTS synalog_home.Conn_sn_delta;
CREATE TABLE synalog_home.Conn_sn_delta AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_new.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_new AS Conn_sn_new, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_back_step AS (SELECT
  Conn_MultBodyAggAux_f1.a AS a,
  Conn_MultBodyAggAux_f1.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f1 AS Conn_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_back_step.a AS synalog_v0,
      Conn_sn_back_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_back_step AS Conn_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_delta;

DROP TABLE IF EXISTS synalog_home.Conn_sn_new;
CREATE TABLE synalog_home.Conn_sn_new AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_delta.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_delta AS Conn_sn_delta, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_step AS (SELECT
  Conn_MultBodyAggAux_f8.a AS a,
  Conn_MultBodyAggAux_f8.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f8 AS Conn_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_step.a AS synalog_v0,
      Conn_sn_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_step AS Conn_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_new;

DROP TABLE IF EXISTS synalog_home.Conn_sn_delta;
CREATE TABLE synalog_home.Conn_sn_delta AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_new.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_new AS Conn_sn_new, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_back_step AS (SELECT
  Conn_MultBodyAggAux_f1.a AS a,
  Conn_MultBodyAggAux_f1.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f1 AS Conn_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_back_step.a AS synalog_v0,
      Conn_sn_back_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_back_step AS Conn_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_delta;

DROP TABLE IF EXISTS synalog_home.Conn_sn_new;
CREATE TABLE synalog_home.Conn_sn_new AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_delta.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_delta AS Conn_sn_delta, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_step AS (SELECT
  Conn_MultBodyAggAux_f8.a AS a,
  Conn_MultBodyAggAux_f8.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f8 AS Conn_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_step.a AS synalog_v0,
      Conn_sn_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_step AS Conn_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_new;

DROP TABLE IF EXISTS synalog_home.Conn_sn_delta;
CREATE TABLE synalog_home.Conn_sn_delta AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_new.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_new AS Conn_sn_new, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_back_step AS (SELECT
  Conn_MultBodyAggAux_f1.a AS a,
  Conn_MultBodyAggAux_f1.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f1 AS Conn_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_back_step.a AS synalog_v0,
      Conn_sn_back_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_back_step AS Conn_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_delta;

DROP TABLE IF EXISTS synalog_home.Conn_sn_new;
CREATE TABLE synalog_home.Conn_sn_new AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_delta.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_delta AS Conn_sn_delta, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_step AS (SELECT
  Conn_MultBodyAggAux_f8.a AS a,
  Conn_MultBodyAggAux_f8.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f8 AS Conn_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_step.a AS synalog_v0,
      Conn_sn_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_step AS Conn_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_new;

DROP TABLE IF EXISTS synalog_home.Conn_sn_delta;
CREATE TABLE synalog_home.Conn_sn_delta AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_new.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_new AS Conn_sn_new, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_back_step AS (SELECT
  Conn_MultBodyAggAux_f1.a AS a,
  Conn_MultBodyAggAux_f1.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f1 AS Conn_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_back_step.a AS synalog_v0,
      Conn_sn_back_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_back_step AS Conn_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_delta;

DROP TABLE IF EXISTS synalog_home.Conn_sn_new;
CREATE TABLE synalog_home.Conn_sn_new AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_delta.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_delta AS Conn_sn_delta, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_delta.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_step AS (SELECT
  Conn_MultBodyAggAux_f8.a AS a,
  Conn_MultBodyAggAux_f8.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f8 AS Conn_MultBodyAggAux_f8
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_step.a AS synalog_v0,
      Conn_sn_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_step AS Conn_sn_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_new;

DROP TABLE IF EXISTS synalog_home.Conn_sn_delta;
CREATE TABLE synalog_home.Conn_sn_delta AS WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_2_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_0_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS a,
      t_3_E.a AS b
    FROM
      t_0_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_1_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_2_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Conn_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      U.a AS a,
      U.b AS b
    FROM
      t_1_U AS U
   UNION ALL
  
    SELECT
      Conn_sn_new.a AS a,
      t_3_U.b AS b
    FROM
      synalog_home.Conn_sn_new AS Conn_sn_new, t_1_U AS t_3_U
    WHERE
      (t_3_U.a = Conn_sn_new.b)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Conn_sn_back_step AS (SELECT
  Conn_MultBodyAggAux_f1.a AS a,
  Conn_MultBodyAggAux_f1.b AS b
FROM
  t_1_Conn_MultBodyAggAux_f1 AS Conn_MultBodyAggAux_f1
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Conn_sn_back_step.a AS synalog_v0,
      Conn_sn_back_step.b AS synalog_v1
    FROM
      t_0_Conn_sn_back_step AS Conn_sn_back_step
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Conn_sn_full.a <=> synalog_outer.synalog_k0) AND
      (Conn_sn_full.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Conn_sn_full SELECT * FROM synalog_home.Conn_sn_delta;

WITH t_0_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_3_Node AS (SELECT * FROM VALUES
  (1),
  (2),
  (3),
  (4),
  (5),
  (6),
  (7),
  (8),
  (9),
  (10),
  (11),
  (12)
AS UNUSED_TABLE_NAME(n)),
t_2_Comp_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Node.n AS n,
      Conn_sn_full.b AS c
    FROM
      t_3_Node AS Node, synalog_home.Conn_sn_full AS Conn_sn_full
    WHERE
      (Node.n = Conn_sn_full.a)
   UNION ALL
  
    SELECT
      t_4_Node.n AS n,
      t_4_Node.n AS c
    FROM
      t_3_Node AS t_4_Node
  
) AS UNUSED_TABLE_NAME  ),
t_1_Comp AS (SELECT
  Comp_MultBodyAggAux.n AS n,
  MIN(Comp_MultBodyAggAux.c) AS c
FROM
  t_2_Comp_MultBodyAggAux AS Comp_MultBodyAggAux
GROUP BY 1)
SELECT
  Comp.c AS c,
  SUM(1) AS m
FROM
  t_0_E AS E, t_1_Comp AS Comp
WHERE
  (Comp.n = E.a)
GROUP BY 1 ORDER BY c NULLS LAST, m NULLS LAST;