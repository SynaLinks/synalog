-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  IF(IF(x_1 IS NULL, NULL, x_1.p) IS NULL, NULL, IF(x_1 IS NULL, NULL, x_1.p).n) AS n,
  IF(IF(x_1 IS NULL, NULL, x_1.p) IS NULL, NULL, IF(x_1 IS NULL, NULL, x_1.p).v) AS v
FROM
  UNNEST(TRANSFORM(ARRAY[CAST(ROW(CAST(ROW('x', 1) AS ROW(n varchar, v bigint))) AS ROW(p ROW(n varchar, v bigint))), CAST(ROW(CAST(ROW('y', 2) AS ROW(n varchar, v bigint))) AS ROW(p ROW(n varchar, v bigint)))], synalog_e -> ROW(synalog_e))) as pushkin(x_1) ORDER BY n;