# Employee attrition analysis
Analyzed employee attrition patterns using SQL and Excel to identify key factors driving employee turnover across departments and job roles.

---
## Table Of Contents
- [Overview](#overview)
- [Problem Statement](#problem-statement)
- [Dataset](#dataset)
- [Tools & Technologies](#tools--technologies)
- [Methodology](#methodology)
- [Key Insights](#key-insights)
- [Dashboard](#dashboard)
- [How to Run This Project](#how-to-run-this-project)
- [Results & Conclusion](#results--conclusion)
- [Future Work](#future-work)
- [ Author & Contact](#author--contact)

---
## Overview
This project focuses on understanding why employees leave an organization by analyzing HR attrition data.  
SQL was used for exploratory data analysis, and Excel was used to build an interactive dashboard for visualization.

---
##  Problem Statement
Employee attrition increases hiring costs and negatively impacts productivity.  
The objective is to identify departments, job roles, and key factors responsible for high attrition and provide actionable insight.

---
## Project Structre
```
Employee_attrition_analysis/
├── Dataset/
|   └──IBM_HR_Employee_Attrition.csv
├── Sql_queries/
|   └──basic_analysis.sql
├── dashboard/
|   ├──dashboard.png
|   └──employee_attrition_analysis_dashboard.xlsx
└── README.md
```
## Dataset
- HR Employee Attrition Dataset
- Format: Excel
- Key Columns:
  - Age
  - Department
  - Job Role
  - Monthly Income
  - Work-Life Balance
  - Job Satisfaction
  - Environment Satisfaction
  - Years Since Last Promotion
  - Percent Salary Hike
  - Attrition

---
## Tools & Technologies
- SQL – Data Analysis & EDA
- Excel – Pivot Tables, Charts, KPIs, Dashboard
- SQL Server

---
## Methodology
1. Imported the dataset into SQL Server
2. Performed exploratory analysis using SQL queries
3. Exported query results to Excel
4. Built pivot tables and calculated KPIs
5. Designed an interactive dashboard

---
## Key Insights
- The Sales department shows the highest attrition.
- Sales Representatives face high attrition due to low income and low job satisfaction.
- Sales Executives experience high attrition despite higher income due to promotion stagnation and poor work-life balance.
- Human Resources employees show attrition driven by low salary hikes and low job and environment satisfaction.
- Laboratory Technicians show attrition despite receiving promotions, primarily due to low income, poor work-life balance, and low satisfaction levels.
- Promotion gaps and insufficient salary hikes significantly impact employee retention across roles.

---
## Dashboard
![Employee Attrition Dashboard](dashboard/dashboard.png)

---
## How to Run This Project
1. Load the dataset into SQL Server
2. Run SQL queries from the `sql_queries` folder
3. Export query results to Excel
4. Refresh pivot tables and dashboard

---
## Results & Conclusion
Employee attrition is influenced by multiple factors such as compensation, promotion gaps, and satisfaction levels.  
Compensation alone is not sufficient to retain employees.

---
## Future Work
- Build a predictive attrition model using machine learning
- Add tenure and performance-based analysis
- Automate dashboard refresh

---
## Author & Contact
Rashi Gondane  
Aspiring Data Analyst  
💼[LinkedIn Profile](https://www.linkedin.com/in/rashi-gondane-181358389)



