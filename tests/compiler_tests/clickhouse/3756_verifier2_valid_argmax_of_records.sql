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

WITH t_4_N AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      'x' AS s
   UNION ALL
  
    SELECT
      2 AS n,
      'y' AS s
   UNION ALL
  
    SELECT
      3 AS n,
      'z' AS s
  
) AS UNUSED_TABLE_NAME  ),
t_1_A AS (SELECT
  tupleElement(argMax(tuple(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String)))), (isNotNull(t_2_N.n), ifNull(t_2_N.n <> t_2_N.n, 0), if(ifNull(t_2_N.n <> t_2_N.n, 0), NULL, t_2_N.n), isNotNull(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String)))), tuple(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))) IS NULL, tuple(tupleElement(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))), 'n') IS NULL, ifNull(tupleElement(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))), 'n') <> tupleElement(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))), 'n'), 0), ifNull(if(tupleElement(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))), 'n') <> tupleElement(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))), 'n'), NULL, tupleElement(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))), 'n')), 0)), tuple(tupleElement(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))), 's') IS NULL, COALESCE(tupleElement(CAST(tuple(t_2_N.n, t_2_N.s) AS Tuple(n Nullable(Int64), s Nullable(String))), 's'), ''))))), 1) AS best
FROM
  t_4_N AS t_2_N)
SELECT
  tupleElement(t_0_A.best, 's') AS s
FROM
  t_1_A AS t_0_A;