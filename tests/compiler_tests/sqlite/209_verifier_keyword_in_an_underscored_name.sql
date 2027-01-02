-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  JSON_EACH(JSON_ARRAY(1, 1, 2)) as x_2 ORDER BY n NULLS LAST;