-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.Buyers;
CREATE TABLE synalog_home.Buyers ENGINE = Memory AS SELECT
  buyers.id AS id,
  buyers.name AS name
FROM
  buyers;

-- Interacting with table synalog_home.Buyers

DROP TABLE IF EXISTS synalog_home.Buys;
CREATE TABLE synalog_home.Buys ENGINE = Memory AS SELECT
  buys.buyer AS buyer,
  buys.item AS item
FROM
  buys;

-- Interacting with table synalog_home.Buys

SELECT
  Buyers.name AS name,
  Buys.item AS item
FROM
  synalog_home.Buyers AS Buyers, synalog_home.Buys AS Buys
WHERE
  (Buys.buyer = Buyers.id) ORDER BY name;