-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MAX(x_1.value) AS m
FROM
  JSON_EACH(JSON_ARRAY(100, 9, 10)) as x_1;