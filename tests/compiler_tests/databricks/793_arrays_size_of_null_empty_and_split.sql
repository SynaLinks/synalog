-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1, ""),
  (2, "a,b"),
  (3, null)
AS UNUSED_TABLE_NAME(k, s))
SELECT
  V.k AS k,
  ARRAY_SIZE(SPLIT(V.s, REGEXP_REPLACE(",", '([^a-zA-Z0-9])', '\\\\$1'))) AS n
FROM
  t_0_V AS V ORDER BY k NULLS LAST;