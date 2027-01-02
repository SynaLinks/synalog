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

WITH t_0_O AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS c,
      30 AS amt
   UNION ALL
  
    SELECT
      2 AS id,
      'ann' AS c,
      12 AS amt
   UNION ALL
  
    SELECT
      3 AS id,
      'bob' AS c,
      50 AS amt
   UNION ALL
  
    SELECT
      4 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      5 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      6 AS id,
      'cid' AS c,
      40 AS amt
   UNION ALL
  
    SELECT
      7 AS id,
      'bob' AS c,
      5 AS amt
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_computed.synalog_v0 AS id,
  ((((1) + (COALESCE(synalog_computed.synalog_c0, 0))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((1) + (COALESCE(synalog_computed.synalog_c0, 0))) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((1) + (COALESCE(synalog_computed.synalog_c0, 0))) * toInt8(1)) - ((toFloat64(1)) + (toFloat64(COALESCE(synalog_computed.synalog_c0, 0))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS r
FROM
  (WITH synalog_read0 AS (
    SELECT
      O.id AS synalog_v0,
      O.c AS synalog_v1,
      O.amt AS synalog_v2
    FROM
      t_0_O AS O
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS synalog_value,
      synalog_outer.synalog_k1 AS synalog_k1,
      synalog_outer.synalog_k2 AS synalog_k2
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1, synalog_v2 AS synalog_k2 FROM synalog_read0) AS synalog_outer, t_0_O AS t_1_O
    WHERE
      (t_1_O.amt > synalog_outer.synalog_k2) AND
      (t_1_O.c = synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k1, synalog_outer.synalog_k2
  ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1 AND synalog_s0.synalog_k2 IS NOT DISTINCT FROM synalog_read0.synalog_v2) AS synalog_computed ORDER BY id;