-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS name
FROM
  JSON_EACH(JSON_ARRAY('rome', 'paris', 'oslo')) as x_1 ORDER BY name NULLS LAST;