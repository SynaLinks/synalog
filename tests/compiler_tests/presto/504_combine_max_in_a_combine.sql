-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  MAX(x_4) AS synalog_value
FROM
  UNNEST(TRANSFORM(ARRAY[4, 9, 2], synalog_e -> ROW(synalog_e))) as pushkin(x_4)) AS m;