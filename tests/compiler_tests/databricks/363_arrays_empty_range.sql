-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_SIZE(FILTER(SEQUENCE(0, CAST(0 AS BIGINT)), x -> x < 0)) AS n;