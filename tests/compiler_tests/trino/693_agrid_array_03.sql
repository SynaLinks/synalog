-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CARDINALITY(FILTER(SEQUENCE(0, 2), x -> x < 2) || FILTER(SEQUENCE(0, 3), x -> x < 3)) AS v;