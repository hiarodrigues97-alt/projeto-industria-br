{#
  Por padrão o dbt junta o schema do profile com o schema do modelo (ex.: public_marts).
  Aqui o schema do modelo é usado exatamente como está (staging, marts), para manter os
  nomes que o Power BI já consome.
#}
{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- if custom_schema_name is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}
