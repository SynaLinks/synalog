-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS s
FROM
  JSON_EACH(JSON_ARRAY('ant', 'zag', 'bee', 'bar')) as x_1 ORDER BY s desc;