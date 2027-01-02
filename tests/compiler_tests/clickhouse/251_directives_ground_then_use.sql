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

DROP TABLE IF EXISTS synalog_home.V;
CREATE TABLE synalog_home.V ENGINE = MergeTree ORDER BY tuple() AS SELECT
  x_1 AS x
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [1, 2] AS x_1;

-- Interacting with table synalog_home.V

SELECT
  ((((V.x) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((V.x) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((V.x) * (2)) * toInt8(1)) - ((toFloat64(V.x)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS y
FROM
  synalog_home.V AS V ORDER BY y;