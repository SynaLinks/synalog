-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

SELECT
  ((((((((((((((365) * (((((2023) + (1))) - (1970))))) + ((((((((2023) + (1))) - (1969))) DIV NULLIF(4, 0)) - ((((((2023) + (1))) - (1901))) DIV NULLIF(100, 0)))))) + ((((((2023) + (1))) - (1601))) DIV NULLIF(400, 0)))) + (CASE WHEN ((1 > 2) AND ((((MOD(((2023) + (1)), NULLIF(4, 0))) = 0) AND ((MOD(((2023) + (1)), NULLIF(100, 0))) != 0)) OR ((MOD(((2023) + (1)), NULLIF(400, 0))) = 0))) THEN 1 ELSE 0 END))) + (JSON_VALUE((CASE WHEN ((1) - (1)) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334), CONCAT('$[', ((1) - (1)), ']')) END), '$' RETURNING SIGNED ERROR ON ERROR)))) + (((1) - (1))))) - (((((((((((((365) * (((2023) - (1970))))) + ((((((2023) - (1969))) DIV NULLIF(4, 0)) - ((((2023) - (1901))) DIV NULLIF(100, 0)))))) + ((((2023) - (1601))) DIV NULLIF(400, 0)))) + (CASE WHEN ((1 > 2) AND ((((MOD(2023, NULLIF(4, 0))) = 0) AND ((MOD(2023, NULLIF(100, 0))) != 0)) OR ((MOD(2023, NULLIF(400, 0))) = 0))) THEN 1 ELSE 0 END))) + (JSON_VALUE((CASE WHEN ((1) - (1)) < 0 THEN NULL ELSE JSON_EXTRACT(JSON_ARRAY(0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334), CONCAT('$[', ((1) - (1)), ']')) END), '$' RETURNING SIGNED ERROR ON ERROR)))) + (((1) - (1)))))) AS n;