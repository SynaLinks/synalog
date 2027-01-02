-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM VALUES
  (1, ARRAY(1, 2, 3)),
  (2, CAST(ARRAY() AS ARRAY<BIGINT>)),
  (3, ARRAY(7)),
  (4, ARRAY(5, 5, 9, 1))
AS UNUSED_TABLE_NAME(k, l))
SELECT
  t_0_L.k AS k,
  (CASE WHEN 10 < 0 THEN NULL ELSE TRY_ELEMENT_AT(t_0_L.l, CAST(10 AS INT) + 1) END) AS v
FROM
  t_1_L AS t_0_L ORDER BY k NULLS LAST;