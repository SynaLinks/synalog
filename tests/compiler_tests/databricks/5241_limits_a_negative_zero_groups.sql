-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_F AS (SELECT * FROM VALUES
  (1, 0.0E0),
  (2, -0.0E0),
  (3, ((0.0E0) * (-1)))
AS UNUSED_TABLE_NAME(i, x)),
t_1_Group AS (SELECT
  F.x AS x,
  SUM(1) AS n
FROM
  t_2_F AS F
GROUP BY 1)
SELECT
  t_0_Group.n AS n
FROM
  t_1_Group AS t_0_Group;