# ❤️ Heart Disease Analysis Dashboard | Python - SQL - Power BI

## 📌 Project Overview

This project focuses on analyzing heart disease data using **Microsoft Power BI** to identify patterns, explore patient characteristics, and compare health measurements between records with and without heart disease.

The goal is to transform raw healthcare data into meaningful insights through interactive visualizations, DAX measures, and a three-page analytical dashboard.

The dashboard helps explore how factors such as age, gender, chest pain type, cholesterol, resting blood pressure, maximum heart rate, and exercise-induced angina vary across disease-status groups.

## 🎯 Project Objectives

- Analyze the distribution of heart disease and non-heart disease records.
- Understand the age and gender distribution of patients.
- Compare health measurements between disease-status groups.
- Explore patterns across chest pain types and exercise angina.
- Calculate disease-status percentages across different patient groups.
- Build an interactive, easy-to-understand Power BI dashboard.

## 🛠️ Tools & Technologies

- **Microsoft Power BI Desktop** – Dashboard development and data visualization.
- **Power Query** – Data cleaning and transformation.
- **DAX (Data Analysis Expressions)** – Measures and calculated columns.
- **CSV** – Dataset format.

## 📊 Dashboard Structure

The dashboard consists of two analytical pages.

### 1. Heart Disease Overview

This page provides a high-level summary of the dataset.

**Key Performance Indicators (KPIs):**
- Total Records
- Disease Cases
- Disease Percentage
- Average Age

**Visualizations:**
- Disease Status Distribution – Donut Chart
- Disease Status by Age Group – Clustered Column Chart
- Disease Status by Chest Pain Type – Clustered Bar Chart

**Interactive Filters:**
- Gender
- Age Group
- Chest Pain Type

**Analytical Questions:**
- How many records belong to each disease-status group?
- How is disease status distributed across age groups?
- How do disease-status counts vary across chest pain categories?

### 2. Patient Profile & Health Measurements

This page compares average health measurements between records with and without heart disease.

**Visualizations:**
- Average Cholesterol by Disease Status
- Average Resting Blood Pressure by Disease Status
- Average Maximum Heart Rate by Disease Status
- Average Oldpeak by Disease Status
- Exercise Angina by Disease Status – Stacked Bar Chart

**Analytical Questions:**
- Which group has the higher average cholesterol?
- How does average resting blood pressure differ?
- How do maximum heart rate measurements compare?
- How does average Oldpeak differ between groups?
- How many records report exercise-induced angina?

**Analytical Questions:**
- Which age groups have higher observed disease rates?
- How do disease rates compare across gender categories?
- Which chest pain categories have different disease rates?
- How does exercise angina relate to disease-status distribution?
- How do age and gender combinations compare?

## 🧮 DAX Measures

The project uses DAX measures to calculate important analytical values.

| Measure | Purpose |
|---|---|
| Total Records | Counts all records |
| Disease Cases | Counts records with Target = 1 |
| No Disease Cases | Counts records with Target = 0 |
| Disease Percentage | Calculates the percentage of disease cases |
| Average Age | Calculates average patient age |
| Average Cholesterol | Calculates average cholesterol |
| Average Resting BP | Calculates average resting blood pressure |
| Average Max Heart Rate | Calculates average maximum heart rate |
| Average Oldpeak | Calculates average Oldpeak |
| Disease Rate | Calculates the percentage of disease cases within the current group |


## 📂 Repository Structure

```text
Heart-Disease-Analysis/
│
├── Dataset/
│   └── Heart_Disease_Cleaned.csv
│
├── PowerBI/
│   └── Heart_Disease_Analysis.pbix
│
├── Screenshots/
│   ├── Overview.png
│   ├── Patient_Profile.png
│   └── Patterns_Analysis.png
│
└── README.md
```

*Note: Add the files and screenshots to these folders when uploading your project.*

## 🔍 Data Preparation

The dataset was inspected and prepared before analysis.

The initial inspection identified:
- 1,025 rows in the original dataset.
- 723 exact duplicate rows.
- 302 rows after removing exact duplicates.
- No missing values were identified during the earlier inspection.

Duplicate removal should be documented and validated against the dataset's source before treating the cleaned data as the definitive analytical population.

## 💡 Key Learning Outcomes

Through this project, I practiced:

- Importing and preparing data using Power Query.
- Creating DAX measures and calculated columns.
- Understanding the difference between counts, averages, and percentages.
- Choosing appropriate visualizations for analytical questions.
- Designing multi-page interactive dashboards.
- Comparing groups and interpreting patterns in data.
- Presenting findings in a clear and structured way.

## ⚠️ Important Note

This project is intended for educational and exploratory data analysis purposes only.

The dashboard identifies patterns and associations within the dataset. It does not provide medical diagnoses, establish causation, or replace professional medical advice.

The interpretation of coded variables such as gender, chest pain type, and disease status depends on the dataset's original data dictionary.

## 👨‍💻 Project Status

**Project:** Heart Disease Analysis Dashboard

**Status:** Power BI Dashboard Project

**Focus:** Data Cleaning | DAX | Data Visualization | Exploratory Data Analysis

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.
