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

DROP TABLE IF EXISTS synalog_home.R;
CREATE TABLE synalog_home.R ENGINE = Memory AS WITH t_0_I AS (SELECT * FROM (
  
    SELECT
      1 AS "order",
      'ann' AS customer,
      'pen' AS item,
      2.5 AS price,
      3 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      1 AS "order",
      'ann' AS customer,
      'ink' AS item,
      7.0 AS price,
      1 AS qty,
      2 AS pos
   UNION ALL
  
    SELECT
      2 AS "order",
      'ann' AS customer,
      'pad' AS item,
      4.0 AS price,
      2 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      3 AS "order",
      'bob' AS customer,
      'pen' AS item,
      2.5 AS price,
      10 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      3 AS "order",
      'bob' AS customer,
      'cap' AS item,
      1.25 AS price,
      4 AS qty,
      2 AS pos
   UNION ALL
  
    SELECT
      3 AS "order",
      'bob' AS customer,
      'ink' AS item,
      7.0 AS price,
      2 AS qty,
      3 AS pos
   UNION ALL
  
    SELECT
      4 AS "order",
      'cid' AS customer,
      'pad' AS item,
      4.0 AS price,
      1 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      5 AS "order",
      'cid' AS customer,
      'pen' AS item,
      2.5 AS price,
      1 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      5 AS "order",
      'cid' AS customer,
      'pen' AS item,
      2.5 AS price,
      2 AS qty,
      2 AS pos
  
) AS UNUSED_TABLE_NAME  )
SELECT
  I.pos AS pos,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [arrayMap(x -> toInt64(x), range(toUInt64(greatest(I.qty, 0))))]), 1) AS Variant(Array(Nullable(Int64)))) AS r
FROM
  t_0_I AS I
WHERE
  (I."order" = 3);

-- Interacting with table synalog_home.R

WITH t_2_T AS (SELECT
  t_3_R.pos AS pos,
  (((SUM(x_9)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(x_9)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(x_9)) * toInt8(1)) - (SUM(toFloat64(x_9)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  synalog_home.R AS t_3_R
  ARRAY JOIN arrayConcat(t_3_R.r) AS x_9
GROUP BY 1)
SELECT
  t_0_R.pos AS pos,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_R.r]), 1) AS n,
  t_1_T.t AS t
FROM
  synalog_home.R AS t_0_R, t_2_T AS t_1_T
WHERE
  (t_1_T.pos = t_0_R.pos) ORDER BY pos, n, t;