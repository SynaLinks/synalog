-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(ARRAY[1, 2, 3, 4]) as x_3
WHERE
  ((CASE WHEN x_3 IS NOT NULL AND ARRAY[2, 4] IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST(ARRAY[2, 4]) AS synalog_m WHERE synalog_m = x_3) END)) ORDER BY x NULLS LAST;