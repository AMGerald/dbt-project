{#
    Convierte un timestamptz (UTC) al día calendario local.
    Usa el nombre de zona IANA (no un desfase fijo) para respetar cambios de horario.
    La zona se toma del argumento, o de la variable `local_timezone`, o por defecto 'America/Lima'.
    Debe aplicarse ANTES de agrupar por día.
#}
{% macro local_date(timestamp_column, timezone=none) %}
    {%- set tz = timezone or var('local_timezone', 'America/Lima') -%}
    ({{ timestamp_column }} at time zone '{{ tz }}')::date
{% endmacro %}
