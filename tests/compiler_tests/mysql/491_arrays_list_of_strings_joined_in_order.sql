-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_5_V AS (SELECT * FROM (
  
    SELECT
      3 AS k,
      'c' AS v
   UNION ALL
  
    SELECT
      1 AS k,
      'a' AS v
   UNION ALL
  
    SELECT
      2 AS k,
      'b' AS v
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY(t_2_V.v), '$[0]') ORDER BY COALESCE(t_2_V.k) IS NULL ASC, COALESCE(t_2_V.k) ASC SEPARATOR ','), ']') AS JSON) AS l
FROM
  t_5_V AS t_2_V)
SELECT
  (CASE WHEN t_0_L.l IS NULL OR '-' IS NULL THEN NULL ELSE COALESCE((SELECT SUBSTRING(GROUP_CONCAT(CONCAT('-', synalog_j.v) ORDER BY synalog_j.i SEPARATOR ''), CHAR_LENGTH('-') + 1) FROM (SELECT t_0_L.l AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (i FOR ORDINALITY, v TEXT COLLATE utf8mb4_0900_bin PATH '$')) AS synalog_j), '') END) AS s
FROM
  t_1_L AS t_0_L;