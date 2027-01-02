-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing MySQL environment.
SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES';
SET SESSION optimizer_switch = 'derived_condition_pushdown=off';
SET NAMES utf8mb4 COLLATE utf8mb4_0900_bin;
SET SESSION group_concat_max_len = 1073741824;
SET SESSION max_sort_length = 8388608;

WITH t_1_I AS (SELECT * FROM (
  
    SELECT
      1 AS "order",
      'ann' AS customer,
      'pen' AS item,
      2.5e0 AS price,
      3 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      1 AS "order",
      'ann' AS customer,
      'ink' AS item,
      7.0e0 AS price,
      1 AS qty,
      2 AS pos
   UNION ALL
  
    SELECT
      2 AS "order",
      'ann' AS customer,
      'pad' AS item,
      4.0e0 AS price,
      2 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      3 AS "order",
      'bob' AS customer,
      'pen' AS item,
      2.5e0 AS price,
      10 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      3 AS "order",
      'bob' AS customer,
      'cap' AS item,
      1.25e0 AS price,
      4 AS qty,
      2 AS pos
   UNION ALL
  
    SELECT
      3 AS "order",
      'bob' AS customer,
      'ink' AS item,
      7.0e0 AS price,
      2 AS qty,
      3 AS pos
   UNION ALL
  
    SELECT
      4 AS "order",
      'cid' AS customer,
      'pad' AS item,
      4.0e0 AS price,
      1 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      5 AS "order",
      'cid' AS customer,
      'pen' AS item,
      2.5e0 AS price,
      1 AS qty,
      1 AS pos
   UNION ALL
  
    SELECT
      5 AS "order",
      'cid' AS customer,
      'pen' AS item,
      2.5e0 AS price,
      2 AS qty,
      2 AS pos
  
) AS UNUSED_TABLE_NAME  ),
t_0_A AS (SELECT
  JSON_ARRAYAGG(I.item) AS "all",
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE (SELECT COALESCE(CAST(CONCAT('[', GROUP_CONCAT(COALESCE(CAST(synalog_o.v AS CHAR), 'null') ORDER BY synalog_o.n SEPARATOR ','), ']') AS JSON), JSON_ARRAY()) FROM (SELECT synalog_e.v, ROW_NUMBER() OVER (ORDER BY synalog_e.v IS NULL, synalog_e.v) AS n FROM (SELECT JSON_ARRAYAGG(I.item) AS synalog_a) AS synalog_s, JSON_TABLE(synalog_s.synalog_a, '$[*]' COLUMNS (v JSON PATH '$')) AS synalog_z, LATERAL (SELECT IF(synalog_z.v = CAST(0 AS JSON), CAST(0 AS JSON), synalog_z.v) AS v) AS synalog_e GROUP BY synalog_e.v) AS synalog_o) END) AS distinct_items
FROM
  t_1_I AS I
WHERE
  (I.customer = 'ann'))
SELECT
  JSON_LENGTH(A."all") AS n,
  JSON_LENGTH(A.distinct_items) AS d
FROM
  t_0_A AS A;