-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

SELECT
  toInt64(length([2, 3])) AS n,
  (CASE WHEN 0 < 0 OR 0 >= length([2, 3]) THEN NULL ELSE arrayElement([2, 3], toInt64(0) + 1) END) AS first;