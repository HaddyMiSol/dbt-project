{{ config(
    materialized='table',
    schema='analytics' 
) }}


WITH vl_timing AS (
    SELECT 
        h.State,
        s.State_id,
        l.patient_id, 
        h.art_start_date, 
        h.care_entry_point,
        h.client_verification_outcome, 
        l.test, 
        FIRST_VALUE(l.date_sample_collected) OVER 
        (PARTITION BY l.patient_id ORDER BY l.date_sample_collected ASC) AS first_vl,
        DATEDIFF(
            day,
            h.art_start_date,
            FIRST_VALUE(l.date_sample_collected) OVER 
            (PARTITION BY l.patient_id ORDER BY l.date_sample_collected ASC)
        ) AS days_to_first_vl,
        COUNT(l.date_sample_collected) OVER (PARTITION BY l.patient_id) AS vl_sample_count
        
    FROM 
        {{ ref('stg_patient_lab_tests') }} AS l
    INNER JOIN
        {{ ref('stg_patient_hiv_monitoring') }} AS h
    ON l.patient_id = h.patient_id
    INNER JOIN
        {{ ref('state_id') }} as s
    ON h.State = s.State
    
        
    WHERE 
        h.art_start_date BETWEEN '{{ var("first_vl_start_date") }}' AND '{{ var("first_vl_end_date") }}'
        AND l.test = 'Viral Load'
        AND (h.client_verification_outcome IS NULL 
             OR h.client_verification_outcome = ''
             OR h.client_verification_outcome = 'valid')
        AND h.care_entry_point != 'Transfer-in'
),

final_model AS (
    SELECT 
        *, 
        CASE 
            WHEN days_to_first_vl < 180 THEN 'Flag'
            WHEN days_to_first_vl >= 180 THEN 'Success'
            ELSE 'N/A'
        END AS vl_timing_status
    FROM 
        vl_timing
)

SELECT *, '{{ invocation_id}}' as invocation_id FROM final_model