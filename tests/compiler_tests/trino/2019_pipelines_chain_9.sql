-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_21 AS x
FROM
  UNNEST(TRANSFORM(ARRAY[1, 2, 3, 4, 5, 6, 7, 8], synalog_e -> ROW(synalog_e))) as pushkin(x_21)
WHERE
  (x_21 != 9) AND
  (x_21 != 8) AND
  (x_21 != 7) AND
  (x_21 != 6) AND
  (x_21 != 5) AND
  (x_21 != 4) AND
  (x_21 != 3) AND
  (x_21 != 2) AND
  (x_21 != 1);