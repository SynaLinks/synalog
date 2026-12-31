-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS t,
  ARRAY_LENGTH(SPLIT(x_3, " ")) AS n
FROM
  UNNEST(ARRAY["hello", "a b c"]) as x_3 ORDER BY t NULLS LAST;