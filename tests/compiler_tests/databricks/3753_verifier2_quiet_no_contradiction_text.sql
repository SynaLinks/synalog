-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_N AS (SELECT * FROM VALUES
  (1, "x"),
  (2, "y"),
  (3, "z")
AS UNUSED_TABLE_NAME(n, s))
SELECT
  t_0_N.s AS s
FROM
  t_1_N AS t_0_N
WHERE
  (t_0_N.s > "a") AND
  (t_0_N.s < "z");