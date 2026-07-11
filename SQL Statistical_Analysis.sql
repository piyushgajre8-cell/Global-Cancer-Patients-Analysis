-- Q11. Rank Patients by Treatment Cost Within Each Cancer Type
SELECT patient_id,
cancer_type,
treatment_cost_usd,
RANK() OVER (
PARTITION BY cancer_type
ORDER BY treatment_cost_usd DESC
) AS treatment_rank
FROM cancer_patients;

-- Q12. Top 5 Most Expensive Treatments
SELECT patient_id,
cancer_type,
treatment_cost_usd
FROM cancer_patients
ORDER BY treatment_cost_usd DESC
LIMIT 5;

-- Q13. Patients Above Average Severity Score
SELECT patient_id,
cancer_type,
target_severity_score
FROM cancer_patients
WHERE target_severity_score >
(
SELECT AVG(target_severity_score)
FROM cancer_patients
);

-- Q14. Country-wise Average Treatment Cost
SELECT country_region,
ROUND(AVG(treatment_cost_usd),2) AS avg_cost
FROM cancer_patients
GROUP BY country_region
ORDER BY avg_cost DESC;

-- Q15. High-Risk Patients
SELECT patient_id,
cancer_type,
genetic_rsk
FROM cancer_patients
WHERE genetic_rsk >= 8
ORDER BY genetic_rsk DESC;

-- Q16. Smoking Level Analysis
SELECT cancer_type,
ROUND(AVG(smoking),2) AS avg_smoking
FROM cancer_patients
GROUP BY cancer_type
ORDER BY avg_smoking DESC;

-- Q17. Air Pollution Analysis
SELECT cancer_type,
ROUND(AVG(air_pollution),2) AS avg_air_pollution
FROM cancer_patients
GROUP BY cancer_type
ORDER BY avg_air_pollution DESC;

-- Q18. Obesity Level Analysis
SELECT cancer_type,
ROUND(AVG(obesity_level),2) AS avg_obesity
FROM cancer_patients
GROUP BY cancer_type
ORDER BY avg_obesity DESC;

-- Q19. Average Genetic Risk by Cancer Stage
SELECT cancer_stage,
ROUND(AVG(genetic_rsk),2) AS avg_genetic_rsk
FROM cancer_patients
GROUP BY cancer_stage
ORDER BY avg_genetic_rsk DESC;

-- Q20. Patients with Highest Severity Score
SELECT patient_id,
cancer_type,
target_severity_score
FROM cancer_patients
ORDER BY target_severity_score DESC
LIMIT 10;