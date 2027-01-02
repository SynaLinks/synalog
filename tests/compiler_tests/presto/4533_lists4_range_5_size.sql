-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CARDINALITY(FILTER(SEQUENCE(0, 5), x -> x < 5)) AS n;