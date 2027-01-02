-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_U AS (SELECT * FROM VALUES
  (1, 1.5E0),
  (2, null),
  (3, 2)
AS UNUSED_TABLE_NAME(k, v))
SELECT
  U.k AS k,
  U.v AS v
FROM
  t_0_U AS U ORDER BY k NULLS LAST;