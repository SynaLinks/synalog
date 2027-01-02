-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Record AS (SELECT * FROM VALUES
  (1, 2, 3),
  (4, 5, 6)
AS UNUSED_TABLE_NAME(a, b, c)),
t_0_CopyAll AS (SELECT
  Record.a AS a,
  Record.b AS b,
  Record.c AS c
FROM
  t_1_Record AS Record)
SELECT
  CopyAll.a AS a,
  CopyAll.b AS b,
  CopyAll.c AS c
FROM
  t_0_CopyAll AS CopyAll ORDER BY a NULLS LAST;