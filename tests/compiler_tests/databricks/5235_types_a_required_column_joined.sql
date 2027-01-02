-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  buyers.name AS name,
  buys.item AS item
FROM
  buyers, buys
WHERE
  (buys.buyer = buyers.id) ORDER BY name NULLS LAST;