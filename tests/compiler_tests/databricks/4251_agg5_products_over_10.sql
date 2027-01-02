-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_S AS (SELECT * FROM VALUES
  (1, "north", "ax", 3, 10.0E0),
  (2, "north", "ax", null, 10.0E0),
  (3, "north", "bo", 5, 4.0E0),
  (4, "south", "ax", 1, 12.0E0),
  (5, "south", "cy", 7, null),
  (6, "south", "cy", 2, 3.0E0),
  (7, "east", "bo", null, null),
  (8, null, "ax", 4, 9.0E0),
  (9, null, "dz", 6, 1.0E0),
  (10, "east", "dz", 8, 2.0E0),
  (11, "north", "cy", 3, 6.0E0),
  (12, "west", "ax", 9, 10.0E0)
AS UNUSED_TABLE_NAME(id, r, p, q, pr)),
t_1_T AS (SELECT
  S.p AS p,
  SUM(S.q) AS t
FROM
  t_2_S AS S
GROUP BY 1)
SELECT
  t_0_T.p AS p,
  t_0_T.t AS t
FROM
  t_1_T AS t_0_T
WHERE
  (t_0_T.t > 10) ORDER BY p NULLS LAST;