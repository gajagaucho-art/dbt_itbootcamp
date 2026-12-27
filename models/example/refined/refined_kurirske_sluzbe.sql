{{ config(materialized='table'),post_hook = “optimize {{this}}” }}

SELECT courier_id, naziv, obecano_vreme_min 
FROM workspace.dbt_jgajic.raw_kurirske_sluzbe