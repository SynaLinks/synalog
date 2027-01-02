-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Ship AS (SELECT * FROM VALUES
  (1, "acme", "paris", "lyon", 12, "dhl"),
  (2, "acme", "lyon", "nice", 5, "ups"),
  (3, "bolt", "paris", "nice", 30, "dhl"),
  (4, "bolt", "nice", "rome", 8, "fedex"),
  (5, "cora", "rome", "milan", 14, "ups"),
  (6, "cora", "milan", "paris", 3, "dhl"),
  (7, "acme", "paris", "rome", 22, "fedex"),
  (8, "dune", "lyon", "paris", 9, "ups"),
  (9, "dune", "nice", "lyon", 11, "dhl")
AS UNUSED_TABLE_NAME(id, client, src, dst, kg, carrier))
SELECT
  Ship.src AS a,
  Ship.dst AS b
FROM
  t_1_Ship AS Ship, t_1_Ship AS t_0_Ship
WHERE
  (Ship.src < Ship.dst) AND
  (t_0_Ship.src = Ship.dst) AND
  (t_0_Ship.dst = Ship.src)
GROUP BY 1, 2 ORDER BY a NULLS LAST, b NULLS LAST;