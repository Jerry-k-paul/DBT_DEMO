WITH CTE AS (

    SELECT 

    TO_TIMESTAMP(STARTED_AT) AS STARTED_AT,
    DATE(TO_TIMESTAMP(STARTED_AT)) AS DATE_STARTED_AT,
    HOUR(TO_TIMESTAMP(STARTED_AT)) AS HOUR_STARTED_AT,
    DAYOFWEEK(TO_TIMESTAMP(STARTED_AT)),

    {{function3('STARTED_AT')}} AS DAY_TYPE,

    {{function2('STARTED_AT')}}AS SEASONS ,

    {{function1('STARTED_AT')}}
    
    FROM {{ source('demo', 'bike') }}
    where STARTED_AT != 'started_at'

)

SELECT * 
FROM CTE