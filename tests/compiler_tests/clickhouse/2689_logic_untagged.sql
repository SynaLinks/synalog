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
  
) AS UNUSED_TABLE_NAME  ),
t_7_A AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      10 AS pid,
      8 AS hours
   UNION ALL
  
    SELECT
      1 AS id,
      11 AS pid,
      4 AS hours
   UNION ALL
  
    SELECT
      2 AS id,
      10 AS pid,
      12 AS hours
   UNION ALL
  
    SELECT
      3 AS id,
      12 AS pid,
      20 AS hours
   UNION ALL
  
    SELECT
      3 AS id,
      14 AS pid,
      2 AS hours
   UNION ALL
  
    SELECT
      4 AS id,
      12 AS pid,
      6 AS hours
   UNION ALL
  
    SELECT
      6 AS id,
      11 AS pid,
      15 AS hours
   UNION ALL
  
    SELECT
      5 AS id,
      13 AS pid,
      1 AS hours
  
) AS UNUSED_TABLE_NAME  ),
t_6_Hours AS (SELECT
  A.id AS id,
  (((SUM(A.hours)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(A.hours)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(A.hours)) * toInt8(1)) - (SUM(toFloat64(A.hours)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS h
FROM
  t_7_A AS A
GROUP BY 1),
t_2_Tag AS (SELECT * FROM (
  
    SELECT
      t_3_Person.id AS id,
      'young' AS tag
    FROM
      t_0_Person AS t_3_Person
    WHERE
      (t_3_Person.age < 30)
   UNION ALL
  
    SELECT
      t_4_Person.id AS id,
      'active' AS tag
    FROM
      t_0_Person AS t_4_Person
    WHERE
      t_4_Person.active
   UNION ALL
  
    SELECT
      t_5_Hours.id AS id,
      'busy' AS tag
    FROM
      t_6_Hours AS t_5_Hours
    WHERE
      (t_5_Hours.h > 10)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.id AS id
FROM
  t_0_Person AS Person
WHERE
  NOT (Person.id IS NOT NULL AND if(toTypeName(Person.id) LIKE '%Float%' AND CAST(Person.id AS Nullable(String)) = '-0', '0', CAST(Person.id AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    t_1_Tag.id AS synalog_k0
  FROM
    t_2_Tag AS t_1_Tag
  GROUP BY 1) AS synalog_m)) ORDER BY id;