-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_3_L AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      JSON_ARRAY(3, 1, 2) AS l
   UNION ALL
  
    SELECT
      2 AS id,
      JSON_ARRAY() AS l
   UNION ALL
  
    SELECT
      3 AS id,
      JSON_ARRAY(5) AS l
   UNION ALL
  
    SELECT
      4 AS id,
      JSON_ARRAY(7, 7, 8, 9) AS l
  
) AS UNUSED_TABLE_NAME  ),
t_1_All AS (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_o.v AS CHAR), 'null') ORDER BY synalog_o.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT synalog_e.v, ROW_NUMBER() OVER (ORDER BY synalog_e.v IS NULL, synalog_e.v) AS n FROM (SELECT JSON_ARRAYAGG(JSON_VALUE(x_2.value, '$' RETURNING SIGNED ERROR ON ERROR)) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_z, LATERAL (SELECT IF(synalog_z.v = CAST(0 AS JSON), CAST(0 AS JSON), synalog_z.v) AS v) AS synalog_e GROUP BY synalog_e.v) AS synalog_o) END) AS xs
FROM
  t_3_L AS t_2_L, LATERAL (SELECT synalog_u.value FROM (SELECT t_2_L.l AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_2)
SELECT
  JSON_LENGTH(t_0_All.xs) AS n
FROM
  t_1_All AS t_0_All;