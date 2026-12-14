with hourly as (
    select * from {{ ref('int_hourly_measurements_enriched') }}
),

-- Paso clave: pasar de UTC al día calendario de Lima ANTES de agrupar.
-- `timestamptz at time zone 'America/Lima'` devuelve un timestamp local sin zona.
localized as (
    select
        *,
        (observed_at at time zone 'America/Lima')::date as local_date
    from hourly
),

daily as (
    select
        location_code,
        local_date,

        min(temperature_c) as temperature_min_c,
        max(temperature_c) as temperature_max_c,
        round(avg(temperature_c), 2) as temperature_avg_c,

        sum(precipitation_mm) as precipitation_total_mm,

        max(wind_speed_kmh) as wind_speed_max_kmh,
        round(avg(wind_speed_kmh), 2) as wind_speed_avg_kmh,

        round(avg(relative_humidity_pct), 2) as relative_humidity_avg_pct,

        -- categoría más frecuente del día (moda); ante empate, Postgres devuelve la primera en orden
        mode() within group (order by weather_category) as dominant_weather_category,

        count(*) as hours_observed
    from localized
    group by location_code, local_date
)

select
    *,
    hours_observed = 24 as is_complete_day
from daily
