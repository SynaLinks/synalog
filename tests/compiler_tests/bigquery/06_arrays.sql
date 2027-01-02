-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_9 AS c,
  ((CASE WHEN x_9 IS NOT NULL AND ARRAY["red", "blue", "yellow"] IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST(ARRAY["red", "blue", "yellow"]) AS synalog_m WHERE synalog_m = x_9) END)) AS is_primary
FROM
  UNNEST(ARRAY["red", "green", "blue"]) as x_9 ORDER BY c NULLS LAST;