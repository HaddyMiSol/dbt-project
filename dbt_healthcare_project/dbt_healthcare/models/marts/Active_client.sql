{{ config(
    materialized='table',
    schema='analytics' 
) }}

WITH active_client AS (
    SELECT
        patient_id, 
        current_art_status,
        client_verification_outcome
    FROM 
        {{ ref('stg_patient_hiv_monitoring') }}
    WHERE 
        (client_verification_outcome IS NULL
        OR client_verification_outcome = ''
        OR client_verification_outcome = 'valid')
    AND current_art_status ILIKE 'Active%'
)

SELECT * FROM active_client