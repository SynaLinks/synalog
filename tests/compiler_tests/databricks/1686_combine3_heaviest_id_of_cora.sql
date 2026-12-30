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
  (SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(Ship.kg IS NOT NULL AS known, Ship.kg AS value, Ship.id IS NOT NULL AS some, Ship.id AS key, Ship.id AS arg)), false), 0).arg AS synalog_value
FROM
  t_1_Ship AS Ship
WHERE
  (Ship.client = "cora")) AS id;