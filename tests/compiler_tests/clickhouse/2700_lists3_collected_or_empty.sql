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
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.C;
CREATE TABLE synalog_home.C ENGINE = Memory AS WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      2 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [if(count() = 0, NULL, arrayMap(t -> t.1, groupArray(tuple(V.x))))]), 1) AS Variant(Array(Nullable(Int64)))) AS l
FROM
  t_0_V AS V
GROUP BY 1;

-- Interacting with table synalog_home.C

WITH t_3_G AS (SELECT * FROM (
  
    SELECT
      'a' AS g
   UNION ALL
  
    SELECT
      'b' AS g
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT * FROM (
  
    SELECT
      C.g AS g,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [C.l]), 1) AS Variant(Array(Nullable(Int64)))) AS l
    FROM
      synalog_home.C AS C
   UNION ALL
  
    SELECT
      t_2_G.g AS g,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST([] AS Array(Nullable(Float64)))]), 1) AS Variant(Array(Nullable(Int64)))) AS l
    FROM
      t_3_G AS t_2_G
    WHERE
      NOT (t_2_G.g IS NOT NULL AND if(toTypeName(t_2_G.g) LIKE '%Float%' AND CAST(t_2_G.g AS Nullable(String)) = '-0', '0', CAST(t_2_G.g AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
        t_4_C.g AS synalog_k0
      FROM
        synalog_home.C AS t_4_C
      GROUP BY 1) AS synalog_m))
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.g AS g,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1) AS n
FROM
  t_1_L AS t_0_L ORDER BY g;