-- 1. Date Dimension
CREATE TABLE dim_date (
    date_sk INT PRIMARY KEY,
    full_date DATE NOT NULL,
    year INT,
    quarter INT,
    month VARCHAR(20),
    day_name VARCHAR(20)
);

-- 2. Patient Dimension
CREATE TABLE dim_patient (
    patient_sk SERIAL PRIMARY KEY,
    patient_id VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    home_district VARCHAR(100)
);

-- 3. Doctor Dimension
CREATE TABLE dim_doctor (
    doctor_sk SERIAL PRIMARY KEY,
    doctor_id VARCHAR(50),
    doctor_name VARCHAR(100),
    specialty VARCHAR(100)
);

-- 4. Clinic Dimension
CREATE TABLE dim_clinic (
    clinic_sk SERIAL PRIMARY KEY,
    clinic_id VARCHAR(50),
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    province VARCHAR(100)
);

-- 5. Fact Table
CREATE TABLE fact_appointment (
    appointment_id VARCHAR(50) PRIMARY KEY,
    patient_sk INT REFERENCES dim_patient(patient_sk),
    doctor_sk INT REFERENCES dim_doctor(doctor_sk),
    clinic_sk INT REFERENCES dim_clinic(clinic_sk),
    date_sk INT REFERENCES dim_date(date_sk),
    wait_minutes INT,
    consultation_minutes INT,
    fee NUMERIC(10,2)
);