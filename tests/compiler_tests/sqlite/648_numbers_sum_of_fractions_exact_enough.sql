-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(x_2.value) AS t
FROM
  JSON_EACH(JSON_ARRAY(0.25, 0.25, 0.5)) as x_2;