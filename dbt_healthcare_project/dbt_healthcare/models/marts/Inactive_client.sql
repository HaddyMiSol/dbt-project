{{ config(
    materialized='ephemeral'
) }}

WITH inactive_clients AS (
    SELECT
        patient_id, 
        current_art_status,
        client_verification_outcome,
        art_start_date
    FROM 
        {{ ref('stg_patient_hiv_monitoring') }}
    WHERE 
        (client_verification_outcome IS NULL
        OR client_verification_outcome = ''
        OR client_verification_outcome = 'valid')
    AND current_art_status NOT ILIKE 'Active%'
)

SELECT * FROM inactive_clients