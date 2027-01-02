-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.W;
CREATE TABLE synalog_home.synalog_home.W AS WITH t_0_W_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_3 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[0, 1], synalog_e -> ROW(synalog_e))) as pushkin(x_3)
   UNION ALL
  
    SELECT
      x_5 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[2, 3], synalog_e -> ROW(synalog_e))) as pushkin(x_5)
   UNION ALL
  
    SELECT
      x_7 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[4, 5], synalog_e -> ROW(synalog_e))) as pushkin(x_7)
   UNION ALL
  
    SELECT
      x_9 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[6, 7], synalog_e -> ROW(synalog_e))) as pushkin(x_9)
   UNION ALL
  
    SELECT
      x_11 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[8, 9], synalog_e -> ROW(synalog_e))) as pushkin(x_11)
   UNION ALL
  
    SELECT
      x_13 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[10, 11], synalog_e -> ROW(synalog_e))) as pushkin(x_13)
   UNION ALL
  
    SELECT
      x_15 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[12, 13], synalog_e -> ROW(synalog_e))) as pushkin(x_15)
   UNION ALL
  
    SELECT
      x_17 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[14, 15], synalog_e -> ROW(synalog_e))) as pushkin(x_17)
   UNION ALL
  
    SELECT
      x_19 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[16, 17], synalog_e -> ROW(synalog_e))) as pushkin(x_19)
   UNION ALL
  
    SELECT
      x_21 AS x
    FROM
      UNNEST(TRANSFORM(ARRAY[18, 19], synalog_e -> ROW(synalog_e))) as pushkin(x_21)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W_MultBodyAggAux.x AS x
FROM
  t_0_W_MultBodyAggAux AS W_MultBodyAggAux
GROUP BY 1;

-- Interacting with table synalog_home.synalog_home.W

SELECT
  SUM(1) AS n
FROM
  synalog_home.synalog_home.W AS W;