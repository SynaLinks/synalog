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

WITH t_0_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS name,
      10 AS dept,
      null AS boss
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS name,
      10 AS dept,
      1 AS boss
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS name,
      20 AS dept,
      1 AS boss
   UNION ALL
  
    SELECT
      4 AS id,
      'dee' AS name,
      null AS dept,
      2 AS boss
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS name,
      30 AS dept,
      3 AS boss
   UNION ALL
  
    SELECT
      6 AS id,
      'fay' AS name,
      20 AS dept,
      null AS boss
  
) AS UNUSED_TABLE_NAME  ),
t_1_D AS (SELECT * FROM (
  
    SELECT
      10 AS dept,
      'eng' AS dname,
      'paris' AS city
   UNION ALL
  
    SELECT
      20 AS dept,
      'ops' AS dname,
      'lyon' AS city
   UNION ALL
  
    SELECT
      40 AS dept,
      'hr' AS dname,
      'nice' AS city
   UNION ALL
  
    SELECT
      null AS dept,
      'temp' AS dname,
      'lyon' AS city
  
) AS UNUSED_TABLE_NAME  )
SELECT
  E.name AS name,
  D.dname AS dname
FROM
  t_0_E AS E, t_1_D AS D
WHERE
  (((((E.dept) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((E.dept) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((E.dept) * (2)) * toInt8(1)) - ((toFloat64(E.dept)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) = ((((D.dept) + (0)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((D.dept) + (0)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((D.dept) + (0)) * toInt8(1)) - ((toFloat64(D.dept)) + (toFloat64(0)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) ORDER BY name, dname;