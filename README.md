<div align="center">
  <img src="https://raw.githubusercontent.com/microsoft/fluentui-emoji/main/assets/Hospital/3D/hospital_3d.png" alt="Hospital Logo" width="120" />
  <h1>🏥 Healthcare Clinic Data Warehouse</h1>
  <p><i>An Enterprise-Grade ETL Pipeline and Analytics Solution</i></p>

  <!-- Badges -->
  <p>
    <img src="https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>
    <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"/>
    <img src="https://img.shields.io/badge/Pandas-2C2D72?style=for-the-badge&logo=pandas&logoColor=white" alt="Pandas"/>
    <img src="https://img.shields.io/badge/Metabase-509EE3?style=for-the-badge&logo=metabase&logoColor=white" alt="Metabase"/>
  </p>
</div>

---

## 📑 Table of Contents
- [Project Overview](#-project-overview)
- [Data Architecture & Modeling](#-data-architecture--modeling)
- [ETL Pipeline Workflow](#-etl-pipeline-workflow)
- [Business Intelligence & OLAP](#-business-intelligence--olap)
- [Getting Started (Installation)](#-getting-started)
- [Visualizing the Data](#-metabase-dashboards)

---

## 📌 Project Overview
This repository contains a robust, end-to-end **Extract, Transform, Load (ETL)** pipeline designed for a healthcare clinic network. The system automates the ingestion of disparate medical records (appointments, doctors, patients, clinics), cleanses the data, and loads it into a highly optimized **Data Warehouse**. This enables stakeholders to perform complex Online Analytical Processing (OLAP) for strategic decision-making.

---

## 🏗️ Data Architecture & Modeling

The data warehouse utilizes a **Star Schema** topology to maximize query performance for analytical workloads.

`mermaid
erDiagram
    fact_appointment {
        VARCHAR appointment_id PK
        INT patient_sk FK
        INT doctor_sk FK
        INT clinic_sk FK
        INT date_sk FK
        INT wait_minutes
        INT consultation_minutes
        NUMERIC fee
    }
    dim_patient {
        INT patient_sk PK
        VARCHAR patient_id
        VARCHAR gender
    }
    dim_doctor {
        INT doctor_sk PK
        VARCHAR doctor_id
        VARCHAR specialty
    }
    dim_clinic {
        INT clinic_sk PK
        VARCHAR clinic_id
        VARCHAR city
    }
    dim_date {
        INT date_sk PK
        DATE full_date
        INT quarter
    }

    dim_patient ||--o{ fact_appointment : "Has"
    dim_doctor ||--o{ fact_appointment : "Consults"
    dim_clinic ||--o{ fact_appointment : "Hosts"
    dim_date ||--o{ fact_appointment : "Occurs on"
`

---

## 🚀 ETL Pipeline Workflow

The entire ETL orchestration is handled via Python in a modular Jupyter Notebook environment.

1. **Extract (E):** Raw data is ingested from unstructured .csv files representing legacy operational systems.
2. **Transform (T):**
   - **Data Cleansing:** Handling missing values, standardizing formats (e.g., standardizing medical specialties), and resolving anomalies (e.g., negative wait times).
   - **Surrogate Keys:** Sequential integer keys are generated to decouple the Data Warehouse from operational database constraints.
3. **Load (L):** The transformed data is staged into optimized .csv files and bulk-loaded into PostgreSQL using high-throughput \copy routines.

---

## 📊 Business Intelligence & OLAP

The warehouse supports multidimensional analysis implemented via advanced SQL:
- **Slice & Dice:** Precision filtering of revenue and patient volume by specific specialties and clinic branches.
- **Roll-Up:** Aggregating granular revenue data from individual doctors to broad medical specialties.
- **Drill-Down:** Navigating time hierarchies from Quarterly performance down to Monthly granularity.
- **Pivot:** Restructuring cross-sectional revenue streams to compare clinic branches side-by-side.

---

## ⚙️ Getting Started

### Prerequisites
- **Python 3.8+** (with pandas installed)
- **PostgreSQL 12+**
- **Jupyter Notebook**

### Installation & Execution
1. **Clone the repository:**
   `ash
   git clone https://github.com/sahas-hasaranga/data-warehouse-assignment-CW.git
   cd data-warehouse-assignment-CW/cw-c
   `
2. **Run the ETL Pipeline:** Execute all cells in ETL_Notebook.ipynb to process raw data and generate the dimensional CSVs inside the data/ folder.
3. **Initialize the Schema:** Run Script.sql in your PostgreSQL environment to create the Star Schema.
4. **Load Data:** Execute load_data.sql to populate the PostgreSQL data warehouse.
5. **Run Analytics:** Use olap_queries.sql to test the analytical capabilities.

---

## 📈 Metabase Dashboards
Below are snapshots of the interactive business intelligence dashboards connected to this data warehouse, visualizing KPIs like revenue streams, appointment volumes, and patient demographics.

<div align="center">
  <img src="assets/image1.png" width="48%" />
  <img src="assets/image2.png" width="48%" />
  <br><br>
  <img src="assets/image3.png" width="48%" />
  <img src="assets/image4.png" width="48%" />
</div>

<br>
<div align="center">
  <i>Developed by Sahas Hasaranga</i>
</div>

