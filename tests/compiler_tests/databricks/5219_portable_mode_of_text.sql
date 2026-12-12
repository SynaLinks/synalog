-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_W AS (SELECT * FROM VALUES
  ("a", "pear"),
  ("a", "fig"),
  ("a", "pear"),
  ("a", "fig"),
  ("a", "kiwi"),
  ("a", null),
  ("b", "kiwi")
AS UNUSED_TABLE_NAME(g, w))
SELECT
  t_0_W.g AS g,
  (CASE WHEN COUNT(t_0_W.w) = 0 THEN NULL ELSE aggregate(array_sort(collect_list(t_0_W.w)), named_struct('c', array_sort(collect_list(t_0_W.w))[0], 'r', 0, 'b', array_sort(collect_list(t_0_W.w))[0], 't', 0), (synalog_a, synalog_v) -> named_struct('c', synalog_v, 'r', IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1), 'b', IF(IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1) > synalog_a.t, synalog_v, synalog_a.b), 't', GREATEST(synalog_a.t, IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1))), synalog_a -> synalog_a.b) END) AS m
FROM
  t_1_W AS t_0_W
GROUP BY 1;