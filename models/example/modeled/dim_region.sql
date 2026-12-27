{% set samo_beograd = true %}

select region, count(*) as broj_zona
from {{ ref('dim_zona') }}
{% if samo_beograd %}
where region = 'Beograd'
{% endif %}
GROUP by region