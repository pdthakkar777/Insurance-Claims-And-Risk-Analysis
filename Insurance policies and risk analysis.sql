USE [Insurance risk and claims ];

-- Checking total records 
SELECT 
	COUNT(*) 
FROM 
	dbo.[Insurance_policies ]; -- 37542 records 

-- DATA CLEANING 
-- FINDIND DUPLICATE RECORDS 
SELECT *
FROM 
(SELECT 
	ID,BirthDate,Car_Color,Car_Make,Car_Use,Car_Year,
	Coverage_Zone,Education,Gender,Marital_Status,Parent,
	Claim_Amount,Claim_Freq,Household_Income,Kids_Driving,
	ROW_NUMBER() OVER(PARTITION BY ID,BirthDate,Car_Color,Car_Make,Car_Use,Car_Year,
	Coverage_Zone,Education,Gender,Marital_Status,Parent,
	Claim_Amount,Claim_Freq,Household_Income,Kids_Driving ORDER BY (SELECT NULL)) AS records 
FROM 
	dbo.[Insurance_policies ])t1
WHERE records>1; -- No duplicate records found 

-- Checking data types 
SELECT 
	COLUMN_NAME,
	DATA_TYPE 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='Insurance_policies';

-- Checking missing values in numerical features 
SELECT 
	SUM(CASE WHEN Claim_Amount IS NULL THEN 1 ELSE 0 END) AS null_claim_amount,
	SUM(CASE WHEN Claim_Freq IS NULL THEN 1 ELSE 0 END) AS null_claim_freq,
	SUM(CASE WHEN Household_Income IS NULL THEN 1 ELSE 0 END) AS null_household_income,
	SUM(CASE WHEN Kids_Driving IS NULL THEN 1 ELSE 0 END) AS null_kids_driving 
FROM 
	dbo.[Insurance_policies ];

-- Business Requirements 
-- KPI Requirements 
-- Total Policies 
SELECT 
	COUNT(DISTINCT ID) AS Total_policies 
FROM 
	dbo.[Insurance_policies ]; -- 37541 Records 

-- Total Claim amount 
SELECT
	ROUND(SUM(Claim_Amount)/1000000,2) AS total_claim_amount 
FROM 
	dbo.[Insurance_policies ]; -- 187.82 MILLION 

-- Claim Frequency 
SELECT 
	SUM(Claim_Freq) AS claim_frequency 
FROM 
	dbo.[Insurance_policies ];

-- Average claim amount 
SELECT 
	ROUND(AVG(Claim_Amount),2) AS avg_claim_amount 
FROM 
	dbo.[Insurance_policies ];

-- Gender wise total policies 
SELECT 
	Gender,
	COUNT(ID) AS total_policies 
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Gender 
ORDER BY 
	total_policies DESC;-- Female - 18806 and Male - 18736 

-- Total Policies share in percentage as per gender 
WITH gender_wise_policies AS (
SELECT 
	Gender,
	COUNT(ID) AS total_policies,
	(SELECT COUNT(ID) FROM dbo.[Insurance_policies ]) AS overall_total_policies 
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Gender)
	SELECT 
		Gender,
		total_policies,
		overall_total_policies,
		CAST(ROUND((CAST(total_policies AS DECIMAL(10,2))/overall_total_policies)*100,2) AS DECIMAL(10,2)) 
	FROM
		gender_wise_policies;

-- Feature Extraction for the deeper analysis 
-- Age from birth date column 
-- Categorical column age groups for segregating ages into different segments 

SELECT 
	MIN(BirthDate) as minimum_birth_date,
	MAX(BirthDate) AS maximum_birth_date 
FROM 
	dbo.[Insurance_policies ]; -- 1952-10-21 and 2005-10-18 

SELECT 
	MIN(Car_Year) AS minimum_car_year,
	MAX(Car_Year) AS maximum_car_year 
FROM 
	dbo.[Insurance_policies ]; -- Minimum - 1916 and maximum 2020 

ALTER TABLE dbo.[Insurance_policies]
ADD age INT;


UPDATE dbo.[Insurance_policies ]
SET age=DATEDIFF(year,BirthDate,'2020-12-31') 

-- Age Group feature 
ALTER TABLE dbo.Insurance_policies 
ADD age_group NVARCHAR(50);


SELECT 
	MIN(age) AS minimum_age,
	MAX(age) AS maximum_age 
FROM 
	dbo.[Insurance_policies ];


UPDATE dbo.[Insurance_policies ]
SET age_group=CASE WHEN age BETWEEN 10 AND 20 THEN '10-20'
				   WHEN age BETWEEN 21 AND 30 THEN '21-30'
				   WHEN age BETWEEN 31 AND 40 THEN '31-40'
				   WHEN age BETWEEN 41 AND 50 THEN '41-50'
				   WHEN age BETWEEN 51 AND 60 THEN '51-60' 
				   ELSE 'Above 60'
				   END;

SELECT * FROM dbo.[Insurance_policies ];

-- Chart Requirements 
-- SQL queries for deeper analysis 
-- Visual analysis will be executed in Power BI desktop 
-- The analysis will be based on total claim amount and total policies 

-- By Car use 
WITH car_use_analysis AS (
SELECT 
	Car_Use,
	ROUND(SUM(Claim_Amount)/1000000,2) AS total_claim_amount_in_millions,
	COUNT(ID) AS total_policies 
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Car_Use) 
	SELECT 
		Car_Use, 
		total_claim_amount_in_millions,
		total_policies,
		SUM(total_claim_amount_in_millions) OVER() AS overall_claim_amount, 
		CONCAT(ROUND((total_claim_amount_in_millions/SUM(total_claim_amount_in_millions) OVER())*100,2),'%') AS claim_amount_share
	FROM car_use_analysis;


-- By Car Make - Top 5 
SELECT TOP 5 * 
FROM 
(SELECT
	Car_Make,
	ROUND(SUM(Claim_Amount),2) AS total_claim_amount_millions,
	COUNT(ID) AS total_policies
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Car_Make)t1 
ORDER BY total_claim_amount_millions DESC;

-- By coverage zone 
SELECT 
	Coverage_Zone, 
	ROUND(SUM(Claim_Amount)/1000000,2) AS total_claim_amount_millions,
	COUNT(ID) AS total_policies 
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Coverage_Zone
ORDER BY 
	total_claim_amount_millions DESC,
	total_policies DESC;

-- By age Groups 
SELECT 
	age_group,
	ROUND(SUM(Claim_amount),2) AS total_claim_amount, 
	COUNT(ID) AS total_policies 
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	age_group
ORDER BY 
	total_claim_amount DESC;

-- By car year
-- Years with highest claim amount 
SELECT 
	Car_Year AS car_manufacuring_year,
	ROUND(SUM(Claim_amount),2) AS total_claim_amount,
	COUNT(ID) AS total_policies 
FROM
	dbo.[Insurance_policies ]
GROUP BY 
	Car_Year
ORDER BY 
	Car_Year;

-- By kids driving
SELECT 
	Kids_Driving,
	COUNT(ID) AS total_policies 
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Kids_Driving;

-- 0 - None , 1 - 1 kid , 2 - 2 kids , 3 - 3 Kids 
-- Segmenting policyholder household kids number into segments 
ALTER TABLE dbo.[Insurance_policies]
ADD kids_segment NVARCHAR(50);

-- Updating values in kids_segment feature 
UPDATE dbo.[Insurance_policies ]
SET kids_segment=CASE WHEN Kids_Driving=3 THEN '3-Kids'
					  WHEN kids_Driving=2 THEN '2-Kids'
					  WHEN Kids_Driving=1 THEN '1 Kid' 
					  ELSE 'None' 
					  END;

-- Total claim amount and total policies as per kids segment 
WITH kids_segment_analysis AS (
SELECT 
	Kids_segment,
	ROUND(SUM(Claim_Amount)/1000000,2) AS total_claim_amount_millions,
	COUNT(ID) AS total_policies 
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Kids_segment)
	SELECT 
		Kids_segment,
		total_claim_amount_millions,
		SUM(total_claim_amount_millions) OVER() AS overall_claimed_amount,
		total_policies,
		CONCAT(ROUND((total_claim_amount_millions/SUM(total_claim_amount_millions) OVER())*100,2),'%') AS 'claim_amount_contribution_%'
	FROM kids_segment_analysis
	ORDER BY
		total_claim_amount_millions DESC;

-- By Education 
SELECT 
	Education, 
	ROUND(SUM(Claim_Amount)/1000000,2) AS total_claim_amount_millions,
	COUNT(ID) AS total_policies 
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Education
ORDER BY 
	total_claim_amount_millions DESC;

-- Marital status and Education analysis Grid 
SELECT * FROM dbo.[Insurance_policies ];

WITH marital_education_analysis AS (
SELECT 
	Marital_Status,
	Education, 
	ROUND(SUM(Claim_Amount)/1000000,2) AS total_claim_amount_millions,
	COUNT(ID) AS total_policies
FROM 
	dbo.[Insurance_policies ]
GROUP BY 
	Marital_Status,
	Education),marital_education_results AS (
	SELECT 
		Marital_Status,
		Education,
		total_claim_amount_millions,
		SUM(total_claim_amount_millions) OVER() AS overall_claim_amt_millions,
		total_policies,
		SUM(total_policies) OVER() AS overall_total_policies 
	FROM marital_education_analysis)
	SELECT 
		Marital_Status,
		Education,
		total_claim_amount_millions,
		overall_claim_amt_millions,
		ROUND((total_claim_amount_millions/overall_claim_amt_millions)*100,2) AS claim_amt_share_pct,
		total_policies,
		overall_total_policies,
		ROUND((CAST(total_policies AS float)/overall_total_policies)*100,2) AS total_policy_issued_share_pct 
	FROM marital_education_results
	ORDER BY claim_amt_share_pct DESC;
		