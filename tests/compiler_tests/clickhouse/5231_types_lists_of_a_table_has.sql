-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.Baskets;
CREATE TABLE synalog_home.Baskets ENGINE = Memory AS SELECT
  baskets.id AS id,
  baskets.items AS items,
  baskets.sizes AS sizes
FROM
  baskets;

-- Interacting with table synalog_home.Baskets

SELECT
  Baskets.id AS id
FROM
  synalog_home.Baskets AS Baskets
  ARRAY JOIN Baskets.items AS x_3
WHERE
  ('ink' = x_3) ORDER BY id;