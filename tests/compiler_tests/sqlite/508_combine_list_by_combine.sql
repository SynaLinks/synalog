-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_ARRAY_LENGTH((SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE JSON_GROUP_ARRAY(MagicalEntangle(x_5.value, x_3.value)) END) AS synalog_value
FROM
  JSON_EACH(JSON_ARRAY(0)) as x_3, JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_5)) AS n;