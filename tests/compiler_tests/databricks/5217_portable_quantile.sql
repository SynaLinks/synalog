-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

WITH t_5_V AS (SELECT * FROM VALUES
  ("a", 10),
  ("a", 1),
  ("a", 3),
  ("b", 4),
  ("b", 1),
  ("b", 3),
  ("b", 2),
  ("c", 5),
  ("c", null),
  ("d", null)
AS UNUSED_TABLE_NAME(g, x))
SELECT
  V.g AS g,
  PERCENTILE(V.x, 0) AS low,
  PERCENTILE(V.x, 0.25E0) AS p25,
  PERCENTILE(V.x, 0.5E0) AS half,
  PERCENTILE(V.x, 0.5) AS median,
  PERCENTILE(V.x, 0.9E0) AS p90,
  PERCENTILE(V.x, 1) AS high
FROM
  t_5_V AS V
GROUP BY 1;