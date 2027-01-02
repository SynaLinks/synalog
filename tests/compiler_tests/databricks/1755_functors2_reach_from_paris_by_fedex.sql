-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta_f9;
CREATE TABLE synalog_home.Reach_sn_delta_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_0_Reach_MultBodyAggAux_f2_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Reach_MultBodyAggAux_f2_f9.a AS a,
  Reach_MultBodyAggAux_f2_f9.b AS b
FROM
  t_0_Reach_MultBodyAggAux_f2_f9 AS Reach_MultBodyAggAux_f2_f9
GROUP BY 1, 2;

-- Interacting with table synalog_home.Reach_sn_delta_f9

DROP TABLE IF EXISTS synalog_home.Reach_sn_t0_f9;
CREATE TABLE synalog_home.Reach_sn_t0_f9 AS SELECT
  Reach_sn_delta_f9.a AS a,
  Reach_sn_delta_f9.b AS b
FROM
  synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t0_f9

DROP TABLE IF EXISTS synalog_home.Reach_sn_t1_f9;
CREATE TABLE synalog_home.Reach_sn_t1_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f3_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_t0_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_t0_f9 AS Reach_sn_t0_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_t0_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r1_f9 AS (SELECT
  Reach_MultBodyAggAux_f3_f9.a AS a,
  Reach_MultBodyAggAux_f3_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f3_f9 AS Reach_MultBodyAggAux_f3_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r1_f9.a AS a,
  Reach_sn_r1_f9.b AS b
FROM
  t_0_Reach_sn_r1_f9 AS Reach_sn_r1_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t1_f9

DROP TABLE IF EXISTS synalog_home.Reach_sn_t2_f9;
CREATE TABLE synalog_home.Reach_sn_t2_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f4_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_t1_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_t1_f9 AS Reach_sn_t1_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_t1_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r2_f9 AS (SELECT
  Reach_MultBodyAggAux_f4_f9.a AS a,
  Reach_MultBodyAggAux_f4_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f4_f9 AS Reach_MultBodyAggAux_f4_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r2_f9.a AS a,
  Reach_sn_r2_f9.b AS b
FROM
  t_0_Reach_sn_r2_f9 AS Reach_sn_r2_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t2_f9

DROP TABLE IF EXISTS synalog_home.Reach_sn_t3_f9;
CREATE TABLE synalog_home.Reach_sn_t3_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f5_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_t2_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_t2_f9 AS Reach_sn_t2_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_t2_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r3_f9 AS (SELECT
  Reach_MultBodyAggAux_f5_f9.a AS a,
  Reach_MultBodyAggAux_f5_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f5_f9 AS Reach_MultBodyAggAux_f5_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r3_f9.a AS a,
  Reach_sn_r3_f9.b AS b
FROM
  t_0_Reach_sn_r3_f9 AS Reach_sn_r3_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t3_f9

DROP TABLE IF EXISTS synalog_home.Reach_sn_t4_f9;
CREATE TABLE synalog_home.Reach_sn_t4_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f6_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_t3_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_t3_f9 AS Reach_sn_t3_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_t3_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r4_f9 AS (SELECT
  Reach_MultBodyAggAux_f6_f9.a AS a,
  Reach_MultBodyAggAux_f6_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f6_f9 AS Reach_MultBodyAggAux_f6_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r4_f9.a AS a,
  Reach_sn_r4_f9.b AS b
FROM
  t_0_Reach_sn_r4_f9 AS Reach_sn_r4_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t4_f9

DROP TABLE IF EXISTS synalog_home.Reach_sn_t5_f9;
CREATE TABLE synalog_home.Reach_sn_t5_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f7_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_t4_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_t4_f9 AS Reach_sn_t4_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_t4_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_r5_f9 AS (SELECT
  Reach_MultBodyAggAux_f7_f9.a AS a,
  Reach_MultBodyAggAux_f7_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f7_f9 AS Reach_MultBodyAggAux_f7_f9
GROUP BY 1, 2)
SELECT
  Reach_sn_r5_f9.a AS a,
  Reach_sn_r5_f9.b AS b
FROM
  t_0_Reach_sn_r5_f9 AS Reach_sn_r5_f9
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Reach_sn_t5_f9

DROP TABLE IF EXISTS synalog_home.Reach_sn_full_f9;
CREATE TABLE synalog_home.Reach_sn_full_f9 AS SELECT * FROM (
  
    SELECT
      Reach_sn_delta_f9.a AS a,
      Reach_sn_delta_f9.b AS b
    FROM
      synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9
   UNION ALL
  
    SELECT
      Reach_sn_t1_f9.a AS a,
      Reach_sn_t1_f9.b AS b
    FROM
      synalog_home.Reach_sn_t1_f9 AS Reach_sn_t1_f9
   UNION ALL
  
    SELECT
      Reach_sn_t2_f9.a AS a,
      Reach_sn_t2_f9.b AS b
    FROM
      synalog_home.Reach_sn_t2_f9 AS Reach_sn_t2_f9
   UNION ALL
  
    SELECT
      Reach_sn_t3_f9.a AS a,
      Reach_sn_t3_f9.b AS b
    FROM
      synalog_home.Reach_sn_t3_f9 AS Reach_sn_t3_f9
   UNION ALL
  
    SELECT
      Reach_sn_t4_f9.a AS a,
      Reach_sn_t4_f9.b AS b
    FROM
      synalog_home.Reach_sn_t4_f9 AS Reach_sn_t4_f9
   UNION ALL
  
    SELECT
      Reach_sn_t5_f9.a AS a,
      Reach_sn_t5_f9.b AS b
    FROM
      synalog_home.Reach_sn_t5_f9 AS Reach_sn_t5_f9
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Reach_sn_full_f9

DROP TABLE IF EXISTS synalog_home.Reach_sn_new_f9;
CREATE TABLE synalog_home.Reach_sn_new_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_delta_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_delta_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f8_f9.a AS a,
  Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f8_f9 AS Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step_f9.a AS synalog_v0,
      Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_step_f9 AS Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a <=> synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta_f9;
CREATE TABLE synalog_home.Reach_sn_delta_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_new_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_new_f9 AS Reach_sn_new_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_new_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f1_f9.a AS a,
  Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f1_f9 AS Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step_f9.a AS synalog_v0,
      Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_back_step_f9 AS Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a <=> synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new_f9;
CREATE TABLE synalog_home.Reach_sn_new_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_delta_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_delta_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f8_f9.a AS a,
  Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f8_f9 AS Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step_f9.a AS synalog_v0,
      Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_step_f9 AS Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a <=> synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta_f9;
CREATE TABLE synalog_home.Reach_sn_delta_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_new_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_new_f9 AS Reach_sn_new_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_new_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f1_f9.a AS a,
  Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f1_f9 AS Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step_f9.a AS synalog_v0,
      Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_back_step_f9 AS Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a <=> synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.Reach_sn_delta_f9;

DROP TABLE IF EXISTS synalog_home.Reach_sn_new_f9;
CREATE TABLE synalog_home.Reach_sn_new_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f8_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_delta_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_delta_f9 AS Reach_sn_delta_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_delta_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f8_f9.a AS a,
  Reach_MultBodyAggAux_f8_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f8_f9 AS Reach_MultBodyAggAux_f8_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_step_f9.a AS synalog_v0,
      Reach_sn_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_step_f9 AS Reach_sn_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a <=> synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.Reach_sn_new_f9;

DROP TABLE IF EXISTS synalog_home.Reach_sn_delta_f9;
CREATE TABLE synalog_home.Reach_sn_delta_f9 AS WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier)),
t_1_Reach_MultBodyAggAux_f1_f9 AS (SELECT * FROM (
  
    SELECT
      Ship.src AS a,
      Ship.dst AS b
    FROM
      t_1_Ship AS Ship
    WHERE
      (Ship.carrier = "fedex")
   UNION ALL
  
    SELECT
      Reach_sn_new_f9.a AS a,
      t_3_Ship.dst AS b
    FROM
      synalog_home.Reach_sn_new_f9 AS Reach_sn_new_f9, t_1_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "fedex") AND
      (Reach_sn_new_f9.b = t_3_Ship.src)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_sn_back_step_f9 AS (SELECT
  Reach_MultBodyAggAux_f1_f9.a AS a,
  Reach_MultBodyAggAux_f1_f9.b AS b
FROM
  t_1_Reach_MultBodyAggAux_f1_f9 AS Reach_MultBodyAggAux_f1_f9
GROUP BY 1, 2)
SELECT
  synalog_computed.synalog_v0 AS a,
  synalog_computed.synalog_v1 AS b
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reach_sn_back_step_f9.a AS synalog_v0,
      Reach_sn_back_step_f9.b AS synalog_v1
    FROM
      t_0_Reach_sn_back_step_f9 AS Reach_sn_back_step_f9
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
    WHERE
      (Reach_sn_full_f9.a <=> synalog_outer.synalog_k0) AND
      (Reach_sn_full_f9.b <=> synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1, 2;

INSERT INTO synalog_home.Reach_sn_full_f9 SELECT * FROM synalog_home.Reach_sn_delta_f9;

SELECT
  Reach_sn_full_f9.b AS b
FROM
  synalog_home.Reach_sn_full_f9 AS Reach_sn_full_f9
WHERE
  ("paris" = Reach_sn_full_f9.a);