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

WITH t_3_B AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'Dune' AS title,
      'herbert' AS author,
      1965 AS year,
      412 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      2 AS id,
      'Emma' AS title,
      'austen' AS author,
      1815 AS year,
      474 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      3 AS id,
      'Ubik' AS title,
      'dick' AS author,
      1969 AS year,
      202 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      4 AS id,
      'Kim' AS title,
      'kipling' AS author,
      1901 AS year,
      368 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      5 AS id,
      'Solaris' AS title,
      'lem' AS author,
      1961 AS year,
      204 AS pages,
      true AS sf
   UNION ALL
  
    SELECT
      6 AS id,
      'Persuasion' AS title,
      'austen' AS author,
      1817 AS year,
      249 AS pages,
      false AS sf
   UNION ALL
  
    SELECT
      7 AS id,
      'Valis' AS title,
      'dick' AS author,
      1981 AS year,
      271 AS pages,
      true AS sf
  
) AS UNUSED_TABLE_NAME  ),
t_1_M AS (SELECT
  B.author AS author,
  tupleElement(argMin(tuple(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64)))), (isNull(B.pages), ifNull(B.pages <> B.pages, 0), if(ifNull(B.pages <> B.pages, 0), NULL, B.pages), isNull(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64)))), tuple(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))) IS NULL, tuple(tupleElement(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))), 'title') IS NULL, COALESCE(tupleElement(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))), 'title'), '')), tuple(tupleElement(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))), 'v') IS NULL, ifNull(tupleElement(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))), 'v') <> tupleElement(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))), 'v'), 0), ifNull(if(tupleElement(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))), 'v') <> tupleElement(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))), 'v'), NULL, tupleElement(CAST(tuple(B.title, B.pages) AS Tuple(title Nullable(String), v Nullable(Int64))), 'v')), 0))))), 1) AS m
FROM
  t_3_B AS B
GROUP BY 1)
SELECT
  t_0_M.author AS author,
  tupleElement(t_0_M.m, 'title') AS title,
  tupleElement(t_0_M.m, 'v') AS v
FROM
  t_1_M AS t_0_M ORDER BY author, title, v;