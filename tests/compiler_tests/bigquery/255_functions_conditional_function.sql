-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CASE WHEN (x_7 < 0) THEN -1 ELSE 1 END AS s,
  x_7 AS x
FROM
  UNNEST(ARRAY[5, -5]) as x_7 ORDER BY x NULLS LAST;