-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT
  SUM(1) AS n,
  SUM(JSON_VALUE(x_2.value, '$' RETURNING SIGNED ERROR ON ERROR)) AS t,
  MIN(JSON_VALUE(x_2.value, '$' RETURNING SIGNED ERROR ON ERROR)) AS lo,
  MAX(JSON_VALUE(x_2.value, '$' RETURNING SIGNED ERROR ON ERROR)) AS hi,
  AVG(CAST(JSON_VALUE(x_2.value, '$' RETURNING SIGNED ERROR ON ERROR) AS DOUBLE)) AS a
FROM
  LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(1, 2, 3) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_2;