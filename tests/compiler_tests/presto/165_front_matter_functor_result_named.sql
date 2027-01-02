-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  UNNEST(TRANSFORM(ARRAY[3], synalog_e -> ROW(synalog_e))) as pushkin(x_2) ORDER BY n;