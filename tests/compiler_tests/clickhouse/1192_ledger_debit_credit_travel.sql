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

WITH t_0_Entry AS (SELECT * FROM (
  
    SELECT
      1 AS txn,
      'cash' AS account,
      -500 AS amount
   UNION ALL
  
    SELECT
      1 AS txn,
      'rent' AS account,
      500 AS amount
   UNION ALL
  
    SELECT
      2 AS txn,
      'cash' AS account,
      1200 AS amount
   UNION ALL
  
    SELECT
      2 AS txn,
      'sales' AS account,
      -1200 AS amount
   UNION ALL
  
    SELECT
      3 AS txn,
      'cash' AS account,
      -80 AS amount
   UNION ALL
  
    SELECT
      3 AS txn,
      'food' AS account,
      50 AS amount
   UNION ALL
  
    SELECT
      3 AS txn,
      'travel' AS account,
      30 AS amount
   UNION ALL
  
    SELECT
      4 AS txn,
      'bank' AS account,
      1000 AS amount
   UNION ALL
  
    SELECT
      4 AS txn,
      'cash' AS account,
      -1000 AS amount
   UNION ALL
  
    SELECT
      5 AS txn,
      'food' AS account,
      20 AS amount
   UNION ALL
  
    SELECT
      5 AS txn,
      'cash' AS account,
      -15 AS amount
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM(CASE WHEN (Entry.amount > 0) THEN Entry.amount ELSE 0 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN (Entry.amount > 0) THEN Entry.amount ELSE 0 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN (Entry.amount > 0) THEN Entry.amount ELSE 0 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN (Entry.amount > 0) THEN Entry.amount ELSE 0 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS debit,
  (((SUM(CASE WHEN (Entry.amount < 0) THEN (((- (Entry.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (Entry.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (Entry.amount)) * toInt8(1)) - (- (toFloat64(Entry.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE 0 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN (Entry.amount < 0) THEN (((- (Entry.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (Entry.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (Entry.amount)) * toInt8(1)) - (- (toFloat64(Entry.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE 0 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN (Entry.amount < 0) THEN (((- (Entry.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (Entry.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (Entry.amount)) * toInt8(1)) - (- (toFloat64(Entry.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE 0 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN (Entry.amount < 0) THEN (((- (Entry.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((- (Entry.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((- (Entry.amount)) * toInt8(1)) - (- (toFloat64(Entry.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE 0 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS credit
FROM
  t_0_Entry AS Entry
WHERE
  (Entry.account = 'travel');