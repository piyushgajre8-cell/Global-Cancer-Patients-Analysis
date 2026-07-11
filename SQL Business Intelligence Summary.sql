-- Q31. Create a View for High-Risk Patients
CREATE OR REPLACE VIEW high_rsk_patients AS
SELECT patient_id,
age,
gender,
cancer_type,
genetic_rsk,
target_severity_score
FROM cancer_patients
WHERE genetic_rsk >= 8;

SELECT *
FROM high_rsk_patients;

-- Q32. Categorize Patients Based on Age
SELECT patient_id,
age,
CASE
WHEN age < 30 THEN 'Young'
WHEN age BETWEEN 30 AND 50 THEN 'Middle Age'
ELSE 'Senior'
END AS age_group
FROM cancer_patients;

-- Q33. Row Number Based on Treatment Cost
SELECT patient_id,
cancer_type,
treatment_cost_usd,
ROW_NUMBER() OVER(
ORDER BY treatment_cost_usd DESC
) AS row_num
FROM cancer_patients;

-- Q34. Dense Rank by Severity Score
SELECT patient_id,
cancer_type,
target_severity_score,
DENSE_RANK() OVER(
ORDER BY target_severity_score DESC
) AS severity_rank
FROM cancer_patients;

-- Q35. Common Table Expression (CTE)
WITH avg_cost AS
(
SELECT AVG(treatment_cost_usd) AS average_cost
FROM cancer_patients
)
SELECT patient_id,
cancer_type,
treatment_cost_usd
FROM cancer_patients,
avg_cost
WHERE treatment_cost_usd > average_cost;

-- Q36. Top 5 Highest Severity Patients
SELECT patient_id,
cancer_type,
target_severity_score
FROM cancer_patients
ORDER BY target_severity_score DESC
LIMIT 5;

-- Q37. Lowest Survival Patients
SELECT patient_id,
cancer_stage,
survival_years
FROM cancer_patients
ORDER BY survival_years ASC
LIMIT 10;

-- Q38. Average Treatment Cost by Gender
SELECT gender,
ROUND(AVG(treatment_cost_usd),2) AS average_cost
FROM cancer_patients
GROUP BY gender
ORDER BY average_cost DESC;

-- Q39. Cancer Stage Distribution
SELECT cancer_stage,
COUNT(*) AS total_patients
FROM cancer_patients
GROUP BY cancer_stage
ORDER BY total_patients DESC;

-- Q40. Final Dataset Summary
SELECT
COUNT(*) AS total_patients,
ROUND(AVG(age),2) AS average_age,
ROUND(AVG(treatment_cost_usd),2) AS average_survival_years,
ROUND(AVG(survival_years),2) AS average_survival_years,
ROUND(AVG(target_severity_score),2) AS average_severity_score
FROM cancer_patients;