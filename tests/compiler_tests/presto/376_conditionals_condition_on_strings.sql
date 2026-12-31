-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS s,
  CASE WHEN (x_3 < 'h') THEN 'early' ELSE 'late' END AS w
FROM
  UNNEST(TRANSFORM(ARRAY['a', 'm'], synalog_e -> ROW(synalog_e))) as pushkin(x_3) ORDER BY s;