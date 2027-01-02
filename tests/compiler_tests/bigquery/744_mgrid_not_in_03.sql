-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(ARRAY[5, 6]) as x_3
WHERE
  NOT ((CASE WHEN x_3 IS NOT NULL AND ARRAY[5, 6] IS NOT NULL THEN EXISTS(SELECT 1 FROM UNNEST(ARRAY[5, 6]) AS synalog_m WHERE synalog_m = x_3) END)) ORDER BY x NULLS LAST;