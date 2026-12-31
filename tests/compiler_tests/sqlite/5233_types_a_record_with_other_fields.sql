-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_EXTRACT(people.address, "$.city") AS city,
  SUM(1) AS n
FROM
  people
GROUP BY JSON_EXTRACT(people.address, "$.city") ORDER BY city NULLS LAST;