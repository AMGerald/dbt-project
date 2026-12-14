with hourly_measurements  as (
    select * from {{ ref('stg_open_meteo__hourly_measurements') }} 
),

weather_codes as (
    select * from {{ ref('wmo_weather_codes') }}
)

select
    h.*,
    w.description as weather_description,
    w.category as weather_category
from hourly_measurements h 
left join weather_codes w on w.weather_code = h.weather_code
