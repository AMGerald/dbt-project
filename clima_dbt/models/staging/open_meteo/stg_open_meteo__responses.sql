with 
source as (
    select * from {{ source('open_meteo', 'open_meteo_responses') }}
),
renamed as (
    select
        response_id,
        location_code,
        window_start as window_start_date,
        window_end as window_end_date,
        api_latitude::numeric(9,6),
        api_longitude::numeric(9,6),
        api_elevation_m,
        cast(http_status as int),
        dag_run_id,
        ingested_at as loaded_at,
        payload
    from source
)
select * from renamed