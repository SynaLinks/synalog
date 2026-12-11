-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  ("a", 3),
  ("a", 1),
  ("a", 3),
  ("a", 1),
  ("a", 2),
  ("a", null),
  ("b", 2.5E0),
  ("b", 4),
  ("b", 2.5E0),
  ("c", 7),
  ("d", null)
AS UNUSED_TABLE_NAME(g, x))
SELECT
  V.g AS g,
  (CASE WHEN COUNT(V.x) = 0 THEN NULL ELSE aggregate(array_sort(collect_list(V.x)), named_struct('c', array_sort(collect_list(V.x))[0], 'r', 0, 'b', array_sort(collect_list(V.x))[0], 't', 0), (synalog_a, synalog_v) -> named_struct('c', synalog_v, 'r', IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1), 'b', IF(IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1) > synalog_a.t, synalog_v, synalog_a.b), 't', GREATEST(synalog_a.t, IF(synalog_v = synalog_a.c, synalog_a.r + 1, 1))), synalog_a -> synalog_a.b) END) AS m
FROM
  t_0_V AS V
GROUP BY 1;