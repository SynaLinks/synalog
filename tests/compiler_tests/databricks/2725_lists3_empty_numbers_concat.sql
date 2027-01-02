-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_F AS (SELECT * FROM VALUES
  (1, ARRAY(3, 4)),
  (2, CAST(ARRAY() AS ARRAY<BIGINT>)),
  (3, ARRAY(5))
AS UNUSED_TABLE_NAME(k, l))
SELECT
  F.k AS k,
  ARRAY_SIZE(CONCAT(F.l, ARRAY(9))) AS n
FROM
  t_0_F AS F ORDER BY k NULLS LAST;