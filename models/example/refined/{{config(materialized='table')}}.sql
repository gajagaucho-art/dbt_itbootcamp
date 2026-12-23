{{config(materialized='table')}}

with source as (
    select * from {{ref('refined_kurirske_sluzbe')}}
)
select cast(courier_id as biginit) as k_sluzba_key,
       naziv as naziv,
       cast(obecano_vreme_min as int) as obecano_vreme_min
       from source
       WHERE courier_id is not null