SELECT
    -- Administrative and Location
    "Period" AS period,
    "Facility Name" AS facility_name,
    "State" AS state,
    "LGA" AS lga,
    "DATIM Id" AS datim_id,
    "Facility Id" AS facility_id,

    -- Patient Identifiers
    "Patient Id" AS patient_id,
    "Hospital Number" AS hospital_number,

    -- Test Details
    "Test" AS test,
    "Date Ordered (yyyy-mm-dd)" AS date_ordered,
    "Indication" AS indication,
    "Date Sample Collected (yyyy-mm-dd)" AS date_sample_collected,
    "Result" AS result,
    "Date Result Received (yyyy-mm-dd)" AS date_result_received 

FROM
    {{ source('raw_source', 'patient_lab_tests')}}