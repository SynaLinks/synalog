-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

SELECT
  CASE WHEN (180 >= 100) THEN (((((6) * (30)) * (0.9)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((6) * (30)) * (0.9)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((6) * (30)) * (0.9)) * toInt8(1)) - (((toFloat64(6)) * (toFloat64(30))) * (toFloat64(0.9)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE toFloat64(180) END AS t;