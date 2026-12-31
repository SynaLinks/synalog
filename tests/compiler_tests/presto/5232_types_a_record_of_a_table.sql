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
  People.id AS id
FROM
  synalog_home.synalog_home.People AS People
WHERE
  (People.address.city = 'Lyon') ORDER BY id;