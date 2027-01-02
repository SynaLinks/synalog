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

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'Ann' AS name,
      'red' AS team,
      34 AS age,
      true AS active
   UNION ALL
  
    SELECT
      2 AS id,
      'Bob' AS name,
      'red' AS team,
      null AS age,
      false AS active
   UNION ALL
  
    SELECT
      3 AS id,
      'Cid' AS name,
      'blue' AS team,
      52 AS age,
      true AS active
   UNION ALL
  
    SELECT
      4 AS id,
      'Dee' AS name,
      'blue' AS team,
      23 AS age,
      false AS active
   UNION ALL
  
    SELECT
      5 AS id,
      'Eve' AS name,
      'green' AS team,
      41 AS age,
      null AS active
   UNION ALL
  
    SELECT
      6 AS id,
      'Fay' AS name,
      'red' AS team,
      19 AS age,
      true AS active
   UNION ALL
  
    SELECT
      7 AS id,
      'Gus' AS name,
      'gold' AS team,
      60 AS age,
      false AS active
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM(CASE WHEN Person.active THEN 1 ELSE 0 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN Person.active THEN 1 ELSE 0 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN Person.active THEN 1 ELSE 0 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN Person.active THEN 1 ELSE 0 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS yes,
  (((SUM(CASE WHEN NOT Person.active THEN 1 ELSE 0 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN NOT Person.active THEN 1 ELSE 0 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN NOT Person.active THEN 1 ELSE 0 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN NOT Person.active THEN 1 ELSE 0 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS no,
  (((SUM(CASE WHEN (Person.active IS null) THEN 1 ELSE 0 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN (Person.active IS null) THEN 1 ELSE 0 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN (Person.active IS null) THEN 1 ELSE 0 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN (Person.active IS null) THEN 1 ELSE 0 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS unknown
FROM
  t_0_Person AS Person;