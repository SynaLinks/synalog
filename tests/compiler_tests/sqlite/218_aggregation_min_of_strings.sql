-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MIN(x_2.value) AS m
FROM
  JSON_EACH(JSON_ARRAY('pear', 'apple', 'fig')) as x_2;