WITH inactive_new_client AS (
    SELECT
        patient_id, 
        current_art_status,
        client_verification_outcome
    FROM 
        {{ ref('Inactive_client') }}
    WHERE 
        art_start_date BETWEEN '{{ var("q1_start_date") }}' AND '{{ var("q4_end_date") }}' 
)

SELECT * FROM inactive_new_client