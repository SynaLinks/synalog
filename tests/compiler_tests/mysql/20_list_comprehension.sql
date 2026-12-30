-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_1_Squares AS (SELECT
  CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY(((JSON_VALUE(x_8.value, '$' RETURNING SIGNED ERROR ON ERROR)) * (JSON_VALUE(x_8.value, '$' RETURNING SIGNED ERROR ON ERROR)))), '$[0]') ORDER BY COALESCE(JSON_VALUE(x_8.value, '$' RETURNING SIGNED ERROR ON ERROR)) IS NULL ASC, COALESCE(JSON_VALUE(x_8.value, '$' RETURNING SIGNED ERROR ON ERROR)) ASC SEPARATOR ','), ']') AS JSON) AS synalog_value
FROM
  LATERAL (SELECT synalog_u.value FROM (SELECT (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(synalog_r.n - 1 ORDER BY synalog_r.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM JSON_TABLE(CONCAT('[', REPEAT('0,', GREATEST(5, 0)), '0]'), '$[*]' COLUMNS (n FOR ORDINALITY)) AS synalog_r WHERE synalog_r.n <= 5) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_8),
t_4_EvenSquares AS (SELECT
  CAST(CONCAT('[', GROUP_CONCAT(JSON_EXTRACT(JSON_ARRAY(((JSON_VALUE(x_19.value, '$' RETURNING SIGNED ERROR ON ERROR)) * (JSON_VALUE(x_19.value, '$' RETURNING SIGNED ERROR ON ERROR)))), '$[0]') ORDER BY COALESCE(JSON_VALUE(x_19.value, '$' RETURNING SIGNED ERROR ON ERROR)) IS NULL ASC, COALESCE(JSON_VALUE(x_19.value, '$' RETURNING SIGNED ERROR ON ERROR)) ASC SEPARATOR ','), ']') AS JSON) AS synalog_value
FROM
  LATERAL (SELECT synalog_u.value FROM (SELECT (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(synalog_r.n - 1 ORDER BY synalog_r.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM JSON_TABLE(CONCAT('[', REPEAT('0,', GREATEST(10, 0)), '0]'), '$[*]' COLUMNS (n FOR ORDINALITY)) AS synalog_r WHERE synalog_r.n <= 10) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (value JSON PATH '$')) AS synalog_u) AS x_19
WHERE
  ((MOD(JSON_VALUE(x_19.value, '$' RETURNING SIGNED ERROR ON ERROR), NULLIF(2, 0))) = 0))
SELECT
  t_0_Squares.synalog_value AS squares,
  EvenSquares.synalog_value AS even_squares
FROM
  t_1_Squares AS t_0_Squares, t_4_EvenSquares AS EvenSquares;