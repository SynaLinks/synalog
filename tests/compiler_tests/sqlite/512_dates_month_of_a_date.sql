-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUBSTR(x_2.value, 1, 7) AS m,
  SUM(1) AS n
FROM
  JSON_EACH(JSON_ARRAY('2024-01-03', '2024-01-20', '2024-02-11')) as x_2
GROUP BY SUBSTR(x_2.value, 1, 7) ORDER BY m NULLS LAST;