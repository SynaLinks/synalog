-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM VALUES
  (1, ARRAY(ARRAY(1, 2), ARRAY(3))),
  (2, ARRAY(ARRAY(3), ARRAY(1))),
  (3, ARRAY(ARRAY(7)))
AS UNUSED_TABLE_NAME(i, l))
SELECT
  t_0_L.i AS i,
  4 AS j
FROM
  t_1_L AS t_0_L
WHERE
  (t_0_L.l = ARRAY(ARRAY(1, 2), ARRAY(3)));