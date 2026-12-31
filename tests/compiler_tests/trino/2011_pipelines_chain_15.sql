-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_33 AS x
FROM
  UNNEST(TRANSFORM(ARRAY[1, 2, 3, 4, 5, 6, 7, 8], synalog_e -> ROW(synalog_e))) as pushkin(x_33)
WHERE
  (x_33 != 15) AND
  (x_33 != 14) AND
  (x_33 != 13) AND
  (x_33 != 12) AND
  (x_33 != 11) AND
  (x_33 != 10) AND
  (x_33 != 9) AND
  (x_33 != 8) AND
  (x_33 != 7) AND
  (x_33 != 6) AND
  (x_33 != 5) AND
  (x_33 != 4) AND
  (x_33 != 3) AND
  (x_33 != 2) AND
  (x_33 != 1);