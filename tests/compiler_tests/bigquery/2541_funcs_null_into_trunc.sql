-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN CAST(null AS INT64) < 0 THEN CEIL(CAST(null AS INT64)) ELSE FLOOR(CAST(null AS INT64)) END) AS v;