-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  AVG(x_2.value) AS a
FROM
  JSON_EACH(JSON_ARRAY(1, 2)) as x_2;