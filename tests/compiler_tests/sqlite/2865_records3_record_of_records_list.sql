-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_EXTRACT(JSON_EXTRACT(x_1.value, "$.p"), "$.n") AS n,
  JSON_EXTRACT(JSON_EXTRACT(x_1.value, "$.p"), "$.v") AS v
FROM
  JSON_EACH(JSON_ARRAY(JSON(JSON_OBJECT('p', JSON(JSON_OBJECT('n', 'x', 'v', 1)))), JSON(JSON_OBJECT('p', JSON(JSON_OBJECT('n', 'y', 'v', 2)))))) as x_1 ORDER BY n NULLS LAST;