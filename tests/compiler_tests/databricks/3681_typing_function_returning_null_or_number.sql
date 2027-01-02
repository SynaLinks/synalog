-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1),
  (4)
AS UNUSED_TABLE_NAME(x))
SELECT
  V.x AS x,
  CASE WHEN ((MOD(V.x, NULLIF(2, 0))) = 0) THEN (CAST(V.x AS DOUBLE) / NULLIF(2, 0)) ELSE null END AS h
FROM
  t_0_V AS V ORDER BY x NULLS LAST;