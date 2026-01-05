USE ROLE ACCOUNTADMIN;

USE WAREHOUSE COMPUTE_WH;

CREATE OR REPLACE DATABASE healthcare_db;
USE DATABASE healthcare_db;

CREATE SCHEMA raw;
CREATE SCHEMA analytics; 
CREATE SCHEMA linelist; 
DROP SCHEMA linelist;
DROP VIEW analytics.new_client_q4;

CREATE OR REPLACE TABLE raw.patient_hiv_monitoring (
    -- Administrative and Location
    "Period" VARCHAR(50),
    "State" VARCHAR(100),
    "L.G.A" VARCHAR(100),
    "LGA Of Residence" VARCHAR(100),
    "Facility Name" VARCHAR(255),
    "Datim Id" VARCHAR(50),

    -- Patient Identifiers
    "Patient ID" VARCHAR(100) NOT NULL PRIMARY KEY, -- Assuming Patient ID is the primary key
    "NDR Patient Identifier" VARCHAR(100),
    "Hospital Number" VARCHAR(100),
    "Unique Id" VARCHAR(100),
    "Household Unique No" VARCHAR(100),
    "OVC Unique ID" VARCHAR(100),

    -- Demographics and Core Clinical
    "Sex" VARCHAR(50),
    "Target group" VARCHAR(100),
    "Current Weight (kg)" NUMERIC(5, 2), -- Weight often needs decimals
    "Pregnancy Status" VARCHAR(50),
    "Date Of Birth (yyyy-mm-dd)" DATE,
    "Age" INTEGER,
    "Care Entry Point" VARCHAR(255),
    "Date of Registration" DATE,
    "Enrollment Date (yyyy-mm-dd)" DATE,

    -- ART Details
    "ART Start Date (yyyy-mm-dd)" DATE,
    "Last Pickup Date (yyyy-mm-dd)" DATE,
    "Months of ARV Refill" INTEGER,
    "Regimen Line at ART Start" VARCHAR(100),
    "Regimen at ART Start" VARCHAR(255),
    "Date of Start of Current ART Regimen" DATE,
    "Current Regimen Line" VARCHAR(100),
    "Current ART Regimen" VARCHAR(255),

    -- Clinical Staging and CD4
    "Clinical Staging at Last Visit" VARCHAR(100),
    "Date of Last CD4 Count" DATE,
    "Last CD4 Count" INTEGER,
    "Cleaned Last CD4 Count" INTEGER,

    -- Viral Load (VL) Details
    "Date of Viral Load Sample Collection (yyyy-mm-dd)" DATE,
    "Date of Current ViralLoad Result Sample (yyyy-mm-dd)" DATE,
    "Current Viral Load (c/ml)" INTEGER,
    "Cleaned Current Viral Load (c/ml)" INTEGER,
    "Date of Current Viral Load (yyyy-mm-dd)" DATE,
    "Viral Load Indication" VARCHAR(255),
    "Viral Load Eligibility Status" VARCHAR(100),
    "Date of Viral Load Eligibility Status" DATE,

    -- ART Status and Verification
    "Current ART Status" VARCHAR(100),
    "Date of Current ART Status" DATE,
    "Client Verification Outcome" VARCHAR(100),
    "Client Verification Status" VARCHAR(100),
    "Cause of Death" VARCHAR(255),
    "Cleaned Cause of Death" VARCHAR(255),
    "VA Cause of Death" VARCHAR(255),
    "Previous ART Status" VARCHAR(100),
    "Confirmed Date of Previous ART Status" DATE,
    "ART Enrollment Setting" VARCHAR(100),

    -- TB Details
    "Date of TB Screening (yyyy-mm-dd)" DATE,
    "TB Screening Type" VARCHAR(100),
    "CAD Score" NUMERIC(5, 2),
    "TB status" VARCHAR(50),
    "Date of TB Sample Collection (yyyy-mm-dd)" DATE,
    "TB Diagnostic Test Type" VARCHAR(100),
    "Date of TB Diagnostic Result Received (yyyy-mm-dd)" DATE,
    "TB Diagnostic Result" VARCHAR(100),
    "Date of Additional TB Diagnosis Result using XRAY (for client w" DATE,
    "Additional TB Diagnosis Result using XRAY (for client with nega" VARCHAR(100),
    "Date of Start of TB Treatment (yyyy-mm-dd)" DATE,
    "TB Type (new, relapsed etc)" VARCHAR(100),
    "Date of Completion of TB Treatment (yyyy-mm-dd)" DATE,
    "TB Treatment Outcome" VARCHAR(100),

    -- TPT (TB Preventive Therapy) Details
    "Date of TPT Start (yyyy-mm-dd)" DATE,
    "TPT Type" VARCHAR(100),
    "TPT Completion date (yyyy-mm-dd)" DATE,
    "TPT Completion status" VARCHAR(50),
    "Eligibility For TPT" VARCHAR(50),

    -- EAC (Enhanced Adherence Counselling) Details
    "Date of commencement of EAC (yyyy-mm-dd)" DATE,
    "Number of EAC Sessions Completed" INTEGER,
    "Date of last EAC Session Completed" DATE,
    "Date of Extended EAC Completion (yyyy-mm-dd)" DATE,
    "DateOfRepeatViralLoad-Post-EAC-VL-SampleCollected (yyyy-mm-dd)" DATE,
    "Repeat Viral load result (c/ml)- POST EAC" INTEGER,
    "Date of Repeat Viral load result- POST EAC VL" DATE,

    -- DSD (Differentiated Service Delivery) Details
    "Date of Devolvement" DATE,
    "Model Devolved To" VARCHAR(100),
    "Date of current DSD" DATE,
    "Current DSD Model" VARCHAR(100),
    "Current DSD Outlet" VARCHAR(100),
    "Date of Return of DSD Client to Facility (yyyy-mm-dd)" DATE,

    -- Other Screenings/Conditions
    "Screening for Chronic Conditions" VARCHAR(255),
    "Co-morbidities" TEXT, -- Use TEXT for potentially long strings of multiple conditions
    "Date of Cervical Cancer Screening (yyyy-mm-dd)" DATE,
    "Cervical Cancer Screening Type" VARCHAR(100),
    "Cervical Cancer Screening Method" VARCHAR(100),
    "Result of Cervical Cancer Screening" VARCHAR(100),
    "Date of Precancerous Lesions Treatment (yyyy-mm-dd)" DATE,
    "Precancerous Lesions Treatment Methods" VARCHAR(255),

    -- Biometrics and Case Management
    "Date Biometrics Enrolled (yyyy-mm-dd)" DATE,
    "Number of Fingers Captured" INTEGER,
    "Date Biometrics Recapture (yyyy-mm-dd)" DATE,
    "Number of Fingers Recaptured" INTEGER,
    "Case Manager" VARCHAR(255)
);



CREATE TABLE raw.patient_lab_tests (
    -- Administrative and Location
    "Period" VARCHAR(50),
    "Facility Name" VARCHAR(255),
    "State" VARCHAR(100),
    "LGA" VARCHAR(100),
    "DATIM Id" VARCHAR(50),
    "Facility Id" VARCHAR(50),

    -- Patient Identifiers
    "Patient Id" VARCHAR(100) NOT NULL,
    "Hospital Number" VARCHAR(100),

    -- Test Details
    "Test" VARCHAR(255) NOT NULL,
    "Date Ordered (yyyy-mm-dd)" DATE,
    "Indication" VARCHAR(255),
    "Date Sample Collected (yyyy-mm-dd)" DATE,
    "Result" VARCHAR(255),
    "Date Result Received (yyyy-mm-dd)" DATE,

    -- Constraints
    -- Composite primary key using exact column names
    PRIMARY KEY ("Patient Id", "Test", "Date Ordered (yyyy-mm-dd)")
);

ALTER TABLE raw.patient_lab_tests
RENAME COLUMN "Date Result Received  (yyyy-mm-dd)" TO "Date Result Received (yyyy-mm-dd)";

-- SELECT CURRENT_ACCOUNT(); #for profile.yml file

DROP TABLE raw.patient_lab_tests;

SELECT * FROM raw.patient_hiv_monitoring;

SELECT count(*) FROM analytics.new_client_first_vl;

SELECT * FROM analytics.new_client_first_vl; --where vl_sample_count > 1;

CREATE OR REPLACE STAGE 
DROP STAGE healthcare_stage;

PUT C:\Users\DELL\Documents\Data Science tools\learning-dbt\projects\Healthcare Analysis\Data source\laboratory_report.csv @healthcare_stage;

CREATE OR REPLACE TABLE analytics.audit_table(
id int autoincrement start 1 increment 1,
audit_type varchar(50),
created_at timestamp default current_timestamp()
);

SELECT * FROM analytics.audit_table;

SELECT * FROM analytics.new_client_first_vl;

CREATE OR REPLACE TABLE raw.freshness_table(
id int autoincrement start 1 increment 1,
name varchar(50),
created_at timestamp default current_timestamp()
--datediff(min, created_at, current_timestamp()) as minutes_since_insert
);

INSERT INTO raw.freshness_table(name)
VALUES ('Ade'),('Martha');


SELECT *,
datediff(min, created_at, current_timestamp()) as minutes_since_insert
FROM raw.freshness_table

SELECT MAX(created_at)
FROM healthcare_db.raw.freshness_table;


CREATE OR REPLACE STAGE raw.json_data_stage;

CREATE OR REPLACE TABLE raw.health_json_data (
    raw_json VARIANT
);


CREATE OR REPLACE FILE FORMAT raw.json_format
    TYPE = JSON
    STRIP_OUTER_ARRAY = TRUE
    ALLOW_DUPLICATE = FALSE; 

COPY INTO raw.health_json_data
FROM @raw.json_data_stage/health.json
FILE_FORMAT = json_format

SELECT * FROM analytics.stg_json_dataset;



select * from raw.HEALTH_JSON_DATA,
lateral flatten(input=>health_data) json

DESCRIBE TABLE raw.health_json_data;

ALTER TABLE raw.health_json_data
RENAME COLUMN raw_json TO health_data;

select *


from healthcare_db.raw.health_json_data 



select *


from healthcare_db.raw.health_json_data,
lateral flatten(input=>health_data) array_element

select health_data,

health_data:disease::varchar as "disease",

health_data:increase::varchar as "increase",

health_data:year::varchar as "year",

health_data:population::varchar as "population",

health_data:number::varchar as "number",

health_data:loc::varchar as "loc"


from healthcare_db.raw.health_json_data


-- Creating a production db
CREATE OR REPLACE DATABASE healthcheck_db;
USE DATABASE healthcheck_db;

CREATE OR REPLACE SCHEMA analytics;

CREATE OR REPLACE SCHEMA raw;

CREATE OR REPLACE TABLE healthcheck_db.raw.patient_hiv_monitoring (
    -- Administrative and Location
    "Period" VARCHAR(50),
    "State" VARCHAR(100),
    "L.G.A" VARCHAR(100),
    "LGA Of Residence" VARCHAR(100),
    "Facility Name" VARCHAR(255),
    "Datim Id" VARCHAR(50),

    -- Patient Identifiers
    "Patient ID" VARCHAR(100) NOT NULL PRIMARY KEY, -- Assuming Patient ID is the primary key
    "NDR Patient Identifier" VARCHAR(100),
    "Hospital Number" VARCHAR(100),
    "Unique Id" VARCHAR(100),
    "Household Unique No" VARCHAR(100),
    "OVC Unique ID" VARCHAR(100),

    -- Demographics and Core Clinical
    "Sex" VARCHAR(50),
    "Target group" VARCHAR(100),
    "Current Weight (kg)" NUMERIC(5, 2), -- Weight often needs decimals
    "Pregnancy Status" VARCHAR(50),
    "Date Of Birth (yyyy-mm-dd)" DATE,
    "Age" INTEGER,
    "Care Entry Point" VARCHAR(255),
    "Date of Registration" DATE,
    "Enrollment Date (yyyy-mm-dd)" DATE,

    -- ART Details
    "ART Start Date (yyyy-mm-dd)" DATE,
    "Last Pickup Date (yyyy-mm-dd)" DATE,
    "Months of ARV Refill" INTEGER,
    "Regimen Line at ART Start" VARCHAR(100),
    "Regimen at ART Start" VARCHAR(255),
    "Date of Start of Current ART Regimen" DATE,
    "Current Regimen Line" VARCHAR(100),
    "Current ART Regimen" VARCHAR(255),

    -- Clinical Staging and CD4
    "Clinical Staging at Last Visit" VARCHAR(100),
    "Date of Last CD4 Count" DATE,
    "Last CD4 Count" INTEGER,
    "Cleaned Last CD4 Count" INTEGER,

    -- Viral Load (VL) Details
    "Date of Viral Load Sample Collection (yyyy-mm-dd)" DATE,
    "Date of Current ViralLoad Result Sample (yyyy-mm-dd)" DATE,
    "Current Viral Load (c/ml)" INTEGER,
    "Cleaned Current Viral Load (c/ml)" INTEGER,
    "Date of Current Viral Load (yyyy-mm-dd)" DATE,
    "Viral Load Indication" VARCHAR(255),
    "Viral Load Eligibility Status" VARCHAR(100),
    "Date of Viral Load Eligibility Status" DATE,

    -- ART Status and Verification
    "Current ART Status" VARCHAR(100),
    "Date of Current ART Status" DATE,
    "Client Verification Outcome" VARCHAR(100),
    "Client Verification Status" VARCHAR(100),
    "Cause of Death" VARCHAR(255),
    "Cleaned Cause of Death" VARCHAR(255),
    "VA Cause of Death" VARCHAR(255),
    "Previous ART Status" VARCHAR(100),
    "Confirmed Date of Previous ART Status" DATE,
    "ART Enrollment Setting" VARCHAR(100),

    -- TB Details
    "Date of TB Screening (yyyy-mm-dd)" DATE,
    "TB Screening Type" VARCHAR(100),
    "CAD Score" NUMERIC(5, 2),
    "TB status" VARCHAR(50),
    "Date of TB Sample Collection (yyyy-mm-dd)" DATE,
    "TB Diagnostic Test Type" VARCHAR(100),
    "Date of TB Diagnostic Result Received (yyyy-mm-dd)" DATE,
    "TB Diagnostic Result" VARCHAR(100),
    "Date of Additional TB Diagnosis Result using XRAY (for client w" DATE,
    "Additional TB Diagnosis Result using XRAY (for client with nega" VARCHAR(100),
    "Date of Start of TB Treatment (yyyy-mm-dd)" DATE,
    "TB Type (new, relapsed etc)" VARCHAR(100),
    "Date of Completion of TB Treatment (yyyy-mm-dd)" DATE,
    "TB Treatment Outcome" VARCHAR(100),

    -- TPT (TB Preventive Therapy) Details
    "Date of TPT Start (yyyy-mm-dd)" DATE,
    "TPT Type" VARCHAR(100),
    "TPT Completion date (yyyy-mm-dd)" DATE,
    "TPT Completion status" VARCHAR(50),
    "Eligibility For TPT" VARCHAR(50),

    -- EAC (Enhanced Adherence Counselling) Details
    "Date of commencement of EAC (yyyy-mm-dd)" DATE,
    "Number of EAC Sessions Completed" INTEGER,
    "Date of last EAC Session Completed" DATE,
    "Date of Extended EAC Completion (yyyy-mm-dd)" DATE,
    "DateOfRepeatViralLoad-Post-EAC-VL-SampleCollected (yyyy-mm-dd)" DATE,
    "Repeat Viral load result (c/ml)- POST EAC" INTEGER,
    "Date of Repeat Viral load result- POST EAC VL" DATE,

    -- DSD (Differentiated Service Delivery) Details
    "Date of Devolvement" DATE,
    "Model Devolved To" VARCHAR(100),
    "Date of current DSD" DATE,
    "Current DSD Model" VARCHAR(100),
    "Current DSD Outlet" VARCHAR(100),
    "Date of Return of DSD Client to Facility (yyyy-mm-dd)" DATE,

    -- Other Screenings/Conditions
    "Screening for Chronic Conditions" VARCHAR(255),
    "Co-morbidities" TEXT, -- Use TEXT for potentially long strings of multiple conditions
    "Date of Cervical Cancer Screening (yyyy-mm-dd)" DATE,
    "Cervical Cancer Screening Type" VARCHAR(100),
    "Cervical Cancer Screening Method" VARCHAR(100),
    "Result of Cervical Cancer Screening" VARCHAR(100),
    "Date of Precancerous Lesions Treatment (yyyy-mm-dd)" DATE,
    "Precancerous Lesions Treatment Methods" VARCHAR(255),

    -- Biometrics and Case Management
    "Date Biometrics Enrolled (yyyy-mm-dd)" DATE,
    "Number of Fingers Captured" INTEGER,
    "Date Biometrics Recapture (yyyy-mm-dd)" DATE,
    "Number of Fingers Recaptured" INTEGER,
    "Case Manager" VARCHAR(255)
);

select * from healthcheck_db.raw.patient_hiv_monitoring;
select * from healthcheck_db.analytics.stg_patient_hiv_monitoring;



select * from healthcare_db.analytics.stg_patient_hiv_monitoring;

select * from healthcare_db.snapshots.all_client_snapshot where dbt_valid_to is not null;

UPDATE raw.patient_hiv_monitoring
SET "Current ART Status" = '2025-01-01'
WHERE "Patient ID" = '84e16157-1731-4c75-8e0e-c2eb84c267e2';



DROP TABLE healthcare_db.linelist.incremental;

select * from healthcare_db.analytics.stg_patient_lab_tests where test = 'Viral Load';

CREATE TABLE Viral_test(
id integer autoincrement,
Test varchar(50),
Test_Date Date
);

INSERT INTO VIRAL_TEST(id, Test, Test_Date)
VALUES (1, 'viral load', '2024-09-01'),(2, 'viral load', '2024-09-02'),(3, 'Gene Xpert', '2024-09-02'),(4, 'viral load', '2024-09-02'),
        (5, 'viral load', '2024-09-03')

select * from test
viral_test;

INSERT INTO VIRAL_TEST(id, Test, Test_Date)
VALUES (10, 'TB', '2024-09-06')

select * from  healthcare_db.linelist.incremental;
drop table  healthcare_db.linelist.incremental;

alter table healthcare_db.raw.viral_test
add result_date date;
