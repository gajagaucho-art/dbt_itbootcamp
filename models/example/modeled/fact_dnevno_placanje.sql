{% set nacini_placanja = ['1', '2', '3'] %}

SELECT datum_key,
{% for nacin in nacini_placanja %}
       round(sum(CASE WHEN payment_type = '{{ nacin }}' THEN order_value ELSE 0 END), 2) AS vrednost_{{ nacin }},
{% endfor %}
       count(*) AS broj_dostava
FROM {{ ref('fact_dostave') }}
GROUP BY datum_key