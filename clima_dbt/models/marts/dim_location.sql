with locations as (
    select
        location_code,
        location_name,
        region
    from {{ ref('locations') }}
),

-- staging tiene una fila por respuesta de la API: nos quedamos con la más reciente por ubicación
latest_geo as (
    select
        location_code,
        latitude,
        longitude,
        elevation_m
    from (
        select
            location_code,
            api_latitude as latitude,
            api_longitude as longitude,
            api_elevation_m as elevation_m,
            row_number() over (
                partition by location_code
                order by loaded_at desc, response_id desc
            ) as rn
        from {{ ref('stg_open_meteo__responses') }}
    ) ranked
    where rn = 1
)

select
    l.location_code,
    l.location_name,
    l.region,
    g.latitude,
    g.longitude,
    g.elevation_m
from locations l
left join latest_geo g on g.location_code = l.location_code
