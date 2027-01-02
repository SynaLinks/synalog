-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  IF(IF(x_1 IS NULL, NULL, x_1.a) IS NULL, NULL, IF(x_1 IS NULL, NULL, x_1.a).n) AS n,
  IF(IF(x_1 IS NULL, NULL, x_1.a) IS NULL, NULL, IF(x_1 IS NULL, NULL, x_1.a).v) AS v
FROM
  UNNEST(TRANSFORM(ARRAY[CAST(ROW(CAST(ROW('p', 1) AS ROW(n varchar, v bigint))) AS ROW(a ROW(n varchar, v bigint))), CAST(ROW(CAST(ROW('q', 2) AS ROW(n varchar, v bigint))) AS ROW(a ROW(n varchar, v bigint)))], synalog_e -> ROW(synalog_e))) as pushkin(x_1) ORDER BY n;