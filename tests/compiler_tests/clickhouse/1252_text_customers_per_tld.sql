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

WITH t_1_Customer AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'Ada' AS first,
      'Lovelace' AS last,
      'ada@analytical.org' AS email
   UNION ALL
  
    SELECT
      2 AS id,
      'alan' AS first,
      'TURING' AS last,
      'alan@bletchley.uk' AS email
   UNION ALL
  
    SELECT
      3 AS id,
      'Grace' AS first,
      'Hopper' AS last,
      'grace@navy.mil' AS email
   UNION ALL
  
    SELECT
      4 AS id,
      'Edsger' AS first,
      'Dijkstra' AS last,
      'ewd@utexas.edu' AS email
   UNION ALL
  
    SELECT
      5 AS id,
      'Barbara' AS first,
      'Liskov' AS last,
      'liskov@mit.edu' AS email
   UNION ALL
  
    SELECT
      6 AS id,
      'Ken' AS first,
      'Thompson' AS last,
      'ken@bell-labs.com' AS email
  
) AS UNUSED_TABLE_NAME  )
SELECT
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, (CASE WHEN ((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) < 0 OR ((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= length(arrayConcat(synalog_l0)) THEN NULL ELSE arrayElement(arrayConcat(synalog_l0), toInt64(((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) + 1) END)), [if(isNull(Customer.email), NULL, splitByString('.', ifNull(Customer.email, '')))]), 1) AS tld,
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_1_Customer AS Customer
GROUP BY 1 ORDER BY tld, n;