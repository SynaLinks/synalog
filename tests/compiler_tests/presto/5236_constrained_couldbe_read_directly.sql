-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.Paint;
CREATE TABLE synalog_home.synalog_home.Paint AS WITH t_0_Region AS (SELECT * FROM (
  
    SELECT
      'north' AS name
   UNION ALL
  
    SELECT
      'center' AS name
   UNION ALL
  
    SELECT
      'south' AS name
  
) AS UNUSED_TABLE_NAME  ),
t_1_Color AS (SELECT * FROM (
  
    SELECT
      'red' AS name
   UNION ALL
  
    SELECT
      'green' AS name
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Region.name AS region,
  Color.name AS color
FROM
  t_0_Region AS Region, t_1_Color AS Color;

-- Interacting with table synalog_home.synalog_home.Paint

SELECT
  Paint.region AS region,
  Paint.color AS color
FROM
  synalog_home.synalog_home.Paint AS Paint ORDER BY region, color;