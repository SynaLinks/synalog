-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_2.value AS x
FROM
  JSON_EACH(JSON_ARRAY(5, 6)) as x_2, JSON_EACH(JSON_ARRAY(5, 6)) as x_4
WHERE
  (x_4.value = x_2.value) ORDER BY x NULLS LAST;