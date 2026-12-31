-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CAST((CASE WHEN ((-7) < 0) <> ((-2) < 0) THEN CEIL(CAST(-7 AS DOUBLE) / NULLIF(-2, 0)) ELSE FLOOR(CAST(-7 AS DOUBLE) / NULLIF(-2, 0)) END) AS BIGINT) AS v;