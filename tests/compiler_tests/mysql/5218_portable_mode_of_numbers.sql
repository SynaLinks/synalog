-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      3 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      2 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      null AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2.5e0 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      4 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      2.5e0 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      7 AS x
   UNION ALL
  
    SELECT
      'd' AS g,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  JSON_VALUE((SELECT synalog_m.v FROM (SELECT JSON_ARRAYAGG(if(V.x = 0, abs(V.x), V.x)) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_m WHERE synalog_m.v <> CAST('null' AS JSON) GROUP BY synalog_m.v ORDER BY COUNT(*) DESC, synalog_m.v LIMIT 1), '$' RETURNING DOUBLE) AS m
FROM
  t_0_V AS V
GROUP BY 1;