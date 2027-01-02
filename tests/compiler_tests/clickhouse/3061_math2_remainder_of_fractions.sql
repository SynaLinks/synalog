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

SELECT
  (arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a % NULLIF(if(synalog_b = -1, -synalog_b, synalog_b), 0), [(7.5) + ((2) - (2))], [(2) + ((7.5) - (7.5))]), 1)) AS a,
  (((- ((arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a % NULLIF(if(synalog_b = -1, -synalog_b, synalog_b), 0), [(7.5) + ((2) - (2))], [(2) + ((7.5) - (7.5))]), 1)))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- ((arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a % NULLIF(if(synalog_b = -1, -synalog_b, synalog_b), 0), [(7.5) + ((2) - (2))], [(2) + ((7.5) - (7.5))]), 1)))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- ((arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a % NULLIF(if(synalog_b = -1, -synalog_b, synalog_b), 0), [(7.5) + ((2) - (2))], [(2) + ((7.5) - (7.5))]), 1)))) * toInt8(1)) - (- (toFloat64((arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a % NULLIF(if(synalog_b = -1, -synalog_b, synalog_b), 0), [(7.5) + ((2) - (2))], [(2) + ((7.5) - (7.5))]), 1)))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS b,
  (arrayElement(arrayMap((synalog_a, synalog_b) -> synalog_a % NULLIF(if(synalog_b = -1, -synalog_b, synalog_b), 0), [(5.5) + ((2.5) - (2.5))], [(2.5) + ((5.5) - (5.5))]), 1)) AS c;