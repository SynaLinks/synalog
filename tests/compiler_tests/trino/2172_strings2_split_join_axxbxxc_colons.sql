-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_JOIN(SPLIT('a::b::c', '::'), '::') AS s;