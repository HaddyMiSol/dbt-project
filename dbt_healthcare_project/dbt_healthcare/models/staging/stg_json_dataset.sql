WITH source_model AS ({{ flatten_json( 
    model_name = source('raw_source', 'health_json_data'),
    json_column = 'health_data'
) }}
),

final_model as (
    SELECT *
        -- disease,
        -- increase,
        -- year,
        -- population,
        -- number,
        -- loc as location
    FROM source_model
)

SELECT * FROM final_model