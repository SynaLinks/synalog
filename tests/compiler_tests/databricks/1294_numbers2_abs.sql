-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_N AS (SELECT * FROM VALUES
  (-7),
  (-2),
  (0),
  (3),
  (12),
  (1099511627776)
AS UNUSED_TABLE_NAME(x))
SELECT
  N.x AS x,
  ABS(N.x) AS a
FROM
  t_0_N AS N ORDER BY x NULLS LAST, a NULLS LAST;