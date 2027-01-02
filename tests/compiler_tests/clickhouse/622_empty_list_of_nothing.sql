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
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [if(count() = 0, NULL, arrayMap(t -> t.1, groupArray(tuple(x_3))))]), 1) AS Variant(Array(Nullable(Int64)))) AS l
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [1] AS x_3
WHERE
  (x_3 > 5))
SELECT
  COALESCE(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [C.l]), 1), 0) AS n
FROM
  t_0_C AS C;