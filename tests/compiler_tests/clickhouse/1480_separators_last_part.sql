-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_0_E AS (SELECT * FROM (
  
    SELECT
      'ada' AS name,
      'ada@analytical.org' AS email
   UNION ALL
  
    SELECT
      'ken' AS name,
      'ken@bell-labs.com' AS email
  
) AS UNUSED_TABLE_NAME  )
SELECT
  E.name AS name,
  (CASE WHEN ((((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) < 0 OR ((((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))) THEN NULL ELSE arrayElement(if(isNull(E.email), [], splitByString('.', ifNull(E.email, ''))), toInt64(((((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, '')))))) - (1)) * toInt8(1)) - ((toFloat64(toInt64(length(if(isNull(E.email), [], splitByString('.', ifNull(E.email, ''))))))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) + 1) END) AS tld
FROM
  t_0_E AS E ORDER BY name;