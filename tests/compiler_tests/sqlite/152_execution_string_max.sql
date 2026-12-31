-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MAX(x_2.value) AS n
FROM
  JSON_EACH(JSON_ARRAY('apple', 'pear', 'fig')) as x_2;