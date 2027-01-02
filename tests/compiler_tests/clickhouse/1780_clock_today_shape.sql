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
  toInt64(lengthUTF8(Today.date)) AS n,
  substringUTF8(Today.date, 5, 1) AS a,
  substringUTF8(Today.date, 8, 1) AS b
FROM
  (SELECT toString(toDate(now('UTC'))) AS date) AS Today;