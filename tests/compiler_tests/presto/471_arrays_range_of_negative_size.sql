-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CARDINALITY(FILTER(SEQUENCE(0, 0), x -> x < 0)) AS a,
  CARDINALITY(FILTER(SEQUENCE(0, -2), x -> x < -2)) AS b,
  CARDINALITY(FILTER(SEQUENCE(0, 3), x -> x < 3)) AS c;