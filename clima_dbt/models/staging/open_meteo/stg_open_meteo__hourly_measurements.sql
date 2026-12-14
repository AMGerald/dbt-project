with expanded as (
    select
        (stg.payload->'hourly'->'temperature_2m'->>(idx - 1)::int)::numeric as temperature_c,
        (stg.payload->'hourly'->'precipitation'->>(idx - 1)::int)::numeric as precipitation_mm,
        (stg.payload->'hourly'->'wind_speed_10m'->>(idx - 1)::int)::numeric as wind_speed_kmh,
        (stg.payload->'hourly'->'relative_humidity_2m'->>(idx - 1)::int)::int as relative_humidity_pct,
        (stg.payload->'hourly'->'weather_code'->>(idx - 1)::int)::int as weather_code,

        stg.location_code,
        stg.api_latitude as latitude,
        stg.api_longitude as longitude,
        stg.api_elevation_m as elevation,
        stg.dag_run_id,
        stg.loaded_at,
        stg.response_id,
        stg.window_start_date,
        stg.window_end_date,

        (t.time_value::timestamp at time zone 'UTC') as observed_at,
        idx

    from {{ ref('stg_open_meteo__responses') }} stg

    cross join lateral jsonb_array_elements_text(
        stg.payload->'hourly'->'time'
    ) with ordinality as t(time_value, idx)
),

deduplicated as (
    select
        *,
        row_number() over (
            partition by location_code, observed_at
            order by loaded_at desc nulls last,
                     response_id desc nulls last
        ) as rn
    from expanded
)

select
    location_code,
    observed_at,
    temperature_c,
    precipitation_mm,
    wind_speed_kmh,
    relative_humidity_pct,
    weather_code,
    latitude,
    longitude,
    elevation,
    dag_run_id,
    loaded_at,
    response_id,
    window_start_date,
    window_end_date
from deduplicated
where rn = 1