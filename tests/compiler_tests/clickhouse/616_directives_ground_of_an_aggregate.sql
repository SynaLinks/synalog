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

DROP TABLE IF EXISTS synalog_home.T;
CREATE TABLE synalog_home.T ENGINE = MergeTree ORDER BY tuple() AS SELECT
  (((SUM(x_2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(x_2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(x_2)) * toInt8(1)) - (SUM(toFloat64(x_2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [1, 2] AS x_2;

-- Interacting with table synalog_home.T

SELECT
  t_0_T.t AS a,
  t_1_T.t AS b
FROM
  synalog_home.T AS t_0_T, synalog_home.T AS t_1_T;