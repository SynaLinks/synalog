-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  (1, 3, "ab"),
  (2, -4, "hello"),
  (3, 0, ""),
  (4, null, "x"),
  (5, 12, null),
  (6, 7, "seven")
AS UNUSED_TABLE_NAME(k, x, s))
SELECT
  t_0_V.k AS k,
  (((CASE WHEN -2 IS NULL OR (CASE WHEN t_0_V.x IS NULL OR 2 IS NULL THEN NULL ELSE LEAST(t_0_V.x, 2) END) IS NULL THEN NULL ELSE GREATEST(-2, (CASE WHEN t_0_V.x IS NULL OR 2 IS NULL THEN NULL ELSE LEAST(t_0_V.x, 2) END)) END)) * ((CASE WHEN -2 IS NULL OR (CASE WHEN t_0_V.x IS NULL OR 2 IS NULL THEN NULL ELSE LEAST(t_0_V.x, 2) END) IS NULL THEN NULL ELSE GREATEST(-2, (CASE WHEN t_0_V.x IS NULL OR 2 IS NULL THEN NULL ELSE LEAST(t_0_V.x, 2) END)) END))) AS v
FROM
  t_1_V AS t_0_V ORDER BY k NULLS LAST;