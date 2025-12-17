{{ config(
    materialized='table',
    schema='linelist',
    tags=["tx_new"]
) }}

WITH new_client_q2 AS (
    SELECT
        patient_id, 
        art_start_date, 
        care_entry_point,
        client_verification_outcome
    FROM 
        {{ ref('stg_patient_hiv_monitoring') }}
    WHERE 
        (client_verification_outcome IS NULL
        OR client_verification_outcome = ''
        OR client_verification_outcome = 'valid')
    AND art_start_date BETWEEN '{{ var("q2_start_date") }}' AND '{{ var("q2_end_date") }}'
    AND care_entry_point != 'Transfer-in'
)


SELECT * FROM new_client_q2