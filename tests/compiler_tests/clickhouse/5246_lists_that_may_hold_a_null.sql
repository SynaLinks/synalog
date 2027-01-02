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

DROP TABLE IF EXISTS synalog_home.P;
CREATE TABLE synalog_home.P ENGINE = MergeTree ORDER BY tuple() AS WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      5 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [if(count() = 0, NULL, arrayMap(t -> t.1, groupArray(tuple(T.x))))]), 1) AS Variant(Array(Nullable(Int64)))) AS "some",
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [if(count() = 0, NULL, arrayMap(t -> t.1, groupArray(tuple(T.i))))]), 1) AS Variant(Array(Nullable(Int64)))) AS "all"
FROM
  t_0_T AS T;

-- Interacting with table synalog_home.P

SELECT * FROM (
SELECT
  CAST(tuple(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [P."all"]), 1), arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [P."some"]), 1)) AS Tuple("all" Variant(Array(Nullable(Int64))), "some" Variant(Array(Nullable(Int64))))) AS r,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[1, 2]]), 1) AS Variant(Array(Nullable(Int64)))) AS known
FROM
  synalog_home.P AS P
) AS UNUSED_TABLE_NAME ORDER BY r IS NULL ASC, tuple(r IS NULL, tuple(isNull(tupleElement(r, 'all')), arrayMap(synalog_l0 -> tuple(synalog_l0 IS NULL, ifNull(synalog_l0 <> synalog_l0, 0), ifNull(if(synalog_l0 <> synalog_l0, NULL, synalog_l0), 0)), arrayConcat(tupleElement(r, 'all')))), tuple(isNull(tupleElement(r, 'some')), arrayMap(synalog_l0 -> tuple(synalog_l0 IS NULL, ifNull(synalog_l0 <> synalog_l0, 0), ifNull(if(synalog_l0 <> synalog_l0, NULL, synalog_l0), 0)), arrayConcat(tupleElement(r, 'some'))))) ASC;