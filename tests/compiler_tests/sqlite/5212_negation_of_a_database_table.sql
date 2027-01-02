-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  providers.npi AS npi
FROM
  providers
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_10.value)) AS synalog_value
  FROM
    ground_truth, JSON_EACH(JSON_ARRAY(0)) as x_10
  WHERE
    (providers.npi = ground_truth.npi) AND
    (providers.scheme = ground_truth.scheme)) IS NULL);