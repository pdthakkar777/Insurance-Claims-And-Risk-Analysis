# Insurance-Claims-And-Risk-Analysis
End-to-end Insurance Claims and Risk Analysis using SQL Server and Power BI, featuring data validation, customer segmentation, KPI analysis, dynamic DAX measures and field parameters.
# Insurance Claims and Risk Analysis | SQL & Power BI

## Project Overview

This end-to-end data analytics project focuses on analysing vehicle insurance policies, claim amounts, claim frequency and policyholder demographics to identify claim distribution patterns and understand potential risk exposure across different customer and vehicle segments.

The project involves data extraction, data validation, feature engineering, business requirement analysis using SQL Server, and interactive dashboard development using Power BI.

## Tools and Technologies

- **Microsoft SQL Server** – Database management and data analysis
- **SQL Server Management Studio (SSMS)** – SQL query execution
- **Power BI Desktop** – Data visualisation and interactive reporting
- **DAX** – KPI calculations and dynamic measures
- **Field Parameters** – Dynamic metric selection
- **CSV** – Data extraction and storage

## Business Objectives

- Analyse overall insurance claim amounts and policy distribution.
- Identify vehicle brands contributing the highest claim amounts.
- Evaluate claim distribution across geographical coverage zones.
- Analyse policyholder demographics and age-based customer segments.
- Examine claim patterns based on vehicle manufacturing year.
- Analyse claim distribution based on the number of licensed child drivers in a household.
- Explore claim distribution across education qualifications and marital status.
- Develop interactive dashboards for dynamic business performance analysis.

## Dataset Overview

The dataset contains 37,542 records and 16 original features, including:

- Policyholder ID and birth date
- Car make, model, colour and manufacturing year
- Vehicle usage type
- Coverage zone
- Education and marital status
- Gender and parental status
- Claim amount and claim frequency
- Household income
- Number of licensed child drivers

## Project Workflow

### 1. Data Extraction

- Converted the original Excel dataset into CSV format.
- Created a database in Microsoft SQL Server.
- Imported 37,542 records into SQL Server.
- Configured appropriate data types during data import.

### 2. Data Validation and Cleaning

- Checked for duplicate records using ROW_NUMBER().
- Examined column data types.
- Performed missing-value checks using conditional aggregation.
- Validated numerical and categorical features.

### 3. Feature Engineering

- Extracted customer age using DATEDIFF().
- Segmented customers into age groups using CASE statements.
- Created household segments based on the number of licensed child drivers.
- Used ALTER TABLE and UPDATE statements to incorporate derived features.

### 4. SQL-Based Business Analysis

Performed exploratory and business requirement analysis using:

- Common Table Expressions (CTEs)
- Window functions
- Subqueries
- Conditional aggregation
- CASE statements
- Aggregate functions
- Data type casting
- Date functions
- Percentage contribution analysis
- Multidimensional aggregation

### 5. Power BI Dashboard Development

Developed two versions of the Insurance Claims and Risk Analysis dashboard using different dynamic reporting approaches.

**Approach 1: Dynamic DAX Measures**

- Created KPI measures using DAX.
- Implemented dynamic metric selection using SWITCH().
- Created dynamic chart titles.
- Enabled switching between Total Claim Amount and Total Policies.

**Approach 2: Field Parameters**

- Created field parameters using existing DAX measures.
- Implemented dynamic metric selection across visuals.
- Simplified dashboard development and metric formatting.
- Reduced the need for separate dynamic measure and title logic.

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Policy Records | 37,542 |
| Distinct Policyholder IDs | 37,541 |
| Total Claim Amount | $187.82 Million |
| Total Claim Frequency | 19,158 |
| Average Claim Amount per Record | $5,002.85 |
| Male Policy Records | 18,736 |
| Female Policy Records | 18,806 |

## Key Business Insights

- Private vehicles account for approximately 80.08% of the overall claim amount, contributing $150.4 million.
- Commercial vehicles contribute approximately 19.92% of the overall claim amount.
- Ford and Chevrolet are the leading vehicle brands by total claim amount.
- Claim amounts are relatively evenly distributed across the five geographical coverage zones.
- Policyholders aged between 51 and 60 contribute the highest aggregate claim amount among the defined age groups.
- Households with no licensed child drivers contribute approximately 71.19% of the total claim amount.
- Policyholders with bachelor's qualifications contribute approximately 50.06% of the overall claim amount.
- Female policy records marginally exceed male policy records.

Aggregate claim amounts indicate claim exposure and should not be interpreted as standalone measures of individual insurance risk.

## Dashboard Previews

### Dashboard 1 – Dynamic DAX Measures

<img width="1320" height="740" alt="Overview dashboard preview with dynamic measures " src="https://github.com/user-attachments/assets/19ff2dbd-c6f3-4ce0-9b9e-d96ff3ce4bf9" />


### Dashboard 2 – Field Parameters

<img width="1317" height="741" alt="Overview dashboard with parameters creation" src="https://github.com/user-attachments/assets/ea27e44f-4cfc-4284-ba36-c459408f3294" />


## Project Files

- 
- [SQL Analysis Script](SQL/Insurance_Claims_Analysis.sql)
- [Power BI Dashboard](Power%20BI/Insurance_Claims_Dashboard.pbix)
- [Detailed Project Report](Documentation/Insurance_Claims_Analysis_Report.pdf)

## Key Learnings

- Performing structured data validation using SQL.
- Applying CTEs and window functions to business problems.
- Understanding integer division and data type casting in SQL.
- Performing feature engineering and customer segmentation.
- Translating business requirements into analytical queries.
- Developing dynamic and interactive Power BI dashboards.
- Understanding the practical differences between SWITCH-based dynamic measures and field parameters.
- Improving dashboard development efficiency and data storytelling.


