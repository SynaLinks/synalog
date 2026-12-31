-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_4 AS a
FROM
  UNNEST(ARRAY[1, 2]) as x_4, UNNEST(ARRAY[1, 2]) as x_6
WHERE
  (x_4 <= x_6) AND
  (x_6 <= x_4) ORDER BY a NULLS LAST;