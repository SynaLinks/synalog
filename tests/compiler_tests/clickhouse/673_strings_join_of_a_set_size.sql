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

WITH t_0_C AS (SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [if(count() = 0, NULL, arraySort(arrayMap(t -> t.1, groupUniqArray(tuple(x_3)))))]), 1) AS Variant(Array(Nullable(String)))) AS s
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN arrayConcat(if(isNull('a b a'), NULL, splitByString(' ', ifNull('a b a', '')))) AS x_3)
SELECT
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [C.s]), 1) AS n
FROM
  t_0_C AS C;