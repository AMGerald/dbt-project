-- Grano: una fila por (location_code, local_date), con local_date en hora de Lima.
-- Incluye días parciales; filtrar con is_complete_day cuando se necesite comparabilidad.
--
-- Incremental por marca de agua (last_loaded_at): en cada ejecución se recalculan solo los días
-- que recibieron horas cargadas DESPUÉS de lo ya procesado. Cubre días partidos entre dos cargas,
-- recargas y backfills de fechas antiguas (que una ventana fija de N días no alcanzaría).
-- El solapamiento de 1 hora protege frente a transacciones de carga confirmadas con retraso;
-- reprocesar de más es inocuo porque delete+insert por unique_key es idempotente.
-- Si cambia el esquema de columnas hay que ejecutar `dbt build --full-refresh`.
{{
    config(
        materialized='incremental',
        unique_key=['location_code', 'local_date'],
        on_schema_change='fail'
    )
}}

with daily as (
    select * from {{ ref('int_weather_daily') }}
    {% if is_incremental() %}
    where last_loaded_at >= (select max(last_loaded_at) from {{ this }}) - interval '1 hour'
    {% endif %}
)

select
    location_code,
    local_date,
    temperature_min_c,
    temperature_max_c,
    temperature_avg_c,
    precipitation_total_mm,
    wind_speed_max_kmh,
    wind_speed_avg_kmh,
    relative_humidity_avg_pct,
    dominant_weather_category,
    hours_observed,
    is_complete_day,
    last_loaded_at
from daily
