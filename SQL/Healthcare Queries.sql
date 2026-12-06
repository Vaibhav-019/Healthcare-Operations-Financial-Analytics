CREATE DATABASE HealthCare;
USE HealthCare;

-- Top 10 records.
SELECT TOP 10 * FROM healthcare_cleaned;

-- Total admissions.
SELECT COUNT(*) AS total_records FROM healthcare_cleaned;

-- Total Bill in hospital.
SELECT SUM(billing_amount) AS Total_Bill FROM healthcare_cleaned;

-- Average Billing amount with two decimals.
SELECT ROUND(AVG(billing_amount), 2) FROM healthcare_cleaned;

-- Write a SQL query to calculate the total number of admission records for each gender.

SELECT gender, COUNT(*) AS Total_Admissions
FROM healthcare_cleaned
GROUP BY gender;

-- Write a SQL query to identify the top 5 hospitals based on their total billing amount.

SELECT TOP 5 hospital, SUM(billing_amount) AS Total_bill
FROM healthcare_cleaned
GROUP BY hospital
ORDER BY Total_bill DESC;

-- Write a SQL query to calculate the average billing amount for each medical condition, rounded to two decimal places, and sort the results from highest to lowest.

SELECT medical_condition, ROUND(AVG(billing_amount), 2) AS average_bill
FROM healthcare_cleaned
GROUP BY medical_condition
ORDER BY average_bill DESC;

-- Write a SQL query to calculate the total billing amount for each insurance provider and sort the results from highest to lowest.

SELECT insurance_provider, SUM(billing_amount) AS Total_Amt
FROM healthcare_cleaned
GROUP BY insurance_provider
ORDER BY Total_Amt DESC;

-- Write a SQL query to calculate the average length of stay for each admission type, rounded to two decimal places. Sort the results from highest to lowest.

SELECT admission_type, AVG(length_of_stay) AS stay_days
FROM healthcare_cleaned
GROUP BY admission_type
ORDER BY stay_days DESC;

-- Write a SQL query to calculate the total number of admissions for each year and month. Arrange the results in chronological order.

SELECT YEAR(date_of_admission) AS admission_year, MONTH(date_of_admission) AS admission_month, COUNT(*) AS total_admissions
FROM healthcare_cleaned
GROUP BY YEAR(date_of_admission), MONTH(date_of_admission)
ORDER BY admission_year, admission_month;

-- Write a SQL query to calculate the total billing amount and average billing amount for each admission year. Arrange the results in chronological order.

SELECT SUM(billing_amount) AS total_amount, AVG(billing_amount) AS average_amount, YEAR(date_of_admission) AS admission_year
FROM healthcare_cleaned
GROUP BY YEAR(date_of_admission)
ORDER BY admission_year;

-- Write a SQL query to categorize hospital admissions based on their length of stay and calculate the total number of admissions in each category.

SELECT length_of_stay,
    CASE
        WHEN length_of_stay BETWEEN 0 AND 7 THEN 'Short Stay'
        WHEN length_of_stay BETWEEN 8 AND 15 THEN 'Medium Stay'
        WHEN length_of_stay >= 16 THEN 'Long Stay'
        ELSE 'Discharge'
      END AS stay,
      COUNT(*) AS total_admissions
    FROM healthcare_cleaned
    GROUP BY length_of_stay
    ORDER BY length_of_stay;


-- Write a SQL query to retrieve all admission records where the billing amount is greater than the overall average billing amount.

SELECT name, hospital, medical_condition,
billing_amount AS More_than_avg_amt
FROM healthcare_cleaned
WHERE billing_amount > (SELECT AVG(billing_amount) FROM healthcare_cleaned);

-- Find medical conditions with total billing above 100 million using CTE.

WITH Amount_more_Than_100m AS 
(SELECT medical_condition, SUM(billing_amount) AS Total_bill
FROM healthcare_cleaned
GROUP BY medical_condition
)
SELECT * FROM Amount_more_Than_100m
WHERE Total_bill > 100000000;

-- Write a SQL query to rank medical conditions based on their total billing amount using DENSE_RANK().

SELECT medical_condition, SUM(billing_amount) AS Total_Bill,
    DENSE_RANK() OVER(ORDER BY SUM(billing_amount) DESC)
    FROM healthcare_cleaned
    GROUP BY medical_condition;


-- Write a SQL query to assign a unique rank to each admission record based on billing amount, from highest to lowest.

SELECT name, medical_condition, billing_amount,
    ROW_NUMBER() OVER(PARTITION BY medical_condition ORDER BY billing_amount DESC) AS rnk
    FROM healthcare_cleaned;


-- Write a SQL query to calculate year-wise total billing and display the previous year's total billing using LAG().

SELECT YEAR(date_of_admission) AS years, SUM(billing_amount) AS total_bill,
    LAG(SUM(billing_amount))
    OVER(ORDER BY YEAR(date_of_admission))
    AS previous_year_bill
FROM healthcare_cleaned
GROUP BY YEAR(date_of_admission)
ORDER BY years;


-- Write a SQL query to calculate year-wise total billing and cumulative billing using SUM() OVER() and UNBOUNDED PRECEDING.

SELECT YEAR(date_of_admission) AS years, SUM(billing_amount) AS Total_amount,
    SUM(SUM(billing_amount)) OVER(ORDER BY YEAR(date_of_admission) ROWS BETWEEN 1 PRECEDING and 1 FOLLOWING) AS moving_total
    FROM healthcare_cleaned
    GROUP BY YEAR(date_of_admission);