-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_O AS (SELECT * FROM VALUES
  (1, "ann", 30),
  (2, "ann", 12),
  (3, "bob", 50),
  (4, "cid", 7),
  (5, "cid", 7),
  (6, "cid", 40),
  (7, "bob", 5)
AS UNUSED_TABLE_NAME(id, c, amt))
SELECT
  SUM(1) AS n
FROM
  t_0_O AS O
WHERE
  (O.amt > (SELECT
    AVG(CAST(t_1_O.amt AS DOUBLE)) AS synalog_value
  FROM
    t_0_O AS t_1_O
  WHERE
    (t_1_O.c = "cid"))) AND
  (O.c = "cid")
HAVING COUNT(*) >= 0;