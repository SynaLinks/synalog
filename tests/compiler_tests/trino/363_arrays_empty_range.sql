-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CARDINALITY(FILTER(SEQUENCE(0, 0), x -> x < 0)) AS n;