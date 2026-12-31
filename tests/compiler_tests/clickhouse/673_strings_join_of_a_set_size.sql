-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_0_C AS (SELECT
  arraySort(arrayMap(t -> t.1, groupUniqArray(tuple(x_3)))) AS s
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN if(isNull('a b a'), [], splitByString(' ', ifNull('a b a', ''))) AS x_3)
SELECT
  toInt64(length(C.s)) AS n
FROM
  t_0_C AS C;