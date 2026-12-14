-- Grano: una fila por (location_code, local_date), con local_date en hora de Lima.
-- Incluye días parciales; filtrar con is_complete_day cuando se necesite comparabilidad.
with daily as (
    select * from {{ ref('int_weather_daily') }}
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
    is_complete_day
from daily
