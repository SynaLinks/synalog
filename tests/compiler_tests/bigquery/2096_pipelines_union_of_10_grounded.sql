-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.W;
CREATE TABLE synalog_home.W AS WITH t_0_W_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_3 AS x
    FROM
      UNNEST(ARRAY[0, 1]) as x_3
   UNION ALL
  
    SELECT
      x_5 AS x
    FROM
      UNNEST(ARRAY[2, 3]) as x_5
   UNION ALL
  
    SELECT
      x_7 AS x
    FROM
      UNNEST(ARRAY[4, 5]) as x_7
   UNION ALL
  
    SELECT
      x_9 AS x
    FROM
      UNNEST(ARRAY[6, 7]) as x_9
   UNION ALL
  
    SELECT
      x_11 AS x
    FROM
      UNNEST(ARRAY[8, 9]) as x_11
   UNION ALL
  
    SELECT
      x_13 AS x
    FROM
      UNNEST(ARRAY[10, 11]) as x_13
   UNION ALL
  
    SELECT
      x_15 AS x
    FROM
      UNNEST(ARRAY[12, 13]) as x_15
   UNION ALL
  
    SELECT
      x_17 AS x
    FROM
      UNNEST(ARRAY[14, 15]) as x_17
   UNION ALL
  
    SELECT
      x_19 AS x
    FROM
      UNNEST(ARRAY[16, 17]) as x_19
   UNION ALL
  
    SELECT
      x_21 AS x
    FROM
      UNNEST(ARRAY[18, 19]) as x_21
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W_MultBodyAggAux.x AS x
FROM
  t_0_W_MultBodyAggAux AS W_MultBodyAggAux
GROUP BY x;

-- Interacting with table synalog_home.W

SELECT
  SUM(1) AS n
FROM
  synalog_home.W AS W;