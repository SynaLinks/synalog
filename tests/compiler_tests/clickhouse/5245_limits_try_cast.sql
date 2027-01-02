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

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      '12' AS s
   UNION ALL
  
    SELECT
      2 AS i,
      '1.255' AS s
   UNION ALL
  
    SELECT
      3 AS i,
      'abc' AS s
   UNION ALL
  
    SELECT
      4 AS i,
      null AS s
   UNION ALL
  
    SELECT
      5 AS i,
      '12345' AS s
   UNION ALL
  
    SELECT
      6 AS i,
      '9223372036854775807' AS s
   UNION ALL
  
    SELECT
      7 AS i,
      '9223372036854775808' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.i AS i,
  arrayElement(arrayMap(synalog_n -> accurateCastOrNull(toInt256(sign(synalog_n) * floor(abs(synalog_n) + toDecimal256('0.5', 18))), 'BIGINT'), [toDecimal256OrNull(trim(toString(F.s)), 18)]), 1) AS n,
  arrayElement(arrayMap(synalog_n -> if(abs(round(synalog_n, 2)) < toInt256('1000'), accurateCastOrNull(round(synalog_n, 2), 'DECIMAL(5,2)'), NULL), [toDecimal256OrNull(trim(toString(F.s)), 18)]), 1) AS x
FROM
  t_0_F AS F ORDER BY i;