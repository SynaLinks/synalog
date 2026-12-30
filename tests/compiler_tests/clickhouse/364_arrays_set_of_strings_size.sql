-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_L AS (SELECT
  arraySort(arrayMap(t -> t.1, groupUniqArray(tuple(x_3)))) AS l
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN ['x', 'y', 'x'] AS x_3)
SELECT
  toInt64(length(t_0_L.l)) AS n
FROM
  t_1_L AS t_0_L;