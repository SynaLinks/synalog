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
      'ada' AS name,
      'ada@analytical.org' AS email
   UNION ALL
  
    SELECT
      'ken' AS name,
      'ken@bell-labs.com' AS email
  
) AS UNUSED_TABLE_NAME  )
SELECT
  E.name AS name,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, (CASE WHEN ((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) < 0 OR ((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= length(arrayConcat(synalog_l0)) THEN NULL ELSE arrayElement(arrayConcat(synalog_l0), toInt64(((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) + 1) END)), [if(isNull(E.email), NULL, splitByString('.', ifNull(E.email, '')))]), 1) AS tld
FROM
  t_0_E AS E ORDER BY name;