{% macro generate_schema_name(custom_schema_name, node) -%}
{#default schema is removed here beside this part above in line 1#}
    {%- set default_schema = target.schema -%}
    {%- if custom_schema_name is none -%}

        {{ default_schema }}

    {%- else -%}

        /*default schema removed here*/ {{ custom_schema_name | trim }}

    {%- endif -%}

{%- endmacro %}