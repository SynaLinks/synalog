-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_F AS (SELECT * FROM VALUES
  (1, "12"),
  (2, "1.255"),
  (3, "abc"),
  (4, null),
  (5, "12345"),
  (6, "9223372036854775807"),
  (7, "9223372036854775808")
AS UNUSED_TABLE_NAME(i, s))
SELECT
  F.i AS i,
  TRY_CAST(ROUND(TRY_CAST(CAST(F.s AS STRING) AS DECIMAL(38,18))) AS BIGINT) AS n,
  TRY_CAST(F.s AS DECIMAL(5,2)) AS x
FROM
  t_0_F AS F ORDER BY i NULLS LAST;