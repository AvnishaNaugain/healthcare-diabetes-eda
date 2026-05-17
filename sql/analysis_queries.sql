USE HealthcareEDA;

SELECT COUNT(*) AS TotalRows 
FROM diabetes_cleaned;

-- Query 1: Overall Dataset Summary
SELECT 
    COUNT(*) AS TotalPatients,
    SUM(CASE WHEN Outcome = 1 THEN 1 ELSE 0 END) AS DiabeticPatients,
    SUM(CASE WHEN Outcome = 0 THEN 1 ELSE 0 END) AS NonDiabeticPatients,
    ROUND(AVG(CAST(Outcome AS FLOAT)) * 100, 2) AS DiabetesPercentage
FROM diabetes_cleaned;

-- Query 2: Average feature values by Outcome
SELECT 
    Outcome,
    ROUND(AVG(Glucose), 2) AS AvgGlucose,
    ROUND(AVG(BMI), 2) AS AvgBMI,
    ROUND(AVG(Age), 2) AS AvgAge,
    ROUND(AVG(BloodPressure), 2) AS AvgBloodPressure,
    ROUND(AVG(Insulin), 2) AS AvgInsulin,
    ROUND(AVG(Pregnancies), 2) AS AvgPregnancies
FROM diabetes_cleaned
GROUP BY Outcome
ORDER BY Outcome;

-- Query 3: Diabetes rate by Age Group
SELECT 
    CASE 
        WHEN Age BETWEEN 21 AND 30 THEN '21-30'
        WHEN Age BETWEEN 31 AND 40 THEN '31-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        WHEN Age BETWEEN 51 AND 60 THEN '51-60'
        ELSE '60+' 
    END AS AgeGroup,
    COUNT(*) AS TotalPatients,
    SUM(CASE WHEN Outcome = 1 THEN 1 ELSE 0 END) AS DiabeticCount,
    ROUND(AVG(CAST(Outcome AS FLOAT)) * 100, 2) AS DiabetesRate
FROM diabetes_cleaned
GROUP BY 
    CASE 
        WHEN Age BETWEEN 21 AND 30 THEN '21-30'
        WHEN Age BETWEEN 31 AND 40 THEN '31-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        WHEN Age BETWEEN 51 AND 60 THEN '51-60'
        ELSE '60+' 
    END
ORDER BY AgeGroup;

-- Query 4: Diabetes rate by Glucose category
SELECT 
    CASE 
        WHEN Glucose < 100 THEN 'Normal (< 100)'
        WHEN Glucose BETWEEN 100 AND 125 THEN 'Pre-Diabetic (100-125)'
        WHEN Glucose > 125 THEN 'High (> 125)'
    END AS GlucoseCategory,
    COUNT(*) AS TotalPatients,
    SUM(CASE WHEN Outcome = 1 THEN 1 ELSE 0 END) AS DiabeticCount,
    ROUND(AVG(CAST(Outcome AS FLOAT)) * 100, 2) AS DiabetesRate
FROM diabetes_cleaned
GROUP BY 
    CASE 
        WHEN Glucose < 100 THEN 'Normal (< 100)'
        WHEN Glucose BETWEEN 100 AND 125 THEN 'Pre-Diabetic (100-125)'
        WHEN Glucose > 125 THEN 'High (> 125)'
    END
ORDER BY DiabetesRate;

-- Query 5: Diabetes rate by BMI category
SELECT 
    CASE 
        WHEN BMI < 18.5 THEN 'Underweight (< 18.5)'
        WHEN BMI BETWEEN 18.5 AND 24.9 THEN 'Normal (18.5-24.9)'
        WHEN BMI BETWEEN 25 AND 29.9 THEN 'Overweight (25-29.9)'
        WHEN BMI >= 30 THEN 'Obese (>= 30)'
    END AS BMICategory,
    COUNT(*) AS TotalPatients,
    SUM(CASE WHEN Outcome = 1 THEN 1 ELSE 0 END) AS DiabeticCount,
    ROUND(AVG(CAST(Outcome AS FLOAT)) * 100, 2) AS DiabetesRate
FROM diabetes_cleaned
GROUP BY 
    CASE 
        WHEN BMI < 18.5 THEN 'Underweight (< 18.5)'
        WHEN BMI BETWEEN 18.5 AND 24.9 THEN 'Normal (18.5-24.9)'
        WHEN BMI BETWEEN 25 AND 29.9 THEN 'Overweight (25-29.9)'
        WHEN BMI >= 30 THEN 'Obese (>= 30)'
    END
ORDER BY DiabetesRate;

-- Query 6: High risk patients (High Glucose + Obese + Age > 40)
SELECT 
    COUNT(*) AS HighRiskPatients,
    SUM(CASE WHEN Outcome = 1 THEN 1 ELSE 0 END) AS ConfirmedDiabetic,
    ROUND(AVG(CAST(Outcome AS FLOAT)) * 100, 2) AS DiabetesRate,
    ROUND(AVG(Glucose), 2) AS AvgGlucose,
    ROUND(AVG(BMI), 2) AS AvgBMI,
    ROUND(AVG(Age), 2) AS AvgAge
FROM diabetes_cleaned
WHERE Glucose > 125 
    AND BMI >= 30 
    AND Age > 40;