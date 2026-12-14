-- Coherencia física: en cada día, mínima <= media <= máxima.
-- Devuelve los días que violan el orden (si hay filas, el test falla).
select
    location_code,
    local_date,
    temperature_min_c,
    temperature_avg_c,
    temperature_max_c
from {{ ref('fct_weather_daily') }}
where not (temperature_min_c <= temperature_avg_c and temperature_avg_c <= temperature_max_c)
