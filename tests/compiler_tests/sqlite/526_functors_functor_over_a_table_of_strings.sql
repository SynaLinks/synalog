-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  UPPER(x_4.value) AS u
FROM
  JSON_EACH(JSON_ARRAY('a', 'b')) as x_4 ORDER BY u NULLS LAST;