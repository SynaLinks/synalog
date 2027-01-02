-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_W AS (SELECT * FROM VALUES
  ("alpha"),
  ("beta"),
  ("gamma"),
  ("delta"),
  ("epsilon")
AS UNUSED_TABLE_NAME(w))
SELECT
  t_0_W.w AS w,
  LENGTH(t_0_W.w) AS n
FROM
  t_1_W AS t_0_W ORDER BY w NULLS LAST;