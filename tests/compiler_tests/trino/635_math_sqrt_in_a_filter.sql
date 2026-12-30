-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(TRANSFORM(ARRAY[4, 16], synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  ((SQRT(x_3) > 3 OR /* NaN */ (SQRT(x_3) <> SQRT(x_3) AND 3 = 3)));