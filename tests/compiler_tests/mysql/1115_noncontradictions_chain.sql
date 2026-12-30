-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT
  JSON_VALUE(x_7.value, '$' RETURNING SIGNED ERROR ON ERROR) AS a,
  JSON_VALUE(x_9.value, '$' RETURNING SIGNED ERROR ON ERROR) AS b,
  JSON_VALUE(x_11.value, '$' RETURNING SIGNED ERROR ON ERROR) AS c
FROM
  LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(1, 2, 3) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_11, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(1, 2, 3) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_7, LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(1, 2, 3) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_9
WHERE
  (JSON_VALUE(x_7.value, '$' RETURNING SIGNED ERROR ON ERROR) < JSON_VALUE(x_9.value, '$' RETURNING SIGNED ERROR ON ERROR)) AND
  (JSON_VALUE(x_9.value, '$' RETURNING SIGNED ERROR ON ERROR) < JSON_VALUE(x_11.value, '$' RETURNING SIGNED ERROR ON ERROR));