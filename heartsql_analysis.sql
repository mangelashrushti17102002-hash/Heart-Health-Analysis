--Q1. How many rows are in the table?
select count(*) as Heart_Data;
--Q2. How many records are in the dataset?
SELECT COUNT(*) AS total_records
FROM "Heart_Data";

--Q3. What does the data look like?
select * 
from "Heart_Data"
limit 5;

--Q4. Check heart disease distribution
select "Target",count(*) as patient_count
from "Heart_Data"
group by "Target";

--Q5. to find if have any duplicates
select age,sex,Chest Pain Type,trestbloodsugar,
count(*) as duplicates
from Heart_Data
group by
age,sex,Chest Pain Type,trestbloodsugar,
having count(*)>1

---Basic business/analytical questions:

--Q1. What is the average age of patients?
select avg("Age") as average_age
from "Heart_Data";

--Q2. What is the average age for patients with and without heart disease?
select "Target",avg("Age") as average_age
from "Heart_Data"
group by "Target";

--Q3. How many males and females are in the dataset?
select sex,count(*) as Total_patient
from "Heart_Data"
group by "sex";

--Q4. How does heart disease differ by gender?
select "Target","sex",
count(*) as total_patient
from "Heart_Data"
group by "Target","sex"
order by "Target","sex";

--Q5. What percentage of each gender has heart disease?
select "sex",count(*) as total_patients,
sum(case when "Target"= 1 then 1 else 0 end)
as heart_patients,
round(100*sum (case when "Target"= 1 then 1 else 0 end)/count(*),2)
as heart_disease_percentage
from "Heart_Data"
group by "sex";

--Q6. How common is each chest pain type?
select "Chest Pain Type" ,count(*) as total_patient
from "Heart_Data"
group by "Chest Pain Type"
order by "total_patient" desc;

--Q7. Which chest pain type has the most heart disease cases?
select "Chest Pain Type",count(*) as heart_cases
from "Heart_Data"
where "Target" = 1
group by "Chest Pain Type"
order by heart_cases desc;

--Q8. What percentage of patients with each chest pain type have heart disease?
SELECT "Chest Pain Type",
    COUNT(*) AS total_patients,
    SUM(CASE WHEN "Target" = 1 THEN 1 ELSE 0 END) AS heart_cases,
    ROUND(
        100* SUM(CASE WHEN "Target" = 1 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS heart_disease_percentage
FROM "Heart_Data"
GROUP BY "Chest Pain Type"
ORDER BY heart_disease_percentage DESC;

--Q9. What is the youngest and oldest patient?
select 
min("Age") as youngest,
max("Age") as oldest
from "Heart_Data";

--Q10. What is the average age by heart disease status?
select "Target",
round(avg("Age"),2) as avgerage_age
from "Heart_Data"
group by "Target";

--Q11. Which age group has more heart disease?
SELECT
    CASE
        WHEN "Age" < 40 THEN 'Under 40'
        WHEN "Age" BETWEEN 40 AND 49 THEN '40-49'
        WHEN "Age" BETWEEN 50 AND 59 THEN '50-59'
        WHEN "Age" BETWEEN 60 AND 69 THEN '60-69'
        ELSE '70+'
    END AS age_group,
    COUNT(*) AS total_patients,
    SUM(CASE WHEN "Target" = 1 THEN 1 ELSE 0 END) AS heart_disease_cases
FROM "Heart_Data"
GROUP BY
    CASE
        WHEN "Age" < 40 THEN 'Under 40'
        WHEN "Age" BETWEEN 40 AND 49 THEN '40-49'
        WHEN "Age" BETWEEN 50 AND 59 THEN '50-59'
        WHEN "Age" BETWEEN 60 AND 69 THEN '60-69'
        ELSE '70+'
    END
ORDER BY age_group;

--Q12. What is the average resting blood pressure?
select round(avg("trestbloodsugar"),2) as avg_bloodpressure
from "Heart_Data";

--Q13. Does average blood pressure differ by heart disease status?
select "Target",round(avg(trestbloodsugar),2) as avg_bloodpressure
from "Heart_Data"
group by "Target";

--Q14. How many patients have high resting blood pressure more than equalto 140?
select count(*) as high_bloodpressure
from "Heart_Data"
where trestbloodsugar>=140;

--Among these patients, how many have target = 1?
SELECT
    "Target",
    COUNT(*) AS patient_count
FROM "Heart_Data"
WHERE trestbloodsugar >= 140
GROUP BY "Target";

--Q15. What is the average cholesterol level?
SELECT
    ROUND(AVG(" Cholesterol"), 2) AS average_cholesterol
FROM "Heart_Data";

--Q16. Does cholesterol differ between the two target groups?
select "Target",round(avg(" Cholesterol"),2) as avg_chol
from "Heart_Data"
group by "Target";

--Q17. Find patients with cholesterol above 240?
select count(*) as high_chol
from "Heart_Data"
where " Cholesterol">240;

--Q18. What is the average maximum heart rate by target?
select "Target",round(avg("Thalassemia"),2) as avg_max_heatrate
from "Heart_Data"
group by "Target";

--Exercise-induced angina 0 = no , 1 =yes
--Q19. How many patients experience exercise-induced angina?
SELECT "exang", COUNT(*) AS patient_count
FROM "Heart_Data"
GROUP BY "exang";

--Q20. What percentage of patients with exercise-induced angina have heart disease?
SELECT "exang",COUNT(*) AS total_patients,
  SUM(CASE WHEN "Target" = 1 THEN 1 ELSE 0 END) AS heart_cases,
    ROUND(100 * SUM(CASE WHEN "Target" = 1 THEN 1 ELSE 0 END) / COUNT(*),
        2 ) AS heart_percentage
FROM "Heart_Data"
GROUP BY "exang";

--Q21. Does heart disease differ by both gender AND chest pain type?
SELECT "sex","Chest Pain Type",
    COUNT(*) AS total_patients,
    SUM(CASE WHEN "Target" = 1 THEN 1 ELSE 0 END) AS heart_disease_cases
FROM "Heart_Data"
GROUP BY "sex", "Chest Pain Type"
ORDER BY "sex", "Chest Pain Type";

--Q22.What characteristics are more common among patients with heart disease?
SELECT "Target",
    COUNT(*) AS patients,
    ROUND(AVG("Age"), 2) AS avg_age,
    ROUND(AVG("trestbloodsugar"), 2) AS avg_blood_pressure,
    ROUND(AVG(" Cholesterol"), 2) AS avg_cholesterol,
    ROUND(AVG("Thalassemia"), 2) AS avg_max_heart_rate,
   ROUND(AVG("oldpeak")::numeric, 2) as avg_oldpeak
FROM "Heart_Data"
GROUP BY "Target";