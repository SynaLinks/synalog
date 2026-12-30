-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_9 AS c,
  (CONTAINS(FILTER(ARRAY['red', 'blue', 'yellow'], x -> x IS NOT NULL), x_9)) AS is_primary
FROM
  UNNEST(TRANSFORM(ARRAY['red', 'green', 'blue'], synalog_e -> ROW(synalog_e))) as pushkin(x_9) ORDER BY c;