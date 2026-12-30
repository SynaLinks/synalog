-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_X AS (SELECT * FROM VALUES
  (1, "a"),
  (1, "b"),
  (2, "c")
AS UNUSED_TABLE_NAME(k, v)),
t_1_L AS (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(COLLECT_LIST(STRUCT(X.v AS v)), s -> s.v) END) AS l
FROM
  t_3_X AS X
WHERE
  (X.k = 1)
HAVING COUNT(*) >= 0)
SELECT
  ARRAY_SIZE(t_0_L.l) AS n
FROM
  t_1_L AS t_0_L;