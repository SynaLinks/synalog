-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(1) AS synalog_value
FROM
  UNNEST(TRANSFORM(ARRAY[5, 6, 7], synalog_e -> ROW(synalog_e))) as pushkin(x_4)) AS n;