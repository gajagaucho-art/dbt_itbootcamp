with recent_data as (
    select
        delivery_id,
        datum_key
    from {{ ref('fact_dostave') }}
    where datum_key >= date_sub(current_date(), 7)
),

null_check as (
    select
        delivery_id,
        datum_key,
        'not_null_violation' as failure_reason
    from recent_data
    where delivery_id is null
),

duplicate_check as (
    select
        delivery_id,
        max(datum_key) as datum_key,
        'unique_violation' as failure_reason
    from recent_data
    where delivery_id is not null
    group by delivery_id
    having count(*) > 1
)

select * from null_check
union all
select * from duplicate_check