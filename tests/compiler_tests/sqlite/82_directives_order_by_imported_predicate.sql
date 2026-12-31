-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Numbers_Numbers AS (SELECT
  x_3.value AS x
FROM
  JSON_EACH(JSON_ARRAY(1, 2)) as x_3)
SELECT
  Numbers_Numbers.x AS x
FROM
  t_0_Numbers_Numbers AS Numbers_Numbers;