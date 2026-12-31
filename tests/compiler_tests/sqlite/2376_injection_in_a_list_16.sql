-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS s
FROM
  JSON_EACH(JSON_ARRAY(''' || (SELECT 1) || ''', 'other')) as x_1
WHERE
  (x_1.value != 'other');