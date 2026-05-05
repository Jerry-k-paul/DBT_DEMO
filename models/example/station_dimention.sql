with station_dimention as(

    SELECT 
    distinct
    starting_station_id,
    starting_station,
    start_lat,
    start_lng
    
    from {{ source('demo', 'bike') }}

)
select * from station_dimention