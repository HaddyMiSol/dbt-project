SELECT
    -- Administrative and Location
    "Period" AS period,
    "State" AS state,
    "L.G.A" AS lga,
    "LGA Of Residence" AS lga_of_residence,
    "Facility Name" AS facility_name,
    "Datim Id" AS datim_id,

    -- Patient Identifiers
    "Patient ID" AS patient_id,
    "NDR Patient Identifier" AS ndr_patient_identifier,
    "Hospital Number" AS hospital_number,
    "Unique Id" AS unique_id,
    "Household Unique No" AS household_unique_no,
    "OVC Unique ID" AS ovc_unique_id,

    -- Demographics and Core Clinical
    "Sex" AS sex,
    "Target group" AS target_group,
    "Current Weight (kg)" AS current_weight_kg,
    "Pregnancy Status" AS pregnancy_status,
    "Date Of Birth (yyyy-mm-dd)" AS date_of_birth,
    "Age" AS age,
    "Care Entry Point" AS care_entry_point,
    "Date of Registration" AS date_of_registration,
    "Enrollment Date (yyyy-mm-dd)" AS enrollment_date,

    -- ART Details
    "ART Start Date (yyyy-mm-dd)" AS art_start_date,
    "Last Pickup Date (yyyy-mm-dd)" AS last_pickup_date,
    "Months of ARV Refill" AS months_of_arv_refill,
    "Regimen Line at ART Start" AS regimen_line_at_art_start,
    "Regimen at ART Start" AS regimen_at_art_start,
    "Date of Start of Current ART Regimen" AS date_of_start_of_current_art_regimen,
    "Current Regimen Line" AS current_regimen_line,
    "Current ART Regimen" AS current_art_regimen,

    -- Clinical Staging and CD4
    "Clinical Staging at Last Visit" AS clinical_staging_at_last_visit,
    "Date of Last CD4 Count" AS date_of_last_cd4_count,
    "Last CD4 Count" AS last_cd4_count,
    "Cleaned Last CD4 Count" AS cleaned_last_cd4_count,

    -- Viral Load (VL) Details
    "Date of Viral Load Sample Collection (yyyy-mm-dd)" AS date_of_vl_sample_collection,
    "Date of Current ViralLoad Result Sample (yyyy-mm-dd)" AS date_of_current_vl_result_sample,
    "Current Viral Load (c/ml)" AS current_viral_load_c_ml,
    "Cleaned Current Viral Load (c/ml)" AS cleaned_current_viral_load_c_ml,
    "Date of Current Viral Load (yyyy-mm-dd)" AS date_of_current_viral_load,
    "Viral Load Indication" AS viral_load_indication,
    "Viral Load Eligibility Status" AS viral_load_eligibility_status,
    "Date of Viral Load Eligibility Status" AS date_of_viral_load_eligibility_status,

    -- ART Status and Verification
    "Current ART Status" AS current_art_status,
    "Date of Current ART Status" AS date_of_current_art_status,
    "Client Verification Outcome" AS client_verification_outcome,
    "Client Verification Status" AS client_verification_status,
    "Cause of Death" AS cause_of_death,
    "Cleaned Cause of Death" AS cleaned_cause_of_death,
    "VA Cause of Death" AS va_cause_of_death,
    "Previous ART Status" AS previous_art_status,
    "Confirmed Date of Previous ART Status" AS confirmed_date_of_previous_art_status,
    "ART Enrollment Setting" AS art_enrollment_setting,

    -- TB Details
    "Date of TB Screening (yyyy-mm-dd)" AS date_of_tb_screening,
    "TB Screening Type" AS tb_screening_type,
    "CAD Score" AS cad_score,
    "TB status" AS tb_status,
    "Date of TB Sample Collection (yyyy-mm-dd)" AS date_of_tb_sample_collection,
    "TB Diagnostic Test Type" AS tb_diagnostic_test_type,
    "Date of TB Diagnostic Result Received (yyyy-mm-dd)" AS date_of_tb_diagnostic_result_received,
    "TB Diagnostic Result" AS tb_diagnostic_result,
    "Date of Additional TB Diagnosis Result using XRAY (for client w" AS date_of_additional_tb_diagnosis_result_xray,
    "Additional TB Diagnosis Result using XRAY (for client with nega" AS additional_tb_diagnosis_result_xray,
    "Date of Start of TB Treatment (yyyy-mm-dd)" AS date_of_start_of_tb_treatment,
    "TB Type (new, relapsed etc)" AS tb_type,
    "Date of Completion of TB Treatment (yyyy-mm-dd)" AS date_of_completion_of_tb_treatment,
    "TB Treatment Outcome" AS tb_treatment_outcome,

    -- TPT (TB Preventive Therapy) Details
    "Date of TPT Start (yyyy-mm-dd)" AS date_of_tpt_start,
    "TPT Type" AS tpt_type,
    "TPT Completion date (yyyy-mm-dd)" AS tpt_completion_date,
    "TPT Completion status" AS tpt_completion_status,
    "Eligibility For TPT" AS eligibility_for_tpt,

    -- EAC (Enhanced Adherence Counselling) Details
    "Date of commencement of EAC (yyyy-mm-dd)" AS date_of_commencement_of_eac,
    "Number of EAC Sessions Completed" AS number_of_eac_sessions_completed,
    "Date of last EAC Session Completed" AS date_of_last_eac_session_completed,
    "Date of Extended EAC Completion (yyyy-mm-dd)" AS date_of_extended_eac_completion,
    "DateOfRepeatViralLoad-Post-EAC-VL-SampleCollected (yyyy-mm-dd)" AS date_of_repeat_vl_post_eac_sample_collected,
    "Repeat Viral load result (c/ml)- POST EAC" AS repeat_viral_load_result_post_eac,
    "Date of Repeat Viral load result- POST EAC VL" AS date_of_repeat_viral_load_result_post_eac_vl,

    -- DSD (Differentiated Service Delivery) Details
    "Date of Devolvement" AS date_of_devolvement,
    "Model Devolved To" AS model_devolved_to,
    "Date of current DSD" AS date_of_current_dsd,
    "Current DSD Model" AS current_dsd_model,
    "Current DSD Outlet" AS current_dsd_outlet,
    "Date of Return of DSD Client to Facility (yyyy-mm-dd)" AS date_of_return_of_dsd_client_to_facility,

    -- Other Screenings/Conditions
    "Screening for Chronic Conditions" AS screening_for_chronic_conditions,
    "Co-morbidities" AS co_morbidities,
    "Date of Cervical Cancer Screening (yyyy-mm-dd)" AS date_of_cervical_cancer_screening,
    "Cervical Cancer Screening Type" AS cervical_cancer_screening_type,
    "Cervical Cancer Screening Method" AS cervical_cancer_screening_method,
    "Result of Cervical Cancer Screening" AS result_of_cervical_cancer_screening,
    "Date of Precancerous Lesions Treatment (yyyy-mm-dd)" AS date_of_precancerous_lesions_treatment,
    "Precancerous Lesions Treatment Methods" AS precancerous_lesions_treatment_methods,

    -- Biometrics and Case Management
    "Date Biometrics Enrolled (yyyy-mm-dd)" AS date_biometrics_enrolled,
    "Number of Fingers Captured" AS number_of_fingers_captured,
    "Date Biometrics Recapture (yyyy-mm-dd)" AS date_biometrics_recapture,
    "Number of Fingers Recaptured" AS number_of_fingers_recaptured,
    "Case Manager" AS case_manager

FROM 
    {{ source('raw_source', 'patient_hiv_monitoring') }}



