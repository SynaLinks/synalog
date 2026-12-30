-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF(((((7) - (4) * CAST((7) / NULLIF(4, 0) AS INTEGER)))) * (2)) = 'real' AND TYPEOF((((7) - (4) * CAST((7) / NULLIF(4, 0) AS INTEGER)))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((((7) - (4) * CAST((7) / NULLIF(4, 0) AS INTEGER)))) * (2) END) AS v;