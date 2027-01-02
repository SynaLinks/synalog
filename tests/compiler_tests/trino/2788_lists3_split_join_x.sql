-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CARDINALITY(SPLIT('x', ',')) AS n,
  ARRAY_JOIN(SPLIT('x', ','), ',') AS s;