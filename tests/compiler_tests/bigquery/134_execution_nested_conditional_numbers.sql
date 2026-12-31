-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_4 AS x,
  CASE WHEN (x_4 < 0) THEN - x_4 ELSE x_4 END AS a
FROM
  UNNEST(ARRAY[2, -3]) as x_4 ORDER BY x NULLS LAST;