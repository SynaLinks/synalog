-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x,
  (MOD(x_3, NULLIF(3, 0))) AS r
FROM
  UNNEST(ARRAY[-7, 7]) as x_3 ORDER BY x NULLS LAST;