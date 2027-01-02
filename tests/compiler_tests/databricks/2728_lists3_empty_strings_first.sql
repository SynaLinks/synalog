-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_S AS (SELECT * FROM VALUES
  (1, ARRAY("a", "b")),
  (2, CAST(ARRAY() AS ARRAY<STRING>)),
  (3, CAST(null AS ARRAY<STRING>))
AS UNUSED_TABLE_NAME(k, l))
SELECT
  S.k AS k,
  (CASE WHEN 0 < 0 THEN NULL ELSE TRY_ELEMENT_AT(S.l, CAST(0 AS INT) + 1) END) AS e
FROM
  t_0_S AS S ORDER BY k NULLS LAST;