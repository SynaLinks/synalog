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

WITH t_0_Emp AS (SELECT * FROM (
  
    SELECT
      'ann' AS name,
      'eng' AS dept,
      7000 AS salary,
      'paris' AS city
   UNION ALL
  
    SELECT
      'bob' AS name,
      'eng' AS dept,
      5200 AS salary,
      'lyon' AS city
   UNION ALL
  
    SELECT
      'cid' AS name,
      'ops' AS dept,
      4100 AS salary,
      'paris' AS city
   UNION ALL
  
    SELECT
      'dan' AS name,
      'ops' AS dept,
      3900 AS salary,
      'nice' AS city
   UNION ALL
  
    SELECT
      'eve' AS name,
      'sales' AS dept,
      6100 AS salary,
      'lyon' AS city
   UNION ALL
  
    SELECT
      'fay' AS name,
      'sales' AS dept,
      2800 AS salary,
      'paris' AS city
   UNION ALL
  
    SELECT
      'gus' AS name,
      'hr' AS dept,
      4500 AS salary,
      'nice' AS city
   UNION ALL
  
    SELECT
      'hal' AS name,
      'eng' AS dept,
      9100 AS salary,
      'nice' AS city
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Emp.name AS name,
  arrayElement(arrayMap((synalog_o0, synalog_o1) -> ((((synalog_o0) + (synalog_o1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((synalog_o0) + (synalog_o1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((synalog_o0) + (synalog_o1)) * toInt8(1)) - ((toFloat64(synalog_o0)) + (toFloat64(synalog_o1)))) > 4.6e18, 0), 'integer overflow') /* overflow */), [tupleElement(CAST(tuple(Emp.salary, ((((Emp.salary) - (1000)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Emp.salary) - (1000)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Emp.salary) - (1000)) * toInt8(1)) - ((toFloat64(Emp.salary)) - (toFloat64(1000)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) AS Tuple(base Nullable(Int64), bonus Nullable(Int64))), 'base')], [tupleElement(CAST(tuple(Emp.salary, ((((Emp.salary) - (1000)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Emp.salary) - (1000)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Emp.salary) - (1000)) * toInt8(1)) - ((toFloat64(Emp.salary)) - (toFloat64(1000)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) AS Tuple(base Nullable(Int64), bonus Nullable(Int64))), 'bonus')]), 1) AS total
FROM
  t_0_Emp AS Emp ORDER BY name, total;