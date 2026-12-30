-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_N AS (SELECT * FROM VALUES
  (1, "x"),
  (2, "y"),
  (3, "z")
AS UNUSED_TABLE_NAME(n, s))
SELECT
  t_0_N.n AS n
FROM
  t_1_N AS t_0_N
WHERE
  (t_0_N.n <= CAST(ROUND(CAST("2" AS DECIMAL(38,18))) AS BIGINT)) ORDER BY n NULLS LAST;