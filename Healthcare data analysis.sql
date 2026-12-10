--- 1.Creating the database
CREATE DATABASE Healthcare;
use Healthcare;
-- 2.Checking the first 5 records
SELECT TOP 5 *
FROM HealthcareData;
-- 3. Count the total records
SELECT COUNT(*) AS Total_Records
FROM HealthcareData;

-- 4.Patient count by gender
SELECT Gender,
    COUNT(*) AS Patient_Count
FROM HealthcareData
GROUP BY Gender
ORDER BY Patient_Count DESC;
-- 5.Patient count by medical condition
SELECT Medical_Condition,
    COUNT(*) AS Patient_Count
FROM HealthcareData
GROUP BY Medical_Condition
ORDER BY Patient_Count DESC;
-- 6.Average billing amount by medical condition
SELECT Medical_Condition,
    COUNT(*) AS Patient_Count,
    AVG(Billing_Amount) AS Average_Billing,
    SUM(Billing_Amount) AS Total_Billing
FROM HealthcareData
GROUP BY Medical_Condition
ORDER BY Average_Billing DESC;
--- 7.Patient admissions by month and year
SELECT
    YEAR(Date_of_Admission) AS Admission_Year,
    MONTH(Date_of_Admission) AS Admission_Month,
    COUNT(*) AS Total_Admissions
FROM dbo.HealthcareData
GROUP BY
    YEAR(Date_of_Admission),
    MONTH(Date_of_Admission)
ORDER BY
    Admission_Year,
    Admission_Month;
    ---- 8.Average Length of Hospital Stay by Medical Condition
SELECT Medical_Condition,
    COUNT(*) AS Total_Patients,
    AVG(
        CAST(
            DATEDIFF(
                DAY,
                Date_of_Admission,
                Discharge_Date
            ) AS DECIMAL(10,2))
    ) AS Average_Stay_Days,
    MIN(
        DATEDIFF(
            DAY,
            Date_of_Admission,
            Discharge_Date)
    ) AS Minimum_Stay_Days,
    MAX(
        DATEDIFF(
            DAY,
            Date_of_Admission,
            Discharge_Date)
    ) AS Maximum_Stay_Days
FROM HealthcareData
WHERE
    Date_of_Admission IS NOT NULL
    AND Discharge_Date IS NOT NULL
    AND Discharge_Date >= Date_of_Admission
GROUP BY Medical_Condition
ORDER BY Average_Stay_Days DESC;
---9. Patient Admissions by Medical Condition

SELECT Medical_Condition,
    COUNT(*) AS Total_Admissions
FROM healthcaredata
GROUP BY Medical_Condition
ORDER BY Total_Admissions DESC;
-- 10. Patient Admissions by Admission Type
SELECT
    Admission_Type,
    COUNT(*) AS Total_Admissions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM HealthcareData),
        2
    ) AS Admission_Percentage
FROM HealthcareData
GROUP BY Admission_Type
ORDER BY Total_Admissions DESC;
-- 11. Patient Admissions by Insurance Provider
SELECT
    Insurance_Provider,
    COUNT(*) AS Total_Patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM HealthcareData),
        2
    ) AS Patient_Percentage
FROM HealthcareData
GROUP BY Insurance_Provider
ORDER BY Total_Patients DESC;
-- 12. Average Billing Amount by Insurance Provider
SELECT
    Insurance_Provider,
    COUNT(*) AS Total_Patients,
    ROUND(AVG(Billing_Amount), 2) AS Average_Billing,
    ROUND(SUM(Billing_Amount), 2) AS Total_Billing
FROM HealthcareData
GROUP BY Insurance_Provider
ORDER BY Average_Billing DESC;
-- 13. Patient Admissions by Hospital
SELECT Hospital,COUNT(*) AS Total_Admissions
FROM HealthcareData
GROUP BY Hospital
ORDER BY Total_Admissions DESC;
-- 14. Average Billing Amount by Hospital
SELECT Hospital,COUNT(*) AS Total_Patients,
    ROUND(AVG(Billing_Amount), 2) AS Average_Billing,
    ROUND(SUM(Billing_Amount), 2) AS Total_Billing
FROM HealthcareData
GROUP BY Hospital
ORDER BY Average_Billing DESC;
-- 15. Patient Admissions by Blood Type
SELECT Blood_Type,
    COUNT(*) AS Total_Patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM HealthcareData),2
    ) AS Patient_Percentage
FROM HealthcareData
GROUP BY Blood_Type
ORDER BY Total_Patients DESC;
-- 16. Patient Admissions by Age Group
SELECT CASE
        WHEN Age BETWEEN 0 AND 17 THEN '0-17 (Children)'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35 (Young Adults)'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50 (Adults)'
        WHEN Age BETWEEN 51 AND 65 THEN '51-65 (Older Adults)'
        WHEN Age > 65 THEN '66+ (Seniors)'
        ELSE 'Unknown'
    END AS Age_Group,
    COUNT(*) AS Total_Patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM HealthcareData),
        2
    ) AS Patient_Percentage
FROM HealthcareData
GROUP BY
    CASE
        WHEN Age BETWEEN 0 AND 17 THEN '0-17 (Children)'
        WHEN Age BETWEEN 18 AND 35 THEN '18-35 (Young Adults)'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50 (Adults)'
        WHEN Age BETWEEN 51 AND 65 THEN '51-65 (Older Adults)'
        WHEN Age > 65 THEN '66+ (Seniors)'
        ELSE 'Unknown'
    END
ORDER BY MIN(Age);
-- 17. Patient Admissions by Gender and Medical Condition
SELECT
    Gender,
    Medical_Condition,
    COUNT(*) AS Total_Admissions
FROM HealthcareData
GROUP BY
    Gender,
    Medical_Condition
ORDER BY
    Medical_Condition,
    Total_Admissions DESC;
---Average Length of Hospital Stay by Gender
SELECT
    Gender,
    COUNT(*) AS Total_Patients,
    CAST(
        AVG(
            CAST(
                DATEDIFF(
                    DAY,
                    Date_of_Admission,
                    Discharge_Date
                ) AS DECIMAL(10,2)
            )
        ) AS DECIMAL(10,2)
    ) AS Average_Stay_Days,
    MIN(
        DATEDIFF(
            DAY,
            Date_of_Admission,
            Discharge_Date
        )
    ) AS Minimum_Stay_Days,
    MAX(
        DATEDIFF(
            DAY,
            Date_of_Admission,
            Discharge_Date
        )
    ) AS Maximum_Stay_Days
FROM HealthcareData
WHERE
    Gender IS NOT NULL
    AND Date_of_Admission IS NOT NULL
    AND Discharge_Date IS NOT NULL
    AND Discharge_Date >= Date_of_Admission
GROUP BY Gender
ORDER BY Average_Stay_Days DESC;
-- 19. Average Billing Amount by Gender
SELECT
    Gender,
    COUNT(*) AS Total_Patients,
    ROUND(AVG(Billing_Amount), 2) AS Average_Billing,
    ROUND(SUM(Billing_Amount), 2) AS Total_Billing,
    ROUND(MIN(Billing_Amount), 2) AS Minimum_Billing,
    ROUND(MAX(Billing_Amount), 2) AS Maximum_Billing
FROM HealthcareData
WHERE
    Gender IS NOT NULL
    AND Billing_Amount IS NOT NULL
GROUP BY Gender
ORDER BY Average_Billing DESC;
-- 20. Patient Admissions by Medication
SELECT
    Medication,
    COUNT(*) AS Total_Patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM HealthcareData),
        2
    ) AS Patient_Percentage
FROM HealthcareData
WHERE Medication IS NOT NULL
GROUP BY Medication
ORDER BY Total_Patients DESC;
--- 21. Patient Admissions by Test Results
SELECT
    Test_Results,
    COUNT(*) AS Total_Patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM HealthcareData
         WHERE Test_Results IS NOT NULL),
        2
    ) AS Patient_Percentage
FROM HealthcareData
WHERE Test_Results IS NOT NULL
GROUP BY Test_Results
ORDER BY Total_Patients DESC;
-- 22. Average Length of Hospital Stay by Admission Type
SELECT
    Admission_Type,
    COUNT(*) AS Total_Patients,
    CAST(
        AVG(
            CAST(
                DATEDIFF(
                    DAY,
                    Date_of_Admission,
                    Discharge_Date
                ) AS DECIMAL(10,2)
            )
        ) AS DECIMAL(10,2)
    ) AS Average_Stay_Days,
    MIN(
        DATEDIFF(
            DAY,
            Date_of_Admission,
            Discharge_Date
        )
    ) AS Minimum_Stay_Days,
    MAX(
        DATEDIFF(
            DAY,
            Date_of_Admission,
            Discharge_Date
        )
    ) AS Maximum_Stay_Days
FROM HealthcareData
WHERE
    Admission_Type IS NOT NULL
    AND Date_of_Admission IS NOT NULL
    AND Discharge_Date IS NOT NULL
    AND Discharge_Date >= Date_of_Admission
GROUP BY Admission_Type
ORDER BY Average_Stay_Days DESC;
-- 23. Average Billing Amount by Admission Type
SELECT
    Admission_Type,
    COUNT(*) AS Total_Patients,
    ROUND(AVG(Billing_Amount), 2) AS Average_Billing,
    ROUND(SUM(Billing_Amount), 2) AS Total_Billing,
    ROUND(MIN(Billing_Amount), 2) AS Minimum_Billing,
    ROUND(MAX(Billing_Amount), 2) AS Maximum_Billing
FROM HealthcareData
WHERE
    Admission_Type IS NOT NULL
    AND Billing_Amount IS NOT NULL
GROUP BY Admission_Type
ORDER BY Average_Billing DESC;
-- 24. Patient Admissions by Hospital
SELECT
    Hospital,
    COUNT(*) AS Total_Admissions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM HealthcareData
         WHERE Hospital IS NOT NULL),
        2
    ) AS Admission_Percentage
FROM HealthcareData
WHERE Hospital IS NOT NULL
GROUP BY Hospital
ORDER BY Total_Admissions DESC;
-- 25. Average Length of Hospital Stay by Hospital
SELECT
    Hospital,
    COUNT(*) AS Total_Patients,
    CAST(
        AVG(
            CAST(
                DATEDIFF(
                    DAY,
                    Date_of_Admission,
                    Discharge_Date
                ) AS DECIMAL(10,2)
            )
        ) AS DECIMAL(10,2)
    ) AS Average_Stay_Days,
    MIN(
        DATEDIFF(
            DAY,
            Date_of_Admission,
            Discharge_Date
        )
    ) AS Minimum_Stay_Days,
    MAX(
        DATEDIFF(
            DAY,
            Date_of_Admission,
            Discharge_Date
        )
    ) AS Maximum_Stay_Days
FROM HealthcareData
WHERE
    Hospital IS NOT NULL
    AND Date_of_Admission IS NOT NULL
    AND Discharge_Date IS NOT NULL
    AND Discharge_Date >= Date_of_Admission
GROUP BY Hospital
ORDER BY Average_Stay_Days DESC;
-- 26. Top 10 Hospitals by Total Billing Amount
SELECT TOP 10
    Hospital,
    COUNT(*) AS Total_Patients,
    ROUND(SUM(Billing_Amount), 2) AS Total_Billing,
    ROUND(AVG(Billing_Amount), 2) AS Average_Billing
FROM HealthcareData
WHERE
    Hospital IS NOT NULL
    AND Billing_Amount IS NOT NULL
GROUP BY Hospital
ORDER BY SUM(Billing_Amount) DESC;
-- 27. Bottom 10 Hospitals by Total Billing Amount
SELECT TOP 10
    Hospital,
    COUNT(*) AS Total_Patients,
    ROUND(SUM(Billing_Amount), 2) AS Total_Billing,
    ROUND(AVG(Billing_Amount), 2) AS Average_Billing
FROM HealthcareData
WHERE
    Hospital IS NOT NULL
    AND Billing_Amount IS NOT NULL
GROUP BY Hospital
ORDER BY SUM(Billing_Amount) ASC;
-- 28. Top 10 Hospitals by Number of Patient Admissions
SELECT TOP 10
    Hospital,
    COUNT(*) AS Total_Admissions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM HealthcareData
         WHERE Hospital IS NOT NULL),
        2
    ) AS Admission_Percentage,
    ROUND(AVG(Billing_Amount), 2) AS Average_Billing
FROM HealthcareData
WHERE Hospital IS NOT NULL
GROUP BY Hospital
ORDER BY Total_Admissions DESC;
-- 29. Bottom 10 Hospitals by Number of Patient Admissions
SELECT TOP 10
    Hospital,
    COUNT(*) AS Total_Admissions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM HealthcareData
         WHERE Hospital IS NOT NULL),
        2
    ) AS Admission_Percentage,
    ROUND(AVG(Billing_Amount), 2) AS Average_Billing
FROM HealthcareData
WHERE Hospital IS NOT NULL
GROUP BY Hospital
ORDER BY Total_Admissions ASC;
-- 30. Monthly Patient Admission Trends
SELECT
    YEAR(Date_of_Admission) AS Admission_Year,
    MONTH(Date_of_Admission) AS Admission_Month,
    DATENAME(MONTH, Date_of_Admission) AS Month_Name,
    COUNT(*) AS Total_Admissions
FROM HealthcareData
WHERE Date_of_Admission IS NOT NULL
GROUP BY
    YEAR(Date_of_Admission),
    MONTH(Date_of_Admission),
    DATENAME(MONTH, Date_of_Admission)
ORDER BY
    Admission_Year,
    Admission_Month;
    ---31 Yearly Patient Admission Trends
    SELECT
    YEAR(Date_of_Admission) AS Admission_Year,
    COUNT(*) AS Total_Admissions
FROM Healthcaredata
WHERE Date_of_Admission IS NOT NULL
GROUP BY YEAR(Date_of_Admission)
ORDER BY Admission_Year;













