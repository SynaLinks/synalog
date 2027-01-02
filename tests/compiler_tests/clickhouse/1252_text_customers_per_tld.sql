-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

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
  (CASE WHEN ((((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) < 0 OR ((((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))) THEN NULL ELSE arrayElement(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, ''))), toInt64(((((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull(Customer.email), [], splitByString('.', ifNull(Customer.email, ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) + 1) END) AS tld,
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_1_Customer AS Customer
GROUP BY 1 ORDER BY tld, n;