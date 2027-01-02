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
  x_3 AS x
FROM
  (SELECT 'singleton' as s) as unused_singleton
  ARRAY JOIN [1, 2] AS x_3
WHERE
  NOT (x_3 IS NOT NULL AND if(toTypeName(x_3) LIKE '%Float%' AND CAST(x_3 AS Nullable(String)) = '-0', '0', CAST(x_3 AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    x_9 AS synalog_k0
  FROM
    (SELECT 'singleton' as s) as unused_singleton
    ARRAY JOIN [1, 2] AS x_9
  WHERE
    NOT (x_9 IS NOT NULL AND if(toTypeName(x_9) LIKE '%Float%' AND CAST(x_9 AS Nullable(String)) = '-0', '0', CAST(x_9 AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
      x_15 AS synalog_k0
    FROM
      (SELECT 'singleton' as s) as unused_singleton
      ARRAY JOIN [1, 2] AS x_15
    WHERE
      NOT (x_15 IS NOT NULL AND if(toTypeName(x_15) LIKE '%Float%' AND CAST(x_15 AS Nullable(String)) = '-0', '0', CAST(x_15 AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
        1 AS synalog_k0
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      GROUP BY 1) AS synalog_m))
    GROUP BY 1) AS synalog_m))
  GROUP BY 1) AS synalog_m));