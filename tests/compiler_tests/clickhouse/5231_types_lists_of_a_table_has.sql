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

DROP TABLE IF EXISTS synalog_home.Baskets;
CREATE TABLE synalog_home.Baskets ENGINE = Memory AS SELECT
  baskets.id AS id,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [baskets.items]), 1) AS Variant(Array(Nullable(String)))) AS items,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [baskets.sizes]), 1) AS Variant(Array(Nullable(Int64)))) AS sizes
FROM
  baskets;

-- Interacting with table synalog_home.Baskets

SELECT
  Baskets.id AS id
FROM
  synalog_home.Baskets AS Baskets
  ARRAY JOIN arrayConcat(Baskets.items) AS x_3
WHERE
  ('ink' = x_3) ORDER BY id;