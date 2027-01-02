-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CARDINALITY(SPLIT(',a,', ',')) AS n,
  ARRAY_JOIN(SPLIT(',a,', ','), ',') AS s;