-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS s
FROM
  UNNEST(ARRAY["abc", "abcd"]) as x_3
WHERE
  (x_3 LIKE "abc");