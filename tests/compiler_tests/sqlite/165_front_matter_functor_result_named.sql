-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  JSON_EACH(JSON_ARRAY(3)) as x_2 ORDER BY n NULLS LAST;