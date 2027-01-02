-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Numbers AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      2 AS x
   UNION ALL
  
    SELECT
      3 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_Computed AS (SELECT
  Numbers.x AS x,
  EXP(CAST(Numbers.x AS FLOAT64)) AS e,
  LOG(CAST(Numbers.x AS FLOAT64)) AS l,
  SIN(CAST(Numbers.x AS FLOAT64)) AS s,
  COS(CAST(Numbers.x AS FLOAT64)) AS c,
  POW(CAST(Numbers.x AS FLOAT64), 2) AS p
FROM
  t_1_Numbers AS Numbers)
SELECT
  Computed.x AS x,
  Computed.e AS e,
  Computed.l AS l,
  Computed.s AS s,
  Computed.c AS c,
  Computed.p AS p
FROM
  t_0_Computed AS Computed ORDER BY x NULLS LAST;