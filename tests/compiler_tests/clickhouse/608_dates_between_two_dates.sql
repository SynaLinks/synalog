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
  x_3 AS d
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN ['2024-01-31', '2024-02-15', '2024-03-01'] AS x_3
WHERE
  (x_3 >= '2024-02-01') AND
  (x_3 < '2024-03-01');