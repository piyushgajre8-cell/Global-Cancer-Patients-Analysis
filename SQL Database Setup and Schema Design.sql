-- Q1 Total Patients
SELECT COUNT(*) AS total_patients
FROM cancer_patients;

-- Q2 Average Age
SELECT ROUND(AVG(age),2) AS average_age
FROM cancer_patients;

-- Q3 Gender Distribution
SELECT gender,
COUNT(*) AS total_patients
FROM cancer_patients
GROUP BY gender;

-- Q4 Cancer Type Distribution
SELECT cancer_type,
COUNT(*) AS total_cases
FROM cancer_patients
GROUP BY cancer_type
ORDER BY total_cases DESC;

-- Q5 Patient Count by Year
SELECT year,
COUNT(*) AS total_patients
FROM cancer_patients
GROUP BY year
ORDER BY year;

-- Q6 Top Countries by Patient Count
SELECT country_region,
COUNT(*) AS total_patients
FROM cancer_patients
GROUP BY country_region
ORDER BY total_patients DESC;


-- Q7 Average Treatment Cost by Cancer Type
SELECT cancer_type,
ROUND(AVG(treatment_cost_usd),2) AS avg_cost
FROM cancer_patients
GROUP BY cancer_type
ORDER BY avg_cost DESC;

-- Q8 Average Survival Years by Cancer Stage
SELECT cancer_stage,
ROUND(AVG(survival_years),2) AS avg_survival
FROM cancer_patients
GROUP BY cancer_stage
ORDER BY avg_survival DESC;

-- Q9 Highest Treatment Cost Patient
SELECT *
FROM cancer_patients
ORDER BY treatment_cost_usd DESC
LIMIT 1;

-- Q10 Average Severity Score by Cancer Type
SELECT cancer_type,
ROUND(AVG(target_severity_score),2) AS avg_severity
FROM cancer_patients
GROUP BY cancer_type
ORDER BY avg_severity DESC;