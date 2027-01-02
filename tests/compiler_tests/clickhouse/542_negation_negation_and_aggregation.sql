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
  (((SUM(x_2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(x_2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(x_2)) * toInt8(1)) - (SUM(toFloat64(x_2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [1, 2, 3] AS x_2
WHERE
  NOT (x_2 IS NOT NULL AND if(toTypeName(x_2) LIKE '%Float%' AND CAST(x_2 AS Nullable(String)) = '-0', '0', CAST(x_2 AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    2 AS synalog_k0
  FROM
    (SELECT 'singleton' as s) as unused_singleton
  GROUP BY 1) AS synalog_m));