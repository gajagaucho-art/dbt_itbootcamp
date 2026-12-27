-- Zamenite dbt_ime imenom svoje dbt šeme.
{{ config(
    materialized = 'table',
    post_hook = 'optimize {{ this }}'
) }}

SELECT location_id, region, zone FROM {{ source('raw', 'raw_zone_dostave') }}
UNION ALL
SELECT location_id, region, zone FROM {{ source('raw', 'raw_zone_dostave_dodatak') }}
