-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM VALUES
  (1),
  (null),
  (3)
AS UNUSED_TABLE_NAME(x))
SELECT
  V.x AS x
FROM
  t_0_V AS V
WHERE
  (V.x IS NOT null) ORDER BY x NULLS LAST;