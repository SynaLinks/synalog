-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  people.address.city AS city,
  SUM(1) AS n
FROM
  people
GROUP BY city ORDER BY city NULLS LAST;