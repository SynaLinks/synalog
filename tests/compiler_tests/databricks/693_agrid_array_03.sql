-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_SIZE(CONCAT(FILTER(SEQUENCE(0, CAST(2 AS BIGINT)), x -> x < 2), FILTER(SEQUENCE(0, CAST(3 AS BIGINT)), x -> x < 3))) AS v;