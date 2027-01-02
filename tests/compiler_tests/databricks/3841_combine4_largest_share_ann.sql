-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_O AS (SELECT * FROM VALUES
  (1, "ann", 30),
  (2, "ann", 12),
  (3, "bob", 50),
  (4, "cid", 7),
  (5, "cid", 7),
  (6, "cid", 40),
  (7, "bob", 5)
AS UNUSED_TABLE_NAME(id, c, amt))
SELECT
  MAX((CAST(O.amt AS DOUBLE) / NULLIF((SELECT
  SUM(t_0_O.amt) AS synalog_value
FROM
  t_1_O AS t_0_O
WHERE
  (t_0_O.c = "ann")), 0))) AS s
FROM
  t_1_O AS O
WHERE
  (O.c = "ann")
HAVING COUNT(*) >= 0;