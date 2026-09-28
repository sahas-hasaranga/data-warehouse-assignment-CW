-- 5.1 SLICE: Total appointments and revenue for 'Cardiology'
SELECT 
    d.specialty,
    COUNT(f.appointment_id) AS total_appointments,
    SUM(f.fee) AS total_revenue
FROM 
    fact_appointment f
JOIN 
    dim_doctor d ON f.doctor_sk = d.doctor_sk
WHERE 
    d.specialty = 'Cardiology'
GROUP BY 
    d.specialty;


SELECT 'dim_date' AS table_name, COUNT(*) AS row_count FROM dim_date
UNION ALL
SELECT 'dim_patient', COUNT(*) FROM dim_patient
UNION ALL
SELECT 'dim_doctor', COUNT(*) FROM dim_doctor
UNION ALL
SELECT 'dim_clinic', COUNT(*) FROM dim_clinic
UNION ALL
SELECT 'fact_appointment', COUNT(*) FROM fact_appointment;



-- 5.2 DICE
SELECT 
    d.specialty,
    c.clinic_name,
    COUNT(f.appointment_id) AS total_appointments,
    SUM(f.fee) AS total_revenue
FROM fact_appointment f
JOIN dim_doctor d ON f.doctor_sk = d.doctor_sk
JOIN dim_clinic c ON f.clinic_sk = c.clinic_sk
WHERE d.specialty = 'General Medicine' AND c.clinic_name = 'Lotus Care Colombo'
GROUP BY d.specialty, c.clinic_name;

--5.3 Roll Up
SELECT 
    d.specialty,
    d.doctor_name,
    SUM(f.fee) AS total_revenue
FROM fact_appointment f
JOIN dim_doctor d ON f.doctor_sk = d.doctor_sk
GROUP BY ROLLUP (d.specialty, d.doctor_name)
ORDER BY d.specialty, d.doctor_name;

--5.4 Drill Down

SELECT 
    dt.quarter,
    SUM(f.fee) AS total_revenue
FROM fact_appointment f
JOIN dim_date dt ON f.date_sk = dt.date_sk
GROUP BY dt.quarter
ORDER BY dt.quarter;

SELECT 
    dt.quarter,
    dt.month,
    SUM(f.fee) AS total_revenue
FROM fact_appointment f
JOIN dim_date dt ON f.date_sk = dt.date_sk
WHERE dt.quarter = 1
GROUP BY dt.quarter, dt.month
ORDER BY dt.month;

--5.5 Pivot
SELECT 
    d.specialty,
    SUM(CASE WHEN c.clinic_name = 'Lotus Care Colombo' THEN f.fee ELSE 0 END) AS "Colombo_Revenue",
    SUM(CASE WHEN c.clinic_name = 'Lotus Care Kandy' THEN f.fee ELSE 0 END) AS "Kandy_Revenue"
FROM fact_appointment f
JOIN dim_doctor d ON f.doctor_sk = d.doctor_sk
JOIN dim_clinic c ON f.clinic_sk = c.clinic_sk
GROUP BY d.specialty;