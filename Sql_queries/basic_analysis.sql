-- ============================================
-- Employee Attrition Analysis
-- Dataset: IBM HR Employee Attrition
-- Author: Rashi Gondane
-- Tools Used: SQL, Excel
-- Objective: To analyze employee attrition trends
-- ============================================



-- ============================================
-- DATA CLEANING & VALIDATION
-- ============================================


-- CHECK FOR NULL VALUES

select * from "Employees_data"
where "Age" is null 
       or
"Attrition" is null 
       or
"DailyRate" is null 
       or
"Department" is null 
       or
"DistanceFromHome" is null 
       or
"Education" is null 
       or
"EmployeeCount" is null 
      or 
"EmployeeNumber" is null
      or
"EnvironmentSatisfaction" is null
      or
"Gender" is null
      or
"HourlyRate" is null
      or
"JobInvolvement" is null
      or
"JobLevel" is null
      or
"JobRole" is null
      or
"JobSatisfaction" is null
      or
"MaritalStatus" is null 
      or 
"MonthlyIncome" is null
      or
"NumCompaniesWorked" is null
      or
"Over18" is null
      or
"OverTime" is null
      or
"PercentSalaryHike" is null
      or
"PerformanceRating" is null
      or
"RelationshipSatisfaction" is null
      or
"StandardHours" is  null
      or
"StockOptionLevel" is null
      or
"TotalWorkingYears" is null
      or
"TrainingTimesLastYear" is null
      or
"WorkLifeBalance" is null
      or
"YearsAtCompany" is null
      or
"YearsInCurrentRole" is null
      or
"YearsSinceLastPromotion" is null
      or
"YearsWithCurrManager" is null;


-- CHECK DUPLICATE EMPLOYEES

select "EmployeeNumber" , count(*) from "Employees_data"
group by "EmployeeNumber"
having  count(*) >1;


-- ============================================
-- EXPLORATARY DATA ANALYSIS
-- ============================================



-- KPI CALCULATION

select "Department" , "JobRole" , sum(case when "Attrition"='Yes' then 1 else 0 end) as "Employees_left",
count(*) as "Total_employees" ,sum(case when "Attrition"='Yes' then 1 else 0 end)*100/count(*) as "Attrition_rate"
from "Employees_data"
group by "Department" , "JobRole";


-- AGE GROUP ATTRITION ANALYSIS

select
"Age_group",sum(case when "Attrition"='Yes' then 1 else 0 end) as employee_left ,
count(*) as Total_employees,
sum(case when "Attrition"='Yes' then 1 else 0 end)*100 / count(*)  as Attrition_rate from
(select *,
 case
   when "Age" <=25 then 'Young'
   when "Age" between 26 and 35 then 'Adult'
   when "Age" between 36 and 45 then 'Mature'
   else 'old' 
end as "Age_group" 
from "Employees_data")
group by  "Age_group"
order by  sum(case when "Attrition"='Yes' then 1 else 0 end) desc;


-- BUSINESS TRAVEL VS ATTRITION

select  "BusinessTravel" ,
sum(case when "Attrition"='Yes' then 1 else 0 end ) as Employee_left , count(*) as "Total_employees"
count(*) as Total_Employees,sum(case when "Attrition"='Yes' then 1 else 0 end )*100/count(*) as Attrition_rate
from "Employees_data"
group by  "BusinessTravel"
order by  count(case when "Attrition"='Yes' then 1 else 0 end )*100/count(*) desc;


-- DEPARTMENT WISE ATTRITION ANALYSIS

select "Department" ,
sum(case when "Attrition"='Yes' then 1 else 0 end) * 100 / count(*) as "Attrition_rate" from
"Employees_data"
group by "Department" 
order by sum(case when "Attrition"='Yes' then 1 else 0 end) * 100 / count(*) desc;


-- JOBROLE WISE ATTRITION ANALYSIS

select "JobRole" , sum(case when "Attrition"='Yes' then 1 else 0 end) as "employee_left" ,
sum(case when "Attrition"='Yes' then 1 else 0 end) * 100 / count(*) as "Attrition_rate"
from "Employees_data"
group by "JobRole"
order by sum(case when "Attrition"='Yes' then 1 else 0 end) * 100 / count(*) desc;


-- WORK LIFE BALANCE VS ATTRITION

select "JobRole" , 
round(avg(case when "Attrition"='Yes' then "WorkLifeBalance" end),2) as "avg_worklifebalanceleavers",
round(avg(case when "Attrition"='No' then "WorkLifeBalance" end),2) as "Avg_worklifebalance_stayers"
from "Employees_data"
where "JobRole" In('Sales Representative', 'Human Resources', 'Laboratory Technician' , 'Sales Executive')
group by "JobRole";


-- JOB SATISFACTION VS ATTRITION

select "JobRole" , 
round(avg(case when "Attrition"='Yes' then "JobSatisfaction" end),2) as "avg_jobsatisfactionleavers",
round(avg(case when "Attrition"='No' then "JobSatisfaction" end),2) as "Avg_avg_jobsatisfaction_stayers"
from "Employees_data"
where "JobRole" In('Sales Representative', 'Human Resources', 'Laboratory Technician' , 'Sales Executive')
group by "JobRole";


-- ENVIRONMENT SATISFACTION VS ATTRITION

select "JobRole" ,round(avg(case when "Attrition"='Yes'then "EnvironmentSatisfaction" end),2) as "Avg_environmentsatisfaction_leavers",
round(avg(case when "Attrition"='No'then "EnvironmentSatisfaction" end),2) as "Avg_environmentsatisfaction_stayers" 
from "Employees_data"
where "JobRole" in ('Sales Representative' , 'Sales Executive' , 'Human Resources' , 'Laboratory Technician')
group  by "JobRole";


-- MONTHLY INCOME VS ATTRITION

select "JobRole" ,round(avg(case when "Attrition"='Yes'then "MonthlyIncome" end),0) as "Avg_MonthlyIncome_leavers",
round(avg(case when "Attrition"='No' then "MonthlyIncome" end),0) as "Avg_MonthlyIncome_stayers"
from "Employees_data"
where "JobRole" in ('Sales Representative' , 'Sales Executive' , 'Human Resources' , 'Laboratory Technician')
group  by "JobRole";



-- YEARS SINCE LAST PROMOTION VS ATTRITION

select "JobRole" ,round(avg(case when "Attrition"='Yes'then "YearsSinceLastPromotion" end),2) as "Avg_YearsSinceLastPromotion_leavers",
round(avg(case when "Attrition"='No' then "YearsSinceLastPromotion" end),2) as "Avg_YearsSinceLastPromotion_stayers"
from "Employees_data"
where "JobRole" in ('Sales Representative' , 'Sales Executive' , 'Human Resources' , 'Laboratory Technician')
group  by "JobRole";



-- PERCENT SALARY HIKE VS ATTRITION

select "JobRole" ,round(avg(case when "Attrition"='Yes'then "PercentSalaryHike" end),2) as "Avg_PercentSalaryHike_leavers",
round(avg(case when "Attrition"='No' then "PercentSalaryHike" end),2) as "Avg_PercentSalaryHike_stayers"
from "Employees_data"
where "JobRole" in ('Sales Representative' , 'Sales Executive' , 'Human Resources' , 'Laboratory Technician')
group  by "JobRole";


-- EDUCATION FIELD VS ATTRITION

select  "EducationField" ,
sum(case when "Attrition"='Yes' then 1 else 0 end) as employee_left ,
sum(case when "Attrition"='Yes' then 1 else 0 end) * 100 /count(*) as Attrition_rate
from "Employees_data"
group by  "EducationField"
order by sum(case when "Attrition"='Yes' then 1 else 0 end)* 100 /count(*) desc ; 


-- PERFORMANCE RATING VS ATTRITION

select "JobRole" ,round(avg(case when "Attrition"='Yes' then "PerformanceRating" end),0) as "Avg_PerformanceRating_leavers",
round(avg(case when "Attrition"='No' then "PerformanceRating" end),0) as "Avg_PerformanceRating_stayers"
from "Employees_data"
where "JobRole" in ('Sales Representative' , 'Sales Executive' , 'Human Resources' , 'Laboratory Technician')
group  by "JobRole";
