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
  (CASE WHEN 0 < 0 THEN NULL ELSE TRY_ELEMENT_AT(t_0_L.l, CAST(0 AS INT) + 1) END) AS x
FROM
  t_1_L AS t_0_L
WHERE
  (ARRAY_SIZE(t_0_L.l) > 0) ORDER BY id NULLS LAST, x NULLS LAST;