-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.W;
CREATE TABLE synalog_home.W AS WITH t_0_W_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      x_3 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(0, 1)) AS x_3) AS pushkin
   UNION ALL
  
    SELECT
      x_5 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(2, 3)) AS x_5) AS pushkin
   UNION ALL
  
    SELECT
      x_7 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(4, 5)) AS x_7) AS pushkin
   UNION ALL
  
    SELECT
      x_9 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(6, 7)) AS x_9) AS pushkin
   UNION ALL
  
    SELECT
      x_11 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(8, 9)) AS x_11) AS pushkin
   UNION ALL
  
    SELECT
      x_13 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(10, 11)) AS x_13) AS pushkin
   UNION ALL
  
    SELECT
      x_15 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(12, 13)) AS x_15) AS pushkin
   UNION ALL
  
    SELECT
      x_17 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(14, 15)) AS x_17) AS pushkin
   UNION ALL
  
    SELECT
      x_19 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(16, 17)) AS x_19) AS pushkin
   UNION ALL
  
    SELECT
      x_21 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(18, 19)) AS x_21) AS pushkin
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W_MultBodyAggAux.x AS x
FROM
  t_0_W_MultBodyAggAux AS W_MultBodyAggAux
GROUP BY 1;

-- Interacting with table synalog_home.W

SELECT
  SUM(1) AS n
FROM
  synalog_home.W AS W
HAVING COUNT(*) >= 0;