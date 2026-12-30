-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT
  (SIGN(2.5e0) * FLOOR(ABS(2.5e0) + 0.5)) AS a,
  (SIGN(-2.5e0) * FLOOR(ABS(-2.5e0) + 0.5)) AS b,
  (SIGN(1.5e0) * FLOOR(ABS(1.5e0) + 0.5)) AS c,
  (SIGN(0.5e0) * FLOOR(ABS(0.5e0) + 0.5)) AS d;