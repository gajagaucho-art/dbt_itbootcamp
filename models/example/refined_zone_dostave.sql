-- Zamenite dbt_ime imenom svoje dbt šeme.
--{{ config(materialized='table') }}

SELECT location_id, region, zone FROM workspace.dbt_jgajic.raw_zone_dostave
UNION ALL
SELECT location_id, region, zone FROM workspace.dbt_jgajic.raw_zone_dostave_dodatak
