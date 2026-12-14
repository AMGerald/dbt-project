{{ config(store_failures=true) }}

-- Reconciliación entre capas: por ubicación, las horas resumidas en fct_weather_daily
-- deben coincidir con las filas horarias de origen. Devuelve las ubicaciones que NO cuadran.
with hourly as (
    select
        location_code,
        count(*) as hourly_rows
    from {{ ref('int_hourly_measurements_enriched') }}
    group by location_code
),

daily as (
    select
        location_code,
        sum(hours_observed) as daily_hours
    from {{ ref('fct_weather_daily') }}
    group by location_code
)

select
    coalesce(h.location_code, d.location_code) as location_code,
    h.hourly_rows,
    d.daily_hours
from hourly h
full outer join daily d on d.location_code = h.location_code
where h.hourly_rows is distinct from d.daily_hours
