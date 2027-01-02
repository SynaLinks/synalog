-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

SELECT
  (CASE WHEN 1 < 0 OR 1 >= length(if(isNull('a,b,c'), [], splitByString(',', ifNull('a,b,c', '')))) THEN NULL ELSE arrayElement(if(isNull('a,b,c'), [], splitByString(',', ifNull('a,b,c', ''))), toInt64(1) + 1) END) AS e;