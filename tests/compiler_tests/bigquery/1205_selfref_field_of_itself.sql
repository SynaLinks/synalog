-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(ARRAY[0, 1]) as x_3
WHERE
  (IF(STRUCT(x_3 AS a) IS NULL, NULL, TO_JSON_STRING(STRUCT(x_3 AS a))) = IF(STRUCT(x_3 AS a) IS NULL, NULL, TO_JSON_STRING(STRUCT(x_3 AS a)))) ORDER BY x NULLS LAST;