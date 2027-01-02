-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_S AS (SELECT * FROM VALUES
  (1, ARRAY("a", "b")),
  (2, CAST(ARRAY() AS ARRAY<STRING>)),
  (3, CAST(null AS ARRAY<STRING>))
AS UNUSED_TABLE_NAME(k, l))
SELECT
  S.k AS k
FROM
  t_0_S AS S, LATERAL (SELECT explode(S.l) AS x_3) AS pushkin
WHERE
  ("a" = x_3);