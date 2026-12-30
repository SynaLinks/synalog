-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_1_HandedOver AS (SELECT * FROM (
  
    SELECT
      'a' AS source,
      'b' AS target,
      '2024-01-01' AS valid_from,
      '2024-03-01' AS valid_to
   UNION ALL
  
    SELECT
      'b' AS source,
      'c' AS target,
      '2024-02-01' AS valid_from,
      '2024-04-01' AS valid_to
   UNION ALL
  
    SELECT
      'c' AS source,
      'd' AS target,
      '2024-05-01' AS valid_from,
      '2024-06-01' AS valid_to
   UNION ALL
  
    SELECT
      'a' AS source,
      'c' AS target,
      '2024-03-15' AS valid_from,
      '2024-04-15' AS valid_to
  
) AS UNUSED_TABLE_NAME  ),
t_0_ReachedBy_RecursiveCte AS (SELECT * FROM (
  SELECT
    HandedOver.source AS source,
    HandedOver.target AS target,
    HandedOver.valid_from AS valid_from,
    HandedOver.valid_to AS valid_to,
    0 AS synalog_step
  FROM
    t_1_HandedOver AS HandedOver
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_2_ReachedBy_RecursiveCte.source AS source,
  t_3_HandedOver.target AS target,
  CASE WHEN (t_2_ReachedBy_RecursiveCte.valid_from > t_3_HandedOver.valid_from) THEN t_2_ReachedBy_RecursiveCte.valid_from ELSE t_3_HandedOver.valid_from END AS valid_from,
  CASE WHEN (t_2_ReachedBy_RecursiveCte.valid_to < t_3_HandedOver.valid_to) THEN t_2_ReachedBy_RecursiveCte.valid_to ELSE t_3_HandedOver.valid_to END AS valid_to,
  (CASE WHEN TYPEOF((t_2_ReachedBy_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_ReachedBy_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_ReachedBy_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_0_ReachedBy_RecursiveCte AS t_2_ReachedBy_RecursiveCte, t_1_HandedOver AS t_3_HandedOver
WHERE
  (CASE WHEN (t_2_ReachedBy_RecursiveCte.valid_from > t_3_HandedOver.valid_from) THEN t_2_ReachedBy_RecursiveCte.valid_from ELSE t_3_HandedOver.valid_from END < CASE WHEN (t_2_ReachedBy_RecursiveCte.valid_to < t_3_HandedOver.valid_to) THEN t_2_ReachedBy_RecursiveCte.valid_to ELSE t_3_HandedOver.valid_to END) AND
  (t_2_ReachedBy_RecursiveCte.synalog_step < 10) AND
  (t_3_HandedOver.source = t_2_ReachedBy_RecursiveCte.target))
SELECT
  ReachedBy_RecursiveCte.source AS source,
  ReachedBy_RecursiveCte.target AS target,
  ReachedBy_RecursiveCte.valid_from AS valid_from,
  ReachedBy_RecursiveCte.valid_to AS valid_to
FROM
  t_0_ReachedBy_RecursiveCte AS ReachedBy_RecursiveCte
GROUP BY ReachedBy_RecursiveCte.source, ReachedBy_RecursiveCte.target, ReachedBy_RecursiveCte.valid_from, ReachedBy_RecursiveCte.valid_to ORDER BY source NULLS LAST, target NULLS LAST, valid_from NULLS LAST;