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

WITH t_1_Numbers AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      2 AS x
   UNION ALL
  
    SELECT
      3 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_Computed AS (SELECT
  Numbers.x AS x,
  if(CAST(Numbers.x AS Nullable(Float64)) >= 0, sinh(CAST(Numbers.x AS Nullable(Float64))) + cosh(CAST(Numbers.x AS Nullable(Float64))), 1 / (sinh(-CAST(Numbers.x AS Nullable(Float64))) + cosh(-CAST(Numbers.x AS Nullable(Float64))))) AS e,
  (log2(CAST(Numbers.x AS Nullable(Float64))) * 0.6931471805599453) AS l,
  SIN(CAST(Numbers.x AS Nullable(Float64))) AS s,
  COS(CAST(Numbers.x AS Nullable(Float64))) AS c,
  POW(Numbers.x, 2) AS p
FROM
  t_1_Numbers AS Numbers)
SELECT
  Computed.x AS x,
  Computed.e AS e,
  Computed.l AS l,
  Computed.s AS s,
  Computed.c AS c,
  Computed.p AS p
FROM
  t_0_Computed AS Computed ORDER BY x;