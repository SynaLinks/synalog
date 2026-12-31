-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MIN(x_2) AS m
FROM
  UNNEST(TRANSFORM(ARRAY['pear', 'apple', 'fig'], synalog_e -> ROW(synalog_e))) as pushkin(x_2);