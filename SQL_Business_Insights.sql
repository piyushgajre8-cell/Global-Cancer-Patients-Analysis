-- Q21. Which Cancer Type Has the Highest Average Treatment Cost?
SELECT cancer_type,
ROUND(AVG(treatment_cost_usd),2) AS average_treatment_cost
FROM cancer_patients
GROUP BY cancer_type
ORDER BY average_treatment_cost DESC;

-- Q22. Which Cancer Type Has the Highest Average Treatment Cos
SELECT country_region,
ROUND(AVG(treatment_cost_usd),2) AS average_treatment_cost
FROM cancer_patients
GROUP BY country_region
ORDER BY average_treatment_cost DESC;

-- Q23. Which Cancer Stage Highest Average Severity Score?
SELECT cancer_stage,
ROUND(AVG(target_severity_score),2) AS average_severity_score
FROM cancer_patients
GROUP BY cancer_stage
ORDER BY average_severity_score DESC;

-- Q24. Which Cancer Stage Has the Lowest Survival Years?
SELECT cancer_stage,
ROUND(AVG(survival_years),2) AS average_survival_years
FROM cancer_patients
GROUP BY cancer_stage
ORDER BY average_survival_years ASC;

-- Q25. Which Gender Has the Highest Average Treatment Cost?
SELECT gender,
ROUND(AVG(treatment_cost_usd),2) AS average_treatment_cost
FROM cancer_patients
GROUP BY gender
ORDER BY average_treatment_cost DESC;

-- Q26. Which Year Recorded the Highest Number of Patients?
SELECT year,
COUNT(*) AS total_patients
FROM cancer_patients
GROUP BY year
ORDER BY total_patients DESC;

-- Q27. Which Cancer Type Has the highest Average Genetic Risk?
SELECT cancer_type,
ROUND(AVG(genetic_rsk),2) AS average_genetic_rsk
FROM cancer_patients
GROUP BY cancer_type
ORDER BY average_genetic_rsk DESC;

-- Q28. Which Country Has the Highest Average Survival Years?
SELECT country_region,
ROUND(AVG(survival_years),2) AS average_survival_years
FROM cancer_patients
GROUP BY country_region
ORDER BY average_survival_years DESC;

-- Q29. Which Cancer Type Has the Highest Average Smoking Level?
SELECT cancer_type,
ROUND(AVG(smoking),2) AS average_smoking_level
FROM cancer_patients
GROUP BY cancer_type
ORDER BY average_smoking_level DESC;

-- Q30. Which Cancer Type Has the Highest Average Air Pollution Exposure?
SELECT cancer_type,
ROUND(AVG(air_pollution),2) As average_air_pollution
FROM cancer_patients
GROUP BY cancer_type
ORDER BY average_air_pollution DESC;