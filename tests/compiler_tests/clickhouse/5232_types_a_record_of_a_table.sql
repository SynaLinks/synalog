-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.People;
CREATE TABLE synalog_home.People ENGINE = Memory AS SELECT
  people.id AS id,
  people.address AS address
FROM
  people;

-- Interacting with table synalog_home.People

SELECT
  People.id AS id
FROM
  synalog_home.People AS People
WHERE
  (tupleElement(People.address, 'city') = 'Lyon') ORDER BY id;