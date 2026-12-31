-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_S_RecursiveCte AS (SELECT * FROM (
  SELECT
    0 AS i,
    1 AS v,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (CASE WHEN TYPEOF((t_2_S_RecursiveCte.i) + (1)) = 'real' AND TYPEOF(t_2_S_RecursiveCte.i) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_S_RecursiveCte.i) + (1) END) AS i,
  (CASE WHEN TYPEOF(((SELECT CASE WHEN typeof(v) = 'real' THEN CAST(ROUND(v) AS INTEGER) ELSE CAST(v AS INTEGER) END FROM (SELECT t_2_S_RecursiveCte.v AS v))) * (2)) = 'real' AND TYPEOF((SELECT CASE WHEN typeof(v) = 'real' THEN CAST(ROUND(v) AS INTEGER) ELSE CAST(v AS INTEGER) END FROM (SELECT t_2_S_RecursiveCte.v AS v))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((SELECT CASE WHEN typeof(v) = 'real' THEN CAST(ROUND(v) AS INTEGER) ELSE CAST(v AS INTEGER) END FROM (SELECT t_2_S_RecursiveCte.v AS v))) * (2) END) AS v,
  (CASE WHEN TYPEOF((t_2_S_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_S_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_S_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_S_RecursiveCte AS t_2_S_RecursiveCte
WHERE
  (t_2_S_RecursiveCte.i < 32) AND
  (t_2_S_RecursiveCte.synalog_step < 5000)),
t_0_S AS (SELECT
  S_RecursiveCte.i AS i,
  S_RecursiveCte.v AS v
FROM
  t_1_S_RecursiveCte AS S_RecursiveCte
GROUP BY S_RecursiveCte.i, S_RecursiveCte.v)
SELECT
  S.v AS v
FROM
  t_0_S AS S
WHERE
  (S.i = 32);