-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_E AS (SELECT * FROM VALUES
  (1, "ann", null, 10, 5000),
  (2, "bob", 1, 10, 4000),
  (3, "cid", 1, 20, 4200),
  (4, "dee", 2, 10, 3000),
  (5, "eve", 3, 20, 3100),
  (6, "fay", 3, null, 2900),
  (7, "gus", null, 30, 6000),
  (8, "hal", 7, 30, 2500)
AS UNUSED_TABLE_NAME(id, n, boss, d, pay))
SELECT
  E.n AS n
FROM
  t_0_E AS E
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_0_E AS t_1_E
  WHERE
    (t_1_E.boss = E.id)) IS NULL) ORDER BY n NULLS LAST;