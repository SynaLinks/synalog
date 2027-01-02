-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT
  JSON_LENGTH(CAST(CONCAT('[', REPLACE(JSON_QUOTE('a,b,c'), SUBSTR(JSON_QUOTE(','), 2, CHAR_LENGTH(JSON_QUOTE(',')) - 2), '","'), ']') AS JSON)) AS n,
  (CASE WHEN CAST(CONCAT('[', REPLACE(JSON_QUOTE('a,b,c'), SUBSTR(JSON_QUOTE(','), 2, CHAR_LENGTH(JSON_QUOTE(',')) - 2), '","'), ']') AS JSON) IS NULL OR ',' IS NULL THEN NULL ELSE COALESCE((SELECT SUBSTRING(GROUP_CONCAT(CONCAT(',', synalog_j.v) ORDER BY synalog_j.i SEPARATOR ''), CHAR_LENGTH(',') + 1) FROM (SELECT CAST(CONCAT('[', REPLACE(JSON_QUOTE('a,b,c'), SUBSTR(JSON_QUOTE(','), 2, CHAR_LENGTH(JSON_QUOTE(',')) - 2), '","'), ']') AS JSON) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (i FOR ORDINALITY, v TEXT COLLATE utf8mb4_0900_bin PATH '$')) AS synalog_j), '') END) AS s;