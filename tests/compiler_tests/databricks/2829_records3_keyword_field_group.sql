-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_V AS (SELECT * FROM VALUES
  (1),
  (2)
AS UNUSED_TABLE_NAME(k))
SELECT
  t_1_V.k AS k,
  ((t_1_V.k) * (2)) AS v
FROM
  t_2_V AS t_1_V ORDER BY k NULLS LAST;