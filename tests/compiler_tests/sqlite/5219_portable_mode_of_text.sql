-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_W AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      'pear' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'fig' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'pear' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'fig' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'kiwi' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      null AS w
   UNION ALL
  
    SELECT
      'b' AS g,
      'kiwi' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_W.g AS g,
  (SELECT synalog_m.value FROM json_each(json_group_array(t_0_W.w)) AS synalog_m WHERE synalog_m.value IS NOT NULL GROUP BY synalog_m.value ORDER BY COUNT(*) DESC, synalog_m.value LIMIT 1) AS m
FROM
  t_1_W AS t_0_W
GROUP BY t_0_W.g;