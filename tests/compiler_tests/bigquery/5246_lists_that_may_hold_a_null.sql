-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_set(l ANY TYPE) AS (IF(l IS NULL, NULL, ARRAY(SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY x = x DESC, x)));
DROP TABLE IF EXISTS synalog_home.P;
CREATE TABLE synalog_home.P AS SELECT * REPLACE(IF(`some` IS NULL, NULL, STRUCT(ARRAY(SELECT AS STRUCT synalog_e0 AS synalog_v FROM UNNEST(`some`) AS synalog_e0 WITH OFFSET AS synalog_o ORDER BY synalog_o) AS synalog_l)) AS `some`, IF(`all` IS NULL, NULL, STRUCT(`all` AS synalog_l)) AS `all`) FROM (
WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      5 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      CAST(null AS INT64) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_set(ARRAY_AGG(T.x)) AS `some`,
  synalog_set(ARRAY_AGG(T.i)) AS `all`
FROM
  t_0_T AS T
) AS synalog_rows;

-- Interacting with table synalog_home.P

CREATE TEMP FUNCTION IF NOT EXISTS synalog_order(json STRING, kind STRING) RETURNS STRING LANGUAGE js AS "if (json === null) return null; const number = (v) => { let t = String(v); const special = {'-Infinity': '0', 'Infinity': '4', 'NaN': '5'}[t]; if (special) return special; const negative = t[0] === '-'; if (negative) t = t.slice(1); const parts = t.toLowerCase().split('e'), digits = parts[0].split('.'); let d = digits.join(''), power = Number(parts[1] || 0) + digits[0].length; while (d[0] === '0') { d = d.slice(1); power--; } while (d[d.length - 1] === '0') d = d.slice(0, -1); if (d === '') return '2'; const key = String(power + 5000) + d; return negative ? '1' + Array.from(key).map(c => String(9 - Number(c))).join('') + '~' : '3' + key + ' '; }; const order = (v, k) => { if (v === null || v === undefined) return '~'; if (Array.isArray(k)) return v.map(e => '1' + order(e, k[0])).join('') + '0'; if (k === 'n') return number(v); if (k === 't') return Array.from(typeof v === 'object' ? JSON.stringify(v) : String(v)).map(c => '1' + c).join('') + '0'; return Object.keys(k).map(f => order(v[f], k[f])).join(''); }; return order(JSON.parse(json), JSON.parse(kind));";
SELECT * EXCEPT(synalog_row) REPLACE(IF(`some` IS NULL, NULL, STRUCT(ARRAY(SELECT AS STRUCT synalog_e0 AS synalog_v FROM UNNEST(`some`) AS synalog_e0 WITH OFFSET AS synalog_o ORDER BY synalog_o) AS synalog_l)) AS `some`, IF(`all` IS NULL, NULL, STRUCT(`all` AS synalog_l)) AS `all`) FROM (
SELECT *, ROW_NUMBER() OVER (ORDER BY `some` IS NULL ASC, synalog_order(TO_JSON_STRING(`some`), "[\u0022n\u0022]") ASC) AS synalog_row FROM (
SELECT * FROM (
SELECT
  P.`some` AS `some`,
  P.`all` AS `all`,
  ARRAY[1, 2] AS known
FROM
  (SELECT * REPLACE(IF(`some` IS NULL, NULL, ARRAY(SELECT synalog_e0.synalog_v FROM UNNEST(`some`.synalog_l) AS synalog_e0 WITH OFFSET AS synalog_o ORDER BY synalog_o)) AS `some`, `all`.synalog_l AS `all`) FROM synalog_home.P) AS P
) AS UNUSED_TABLE_NAME ORDER BY `some` IS NULL ASC, synalog_order(TO_JSON_STRING(`some`), "[\u0022n\u0022]") ASC
) AS _numbered
) AS synalog_rows
ORDER BY synalog_row;