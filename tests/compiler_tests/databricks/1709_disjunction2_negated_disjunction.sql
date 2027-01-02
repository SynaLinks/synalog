-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Ship AS (SELECT * FROM VALUES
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
t_2_Excluded_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_3_Ship.id AS id
    FROM
      t_0_Ship AS t_3_Ship
    WHERE
      (t_3_Ship.carrier = "dhl")
   UNION ALL
  
    SELECT
      t_4_Ship.id AS id
    FROM
      t_0_Ship AS t_4_Ship
    WHERE
      (t_4_Ship.client = "acme")
  
) AS UNUSED_TABLE_NAME  ),
t_1_Excluded AS (SELECT
  Excluded_MultBodyAggAux.id AS id
FROM
  t_2_Excluded_MultBodyAggAux AS Excluded_MultBodyAggAux
GROUP BY 1)
SELECT
  Ship.id AS id
FROM
  t_0_Ship AS Ship
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_1_Excluded AS Excluded
  WHERE
    (Excluded.id = Ship.id)) IS NULL) ORDER BY id NULLS LAST;