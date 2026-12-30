-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(TRANSFORM(ARRAY[5, 6], synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  NOT (CONTAINS(FILTER(ARRAY[5, 6], x -> x IS NOT NULL), x_3)) ORDER BY x;