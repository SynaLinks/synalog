-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.People;
CREATE TABLE synalog_home.synalog_home.People AS SELECT
  people.id AS id,
  people.address AS address
FROM
  people;

-- Interacting with table synalog_home.synalog_home.People

SELECT
  People.address.city AS city,
  SUM(1) AS n
FROM
  synalog_home.synalog_home.People AS People
GROUP BY 1 ORDER BY city;