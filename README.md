# Healthcare Operations & Financial Analytics

## Project Overview

This end-to-end data analytics project analyzes healthcare data to uncover insights into patient admissions, hospital operations, medical conditions, insurance providers, and financial performance.

The project demonstrates a complete data analytics workflow using Python, SQL Server, and Power BI, from raw data cleaning to interactive dashboard development.

## Business Objectives

- Analyze patient demographics and admission patterns.
- Identify the most common medical conditions.
- Evaluate hospital billing performance.
- Analyze insurance provider-wise billing.
- Calculate average billing per admission.
- Understand hospital length of stay.
- Identify monthly and yearly healthcare trends.

## Tools & Technologies

| Tool | Purpose |
|------|---------|
| Python | Data cleaning and analysis |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Matplotlib & Seaborn | Exploratory data visualization |
| SQL Server (SSMS) | Data querying and analysis |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations |
| GitHub | Project documentation |

## Dataset

- Source: Kaggle
- Dataset Type: Synthetic Healthcare Dataset
- Original Records: 55,500

[Healthcare Dataset](https://www.kaggle.com/datasets/prasad22/healthcare-dataset)

## Project Workflow

Raw Dataset → Python Data Cleaning → Feature Engineering → Exploratory Data Analysis → SQL Server → Power BI → Business Insights

## 1. Data Cleaning & EDA Using Python

- Checked missing values.
- Identified and removed duplicate records.
- Verified and converted data types.
- Converted admission and discharge dates.
- Created age groups for demographic analysis.
- Performed exploratory data analysis.
- Exported the cleaned dataset for SQL analysis.

## 2. Data Analysis Using SQL Server

Performed healthcare data analysis using:

- Aggregate Functions
- GROUP BY and HAVING
- CASE Statements
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER()
- DENSE_RANK()
- LAG()
- Date Functions

## 3. Power BI Dashboard

Developed two interactive dashboard pages to analyze healthcare operations and financial performance.

### Dashboard 1: Healthcare & Patient Overview

- Total Admissions
- Total Hospitals
- Average Length of Stay
- Gender Distribution
- Age Group Analysis
- Medical Condition Analysis
- Admission Type Distribution
- Monthly Admission Trends

![Patient Overview](Screenshots/Patient_Overview.png)

### Dashboard 2: Healthcare Financial Analysis

- Total Billing Amount
- Average Billing per Admission
- Top 5 Hospitals by Billing
- Insurance Provider-wise Billing
- Monthly Billing Trends
- Medical Condition-wise Average Billing

![Financial Analysis](Screenshots/Financial_Analysis.png)

## Key Performance Indicators (KPIs)

| KPI | Value |
|-----|-------|
| Total Admissions | Approx. 55K |
| Total Billing Amount | 1.40 Billion |
| Average Billing per Admission | 25.54K |
| Average Length of Stay | 15.50 Days |

## Key Business Insights

- Gender distribution was nearly balanced across admission records.
- Patients aged 66 and above accounted for the highest number of admissions.
- Arthritis recorded the highest number of admissions among medical conditions.
- Obesity recorded the highest average billing amount.
- Johnson PLC ranked first among hospitals by total billing.
- Cigna recorded the highest total billing among insurance providers.
- Monthly billing remained relatively stable during most months.

## Repository Structure

Healthcare-Operations-Financial-Analytics/
- Dataset/
- Python/
- SQL/
- PowerBI/
- Screenshots/
- README.md

## Conclusion

This project demonstrates practical skills in data cleaning, exploratory data analysis, SQL querying, DAX calculations, dashboard development, and business insight generation.

The interactive dashboards provide a consolidated view of patient demographics, hospital operations, and financial performance.

## Dataset Limitations

This project uses a synthetic healthcare dataset for educational and portfolio purposes. The findings do not represent actual hospital performance.

## Author

**Vaibhav Bansode**

Aspiring Data Analyst | Python | SQL | Excel | Power BI
