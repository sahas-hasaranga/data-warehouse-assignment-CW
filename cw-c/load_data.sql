\copy dim_date FROM 'C:/Users/ASUS VIVOBOOK/Desktop/data-warehouse-assignment-CW/cw-c/data/dim_date.csv' DELIMITER ',' CSV HEADER;

\copy dim_patient FROM 'C:/Users/ASUS VIVOBOOK/Desktop/data-warehouse-assignment-CW/cw-c/data/dim_patient.csv' DELIMITER ',' CSV HEADER;

\copy dim_doctor FROM 'C:/Users/ASUS VIVOBOOK/Desktop/data-warehouse-assignment-CW/cw-c/data/dim_doctor.csv' DELIMITER ',' CSV HEADER;

\copy dim_clinic FROM 'C:/Users/ASUS VIVOBOOK/Desktop/data-warehouse-assignment-CW/cw-c/data/dim_clinic.csv' DELIMITER ',' CSV HEADER;

\copy fact_appointment FROM 'C:/Users/ASUS VIVOBOOK/Desktop/data-warehouse-assignment-CW/cw-c/data/fact_appointment.csv' DELIMITER ',' CSV HEADER;

