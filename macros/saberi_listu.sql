{% macro saberi_listu(a) %}
    {%- for kolona in a -%}
        {{ kolona }}{% if not loop.last %} + {% endif %}
    {%- endfor -%}

{% endmacro %}