-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CARDINALITY(SPLIT('a,b,c', ',')) AS n,
  ARRAY_JOIN(SPLIT('a,b,c', ','), ',') AS s;