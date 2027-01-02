-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(TRANSFORM(ARRAY[0, 1, 2, 4], synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  (x_3 = ((((2) * (x_3))) - (x_3))) ORDER BY x;