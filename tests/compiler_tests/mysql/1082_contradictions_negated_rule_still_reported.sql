-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT * FROM (
SELECT
  JSON_VALUE(x_3.value, '$' RETURNING SIGNED ERROR ON ERROR) AS x
FROM
  LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(1, 2) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_3
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    LATERAL (SELECT synalog_u.value FROM (SELECT JSON_ARRAY(1, 2) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_8
  WHERE
    (JSON_VALUE(x_3.value, '$' RETURNING SIGNED ERROR ON ERROR) > 5) AND
    (JSON_VALUE(x_3.value, '$' RETURNING SIGNED ERROR ON ERROR) < 3) AND
    (JSON_VALUE(x_3.value, '$' RETURNING SIGNED ERROR ON ERROR) = JSON_VALUE(x_8.value, '$' RETURNING SIGNED ERROR ON ERROR))) IS NULL)
) AS UNUSED_TABLE_NAME ORDER BY x IS NULL, x;