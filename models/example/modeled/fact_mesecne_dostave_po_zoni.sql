{{ config(
    materialized = 'table',
    post_hook = 'optimize {{ this }}'
) }}
with src as (
    select
        date_format(cast(delivery_date as date), 'yyyy-MM') as mesec_key,
        zona_key,
        cast(distance_km as double) as distance_km
    from {{ ref('fact_dostave') }}
    where delivery_date is not null
      and zona_key is not null

    {% if is_incremental() %}
      and date_format(cast(delivery_date as date), 'yyyy-MM') >= (
          select coalesce(max(mesec_key), '1900-01') from {{ this }}
      )
    {% endif %}
)

select
    mesec_key,
    zona_key,
    count(*) as broj_dostava,
    round(sum(distance_km), 2) as ukupna_udaljenost_km,
    round(avg(distance_km), 2) as prosecna_udaljenost_km
from src
group by
    mesec_key,
    zona_key
