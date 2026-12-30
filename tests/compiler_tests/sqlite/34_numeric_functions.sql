-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Numbers AS (SELECT * FROM (
  
    SELECT
      4 AS x
   UNION ALL
  
    SELECT
      9 AS x
   UNION ALL
  
    SELECT
      16 AS x
   UNION ALL
  
    SELECT
      25 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_Computed AS (SELECT
  Numbers.x AS x,
  SQRT(Numbers.x) AS sqrt_x,
  ABS((CASE WHEN TYPEOF(- ((1) * (Numbers.x))) = 'real' AND TYPEOF(Numbers.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - ((1) * (Numbers.x)) END)) AS abs_neg,
  (CASE WHEN TYPEOF((Numbers.x) * (2)) = 'real' AND TYPEOF(Numbers.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Numbers.x) * (2) END) AS doubled
FROM
  t_1_Numbers AS Numbers)
SELECT
  Computed.x AS x,
  Computed.sqrt_x AS sqrt_x,
  Computed.abs_neg AS abs_neg,
  Computed.doubled AS doubled
FROM
  t_0_Computed AS Computed ORDER BY x NULLS LAST;