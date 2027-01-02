-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_F AS (SELECT * FROM VALUES
  ("a", 1),
  ("b", 2),
  (null, 3)
AS UNUSED_TABLE_NAME(g, w)),
t_2_E AS (SELECT * FROM VALUES
  (1, "a", 10),
  (2, "a", 20),
  (3, "b", null),
  (4, null, 5)
AS UNUSED_TABLE_NAME(id, g, v)),
t_1_Used AS (SELECT
  E.g AS g
FROM
  t_2_E AS E
WHERE
  (E.g IS NOT null)
GROUP BY 1)
SELECT
  synalog_computed.synalog_v1 AS w
FROM
  (WITH synalog_read0 AS (
    SELECT
      F.g AS synalog_v0,
      F.w AS synalog_v1
    FROM
      t_0_F AS F
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_Used AS Used
    WHERE
      (Used.g = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);