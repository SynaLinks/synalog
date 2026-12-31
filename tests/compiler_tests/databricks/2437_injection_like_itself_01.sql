-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1, "\u0022; DROP TABLE t; --"),
  (2, "plain")
AS UNUSED_TABLE_NAME(id, s))
SELECT
  V.id AS id
FROM
  t_0_V AS V
WHERE
  (CAST(V.s AS STRING) LIKE "\u0022; DROP TABLE t; --" ESCAPE '\\');