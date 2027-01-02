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
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [(SELECT
  if(count() = 0, NULL, arrayMap(t -> t.1, groupArray(tuple(1)))) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5))]), 1) AS Variant(Array(Nullable(Int64)))) AS l,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [(SELECT
  if(count() = 0, NULL, arraySort(arrayMap(t -> t.1, groupUniqArray(tuple(1))))) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5))]), 1) AS Variant(Array(Nullable(Int64)))) AS s,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [(SELECT
  if(count() = 0, NULL, arrayMap(t -> t.2, arraySort(t -> t.1, groupArray(tuple(1, 1))))) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5))]), 1) AS Variant(Array(Nullable(Int64)))) AS a;