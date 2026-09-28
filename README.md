# Healthcare Clinic Data Warehouse (ETL Pipeline)

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-2C2D72?style=for-the-badge&logo=pandas&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626.svg?&style=for-the-badge&logo=Jupyter&logoColor=white)

## 📌 Project Overview
This project implements an end-to-end Extract, Transform, Load (ETL) pipeline and Data Warehouse solution for a Healthcare Clinic network. The system processes raw, disparate medical records (appointments, doctors, patients, clinics) into a highly optimized **Star Schema** architecture, enabling complex Online Analytical Processing (OLAP) for business intelligence and strategic decision-making.

## 🏗️ Architecture & Data Modeling
The data warehouse is built using a **Star Schema** to ensure optimal query performance and intuitive data analysis.

*   **Fact Table:** act_appointment (Granularity: One row per appointment)
*   **Dimensions:** 
    *   dim_patient (Patient demographics and details)
    *   dim_doctor (Physician details and specialties)
    *   dim_clinic (Clinic locations and branches)
    *   dim_date (Generated temporal data for time-series analysis)

## 🚀 ETL Pipeline Workflow
The ETL process is orchestrated using Python and Pandas within a Jupyter environment.

1.  **Extract:** Raw data is ingested from unstructured CSV files (data/).
2.  **Transform:**
    *   **Data Cleansing:** Handling missing values, standardizing formats, and removing duplicates.
    *   **Surrogate Key Generation:** Sequential integer keys are generated for all dimensions (Doctors, Clinics, Patients, Date) to isolate the data warehouse from operational system changes.
    *   **Integration:** Fact table is populated by merging source operational IDs and replacing them with the newly generated Surrogate Keys.
3.  **Load:** The transformed analytical tables are exported and bulk-loaded into a **PostgreSQL** database using high-performance \copy commands.

## 📊 Analytical Capabilities (OLAP)
The data warehouse supports comprehensive multidimensional analysis, implemented via advanced SQL:
*   **Slice & Dice:** Filtering revenue and patient volume by specific specialties (e.g., Cardiology) and specific clinic branches.
*   **Roll-Up:** Aggregating granular revenue data from individual doctors up to their respective medical specialties.
*   **Drill-Down:** Navigating time hierarchies, transitioning from Quarterly revenue down to Monthly granularity.
*   **Pivot:** Restructuring the data to compare cross-sectional revenue streams between different clinic branches side-by-side.

## 📁 Repository Structure
`	ext
📦 data-warehouse-assignment-CW
 ┣ 📂 cw-c
 ┃ ┣ 📂 data                   # Raw and Processed CSV files
 ┃ ┣ 📜 ETL_Notebook.ipynb     # Python ETL pipeline (Data Cleaning & SK Generation)
 ┃ ┣ 📜 Script.sql             # DDL for Star Schema Tables
 ┃ ┣ 📜 load_data.sql          # PostgreSQL Bulk Load Scripts
 ┃ ┗ 📜 olap_queries.sql       # Advanced OLAP SQL Queries
 ┗ 📜 README.md
`

## 🛠️ Usage Instructions
1. Execute the ETL Pipeline: Run cw-c/ETL_Notebook.ipynb to process raw data and generate dimensional CSVs.
2. Initialize Schema: Execute cw-c/Script.sql in PostgreSQL to create the Star Schema.
3. Load Data: Run cw-c/load_data.sql to populate the data warehouse.
4. Run Analytics: Use cw-c/olap_queries.sql to extract business insights.

## 📈 Metabase Dashboards
Here are some of the key business intelligence dashboards generated from the Data Warehouse:

![Dashboard 1](assets/image1.png)
<br>
![Dashboard 2](assets/image2.png)
<br>
![Dashboard 3](assets/image3.png)
<br>
![Dashboard 4](assets/image4.png)
