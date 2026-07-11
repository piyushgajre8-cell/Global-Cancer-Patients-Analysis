DROP TABLE IF EXISTS cancer_patients;

CREATE TABLE cancer_patients (
    Patient_ID VARCHAR(20),
    Age INT,
    Gender VARCHAR(20),
    Country_Region VARCHAR(50),
    Year INT,
    Genetic_Risk DECIMAL(5,2),
    Air_Pollution DECIMAL(5,2),
    Alcohol_Use DECIMAL(5,2),
    Smoking DECIMAL(5,2),
    Obesity_Level DECIMAL(5,2),
    Cancer_Type VARCHAR(50),
    Cancer_Stage VARCHAR(20),
    Treatment_Cost_USD DECIMAL(12,2),
    Survival_Years DECIMAL(5,2),
    Target_Severity_Score DECIMAL(5,2)
);

select count(*)
from cancer_patients;