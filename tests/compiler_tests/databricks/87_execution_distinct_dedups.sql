-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_R AS (SELECT * FROM VALUES
  (1),
  (1),
  (2)
AS UNUSED_TABLE_NAME(x))
SELECT
  R.x AS x
FROM
  t_0_R AS R
GROUP BY 1 ORDER BY x NULLS LAST;