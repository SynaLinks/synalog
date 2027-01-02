-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM VALUES
  (1, ARRAY(3, 1, 2)),
  (2, CAST(ARRAY() AS ARRAY<BIGINT>)),
  (3, ARRAY(5)),
  (4, ARRAY(7, 7, 8, 9))
AS UNUSED_TABLE_NAME(id, l))
SELECT
  t_0_L.id AS id,
  ARRAY_SIZE(CONCAT(t_0_L.l, ARRAY(0))) AS n
FROM
  t_1_L AS t_0_L ORDER BY id NULLS LAST, n NULLS LAST;