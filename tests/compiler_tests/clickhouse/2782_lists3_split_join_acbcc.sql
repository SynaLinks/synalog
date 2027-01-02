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

SELECT
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull('a,b,c'), NULL, splitByString(',', ifNull('a,b,c', '')))]), 1) AS n,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, arrayStringConcat(arrayConcat(synalog_l0), ',')), [if(isNull('a,b,c'), NULL, splitByString(',', ifNull('a,b,c', '')))]), 1) AS s;