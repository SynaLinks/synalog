-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(1) AS n
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    (SELECT 'singleton' as s) as unused_singleton
  WHERE
    (CAST(null AS INT64) = CAST(null AS INT64))) IS NULL);