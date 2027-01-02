-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM VALUES
  (1, "2024-01-01"),
  (2, "2024-02-28"),
  (3, "2024-02-29"),
  (4, "2023-03-01"),
  (5, "2000-12-31"),
  (6, "1999-07-15"),
  (7, "2026-10-06"),
  (8, "1970-01-01"),
  (9, "2100-02-28"),
  (10, "2004-08-09")
AS UNUSED_TABLE_NAME(id, d))
SELECT
  1 AS x
FROM
  t_1_V AS V, t_1_V AS t_0_V
WHERE
  (V.d < t_0_V.d) AND
  (V.id = 5) AND
  (t_0_V.id = 1);