-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ((CASE WHEN TYPEOF(7.5) = 'integer' AND TYPEOF(2) = 'integer' THEN (7.5) % (2) ELSE (7.5) - (2) * CAST((7.5) / NULLIF(2, 0) AS INTEGER) END)) AS a,
  (CASE WHEN TYPEOF(- (((CASE WHEN TYPEOF(7.5) = 'integer' AND TYPEOF(2) = 'integer' THEN (7.5) % (2) ELSE (7.5) - (2) * CAST((7.5) / NULLIF(2, 0) AS INTEGER) END)))) = 'real' AND TYPEOF(((CASE WHEN TYPEOF(7.5) = 'integer' AND TYPEOF(2) = 'integer' THEN (7.5) % (2) ELSE (7.5) - (2) * CAST((7.5) / NULLIF(2, 0) AS INTEGER) END))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - (((CASE WHEN TYPEOF(7.5) = 'integer' AND TYPEOF(2) = 'integer' THEN (7.5) % (2) ELSE (7.5) - (2) * CAST((7.5) / NULLIF(2, 0) AS INTEGER) END))) END) AS b,
  ((CASE WHEN TYPEOF(5.5) = 'integer' AND TYPEOF(2.5) = 'integer' THEN (5.5) % (2.5) ELSE (5.5) - (2.5) * CAST((5.5) / NULLIF(2.5, 0) AS INTEGER) END)) AS c;