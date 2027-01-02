-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Ship AS (SELECT * FROM VALUES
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
t_1_City_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Ship.src AS c
    FROM
      t_2_Ship AS Ship
   UNION ALL
  
    SELECT
      t_3_Ship.dst AS c
    FROM
      t_2_Ship AS t_3_Ship
  
) AS UNUSED_TABLE_NAME  ),
t_0_City AS (SELECT
  City_MultBodyAggAux.c AS c
FROM
  t_1_City_MultBodyAggAux AS City_MultBodyAggAux
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS c,
  COALESCE(synalog_computed.synalog_c0, 0) AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      City.c AS synalog_v0
    FROM
      t_0_City AS City
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      SUM(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_2_Ship AS t_4_Ship
    WHERE
      (t_4_Ship.src = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed ORDER BY c NULLS LAST, n NULLS LAST;