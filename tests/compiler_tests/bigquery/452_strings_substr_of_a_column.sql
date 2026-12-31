-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUBSTR(x_2, 1, 2) AS p
FROM
  UNNEST(ARRAY["apple", "pear"]) as x_2 ORDER BY p NULLS LAST;