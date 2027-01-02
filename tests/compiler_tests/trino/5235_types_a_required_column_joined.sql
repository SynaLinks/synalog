-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Buyers;
CREATE TABLE synalog_home.synalog_home.Buyers AS SELECT
  buyers.id AS id,
  buyers.name AS name
FROM
  buyers;

-- Interacting with table synalog_home.synalog_home.Buyers

DROP TABLE IF EXISTS synalog_home.synalog_home.Buys;
CREATE TABLE synalog_home.synalog_home.Buys AS SELECT
  buys.buyer AS buyer,
  buys.item AS item
FROM
  buys;

-- Interacting with table synalog_home.synalog_home.Buys

SELECT
  Buyers.name AS name,
  Buys.item AS item
FROM
  synalog_home.synalog_home.Buyers AS Buyers, synalog_home.synalog_home.Buys AS Buys
WHERE
  (Buys.buyer = Buyers.id) ORDER BY name;