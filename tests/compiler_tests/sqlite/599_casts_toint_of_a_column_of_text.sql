-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(SYNALOG_INT64(x_2.value)) AS t
FROM
  JSON_EACH(JSON_ARRAY('5', '10')) as x_2;