-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Baskets;
CREATE TABLE synalog_home.synalog_home.Baskets AS SELECT
  baskets.id AS id,
  baskets.items AS items,
  baskets.sizes AS sizes
FROM
  baskets;

-- Interacting with table synalog_home.synalog_home.Baskets

SELECT
  Baskets.id AS id
FROM
  synalog_home.synalog_home.Baskets AS Baskets, UNNEST(TRANSFORM(Baskets.items, synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  ('ink' = x_3) ORDER BY id;