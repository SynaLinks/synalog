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

WITH t_2_Rows AS (SELECT * FROM (
  
    SELECT
      'a,b,c' AS line
   UNION ALL
  
    SELECT
      'x,y' AS line
  
) AS UNUSED_TABLE_NAME  ),
t_0_Parsed AS (SELECT
  t_1_Rows.line AS line,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(t_1_Rows.line), NULL, splitByString(',', ifNull(t_1_Rows.line, '')))]), 1) AS n,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, (CASE WHEN 0 < 0 OR 0 >= length(arrayConcat(synalog_l0)) THEN NULL ELSE arrayElement(arrayConcat(synalog_l0), toInt64(0) + 1) END)), [if(isNull(t_1_Rows.line), NULL, splitByString(',', ifNull(t_1_Rows.line, '')))]), 1) AS first
FROM
  t_2_Rows AS t_1_Rows)
SELECT
  Parsed.line AS line,
  Parsed.n AS n,
  Parsed.first AS first
FROM
  t_0_Parsed AS Parsed ORDER BY line;