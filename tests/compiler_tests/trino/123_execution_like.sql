-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS w
FROM
  UNNEST(TRANSFORM(ARRAY['apple', 'banana', 'apricot'], synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  (x_3 LIKE 'ap%' ESCAPE '\') ORDER BY w;