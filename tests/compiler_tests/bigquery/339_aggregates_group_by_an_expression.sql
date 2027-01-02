-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (MOD(x_2, NULLIF(2, 0))) AS k,
  SUM(1) AS n
FROM
  UNNEST(ARRAY[1, 2, 3, 4, 5]) as x_2
GROUP BY k ORDER BY k NULLS LAST;