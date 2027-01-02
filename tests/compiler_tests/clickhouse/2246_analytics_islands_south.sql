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
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.D;
CREATE TABLE synalog_home.D ENGINE = Memory AS WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      'north' AS r,
      1 AS d,
      5 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      2 AS d,
      8 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      3 AS d,
      3 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      5 AS d,
      9 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      6 AS d,
      1 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      1 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      2 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      4 AS d,
      2 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      5 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      2 AS d,
      4 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      3 AS d,
      11 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      4 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      5 AS d,
      10 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      7 AS d,
      3 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S.d AS d
FROM
  t_0_S AS S
WHERE
  (S.r = 'south')
GROUP BY 1;

-- Interacting with table synalog_home.D

SELECT
  t_1_D.d AS first,
  MIN(t_2_D.d) AS last
FROM
  synalog_home.D AS t_1_D, synalog_home.D AS t_2_D
WHERE
  (t_2_D.d >= t_1_D.d) AND
  NOT (((((t_1_D.d) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_1_D.d) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_1_D.d) - (1)) * toInt8(1)) - ((toFloat64(t_1_D.d)) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) IS NOT NULL AND if(toTypeName(((((t_1_D.d) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_1_D.d) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_1_D.d) - (1)) * toInt8(1)) - ((toFloat64(t_1_D.d)) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) LIKE '%Float%' AND CAST(((((t_1_D.d) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_1_D.d) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_1_D.d) - (1)) * toInt8(1)) - ((toFloat64(t_1_D.d)) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS Nullable(String)) = '-0', '0', CAST(((((t_1_D.d) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_1_D.d) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_1_D.d) - (1)) * toInt8(1)) - ((toFloat64(t_1_D.d)) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    t_3_D.d AS synalog_k0
  FROM
    synalog_home.D AS t_3_D
  GROUP BY 1) AS synalog_m)) AND
  NOT (((((t_2_D.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_2_D.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_2_D.d) + (1)) * toInt8(1)) - ((toFloat64(t_2_D.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) IS NOT NULL AND if(toTypeName(((((t_2_D.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_2_D.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_2_D.d) + (1)) * toInt8(1)) - ((toFloat64(t_2_D.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) LIKE '%Float%' AND CAST(((((t_2_D.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_2_D.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_2_D.d) + (1)) * toInt8(1)) - ((toFloat64(t_2_D.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS Nullable(String)) = '-0', '0', CAST(((((t_2_D.d) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_2_D.d) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_2_D.d) + (1)) * toInt8(1)) - ((toFloat64(t_2_D.d)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    t_4_D.d AS synalog_k0
  FROM
    synalog_home.D AS t_4_D
  GROUP BY 1) AS synalog_m))
GROUP BY 1 ORDER BY first, last;