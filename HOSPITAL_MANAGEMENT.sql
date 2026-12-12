CREATE DATABASE Hospital_Management;

USE Hospital_Management;

CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender VARCHAR(20),
    phone_number VARCHAR(20),
    email VARCHAR(120) UNIQUE,
    address VARCHAR(255),
    registration_date DATE NOT NULL
);

CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    email VARCHAR(120) UNIQUE,
    available_days VARCHAR(100),
    consultation_fee DECIMAL(10,2),
    years_experience INT
);

CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,

    PRIMARY KEY (doctor_id, department_id),

    FOREIGN KEY (doctor_id)
    REFERENCES Doctors(doctor_id),

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,

    patient_id INT NOT NULL,

    doctor_id INT NOT NULL,

    appointment_date DATETIME NOT NULL,

    status ENUM(
        'Scheduled',
        'Completed',
        'Cancelled'
    ) DEFAULT 'Scheduled',

    FOREIGN KEY (patient_id)
    REFERENCES Patients(patient_id),

    FOREIGN KEY (doctor_id)
    REFERENCES Doctors(doctor_id)
);

CREATE TABLE Medical_Records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,

    patient_id INT NOT NULL,

    doctor_id INT NOT NULL,

    diagnosis VARCHAR(255),

    prescription TEXT,

    treatment_date DATE,

    admission_date DATE,

    discharge_date DATE,

    FOREIGN KEY (patient_id)
    REFERENCES Patients(patient_id),

    FOREIGN KEY (doctor_id)
    REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,

    patient_id INT NOT NULL,

    appointment_id INT NOT NULL,

    amount DECIMAL(10,2),

    payment_status ENUM(
        'Paid',
        'Pending',
        'Cancelled'
    ),

    payment_date DATE,

    FOREIGN KEY (patient_id)
    REFERENCES Patients(patient_id),

    FOREIGN KEY (appointment_id)
    REFERENCES Appointments(appointment_id)
);

SHOW TABLES;

INSERT INTO Patients
(name, dob, gender, phone_number, email, address, registration_date)
VALUES
('Aarav Shah', '2001-04-12', 'Male', '9876500001',
 'aarav@example.com', 'Adajan, Surat', '2025-01-10'),

('Diya Patel', '1998-08-21', 'Female', '9876500002',
 'diya@example.com', 'Vesu, Surat', '2025-02-15'),

('Rohan Mehta', '1985-11-02', 'Male', '9876500003',
 'rohan@example.com', 'Varachha, Surat', '2025-03-20'),

('Mira Desai', '1992-06-18', 'Female', '9876500004',
 'mira@example.com', 'Piplod, Surat', '2025-04-05'),

('Kabir Joshi', '1979-01-30', 'Male', '9876500005',
 'kabir@example.com', 'City Light, Surat', '2025-05-12');
 
INSERT INTO Doctors
(name, specialization, phone_number, email,
 available_days, consultation_fee, years_experience)
VALUES
('Dr. Neha Rao', 'Cardiology', '9876510001',
 'neha@hospital.com', 'Mon,Wed,Fri', 1200, 18),

('Dr. Arjun Shah', 'Neurology', '9876510002',
 'arjun@hospital.com', 'Tue,Thu,Sat', 1500, 9),

('Dr. Isha Mehta', 'Dermatology', '9876510003',
 'isha@hospital.com', 'Mon,Tue,Fri', 900, 4),

('Dr. Dev Patel', 'Orthopedics', '9876510004',
 'dev@hospital.com', 'Wed,Thu,Sat', 1100, 13),

('Dr. Sara Khan', 'Cardiology', '9876510005',
 'sara@hospital.com', 'Mon,Thu,Fri', 1300, 7);
 
 INSERT INTO Departments (department_name)
VALUES
('Cardiology'),
('Neurology'),
('Dermatology'),
('Orthopedics');

INSERT INTO Doctor_Department
(doctor_id, department_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 1);

INSERT INTO Appointments
(patient_id, doctor_id, appointment_date, status)
VALUES
(1, 1, '2025-06-01 10:00:00', 'Completed'),
(2, 2, '2025-06-02 11:00:00', 'Completed'),
(3, 3, '2025-06-03 12:00:00', 'Scheduled'),
(4, 4, '2025-06-04 14:00:00', 'Cancelled'),
(5, 1, '2025-06-05 10:30:00', 'Completed'),
(1, 3, '2025-07-10 09:30:00', 'Completed'),
(2, 5, '2025-07-12 13:00:00', 'Scheduled');

INSERT INTO Medical_Records
(patient_id, doctor_id, diagnosis, prescription,
 treatment_date, admission_date, discharge_date)
VALUES
(1, 1, 'Hypertension', 'Regular BP monitoring',
 '2025-06-01', '2025-06-01', '2025-06-03'),

(2, 2, 'Migraine', 'Prescribed medication',
 '2025-06-02', NULL, NULL),

(3, 3, 'Skin allergy', 'Topical cream',
 '2025-06-03', NULL, NULL),

(4, 4, 'Knee pain', 'Physiotherapy',
 '2025-06-04', '2025-06-04', '2025-06-08'),

(5, 1, 'Chest discomfort', 'Follow-up advised',
 '2025-06-05', '2025-06-05', '2025-06-06'),

(1, 3, 'Eczema', 'Moisturizing treatment',
 '2025-07-10', NULL, NULL);
 
 INSERT INTO Billing
(patient_id, appointment_id, amount,
 payment_status, payment_date)
VALUES
(1, 1, 1200, 'Paid', '2025-06-01'),
(2, 2, 1500, 'Paid', '2025-06-02'),
(3, 3, 900, 'Pending', NULL),
(4, 4, 1100, 'Cancelled', NULL),
(5, 5, 1200, 'Paid', '2025-06-05'),
(1, 6, 900, 'Paid', '2025-07-10'),
(2, 7, 1300, 'Pending', NULL);

SELECT * FROM Patients;
SELECT * FROM Doctors;
SELECT * FROM Departments;
SELECT * FROM Doctor_Department;
SELECT * FROM Appointments;
SELECT * FROM Medical_Records;
SELECT * FROM Billing;

INSERT INTO Patients
(name, gender, phone_number, address, registration_date)
VALUES
('Nisha Parmar', 'Female', '9876500006',
 'Pal, Surat', CURDATE());
 
 SELECT * FROM Patients;
 
UPDATE Patients
SET address = 'Athwa, Surat'
WHERE patient_id = 1; 

DELETE FROM Billing
WHERE appointment_id IN (
    SELECT appointment_id
    FROM (
        SELECT appointment_id
        FROM Appointments
        WHERE status = 'Cancelled'
        AND appointment_date <
        DATE_SUB(NOW(), INTERVAL 6 MONTH)
    ) AS old_appointments
);

DELETE FROM Appointments
WHERE status = 'Cancelled'
AND appointment_date <
DATE_SUB(NOW(), INTERVAL 6 MONTH);

SET SQL_SAFE_UPDATES = 0

SELECT *
FROM Patients
WHERE registration_date >=
DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

SELECT patient_id, SUM(amount) AS total_amount
FROM Billing
GROUP BY patient_id
ORDER BY total_amount DESC
LIMIT 5;

SELECT *
FROM Doctors
WHERE consultation_fee > 1000;

SELECT *
FROM Appointments
WHERE status = 'Scheduled'
AND doctor_id = 3;

SELECT *
FROM Doctors
WHERE specialization = 'Cardiology'
OR specialization = 'Neurology';

SELECT *
FROM Patients p
WHERE NOT EXISTS (
    SELECT 1
    FROM Appointments a
    WHERE a.patient_id = p.patient_id
    AND a.appointment_date >=
    DATE_SUB(NOW(), INTERVAL 1 YEAR)
);

SELECT *
FROM Doctors
ORDER BY specialization ASC;

SELECT doctor_id,
COUNT(DISTINCT patient_id) AS total_patients
FROM Appointments
GROUP BY doctor_id;

SELECT d.department_name,
SUM(b.amount) AS total_revenue
FROM Departments d
JOIN Doctor_Department dd
ON d.department_id = dd.department_id
JOIN Doctors doc
ON dd.doctor_id = doc.doctor_id
JOIN Appointments a
ON doc.doctor_id = a.doctor_id
JOIN Billing b
ON a.appointment_id = b.appointment_id
WHERE b.payment_status = 'Paid'
GROUP BY d.department_name;

SELECT SUM(amount) AS total_revenue
FROM Billing
WHERE payment_status = 'Paid';

SELECT doctor_id,
COUNT(*) AS total_appointments
FROM Appointments
GROUP BY doctor_id
ORDER BY total_appointments DESC
LIMIT 1;

SELECT AVG(consultation_fee)
FROM Doctors;

ALTER TABLE Appointments
ADD CONSTRAINT fk_patient
FOREIGN KEY (patient_id)
REFERENCES Patients(patient_id);

SELECT doc.name, dep.department_name
FROM Doctors doc
INNER JOIN Doctor_Department dd
ON doc.doctor_id = dd.doctor_id
INNER JOIN Departments dep
ON dd.department_id = dep.department_id;

SELECT p.name, a.appointment_id
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id
AND a.status = 'Completed';

SELECT a.appointment_id, b.amount
FROM Billing b
RIGHT JOIN Appointments a
ON b.appointment_id = a.appointment_id;

SELECT p.patient_id, p.name, a.appointment_id
FROM Patients p
LEFT JOIN Appointments a
ON p.patient_id = a.patient_id

UNION

SELECT p.patient_id, p.name, a.appointment_id
FROM Patients p
RIGHT JOIN Appointments a
ON p.patient_id = a.patient_id;

SELECT *
FROM Doctors
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Medical_Records
    GROUP BY doctor_id
    HAVING COUNT(DISTINCT patient_id) > 50
);

SELECT patient_id, SUM(amount) AS total_spent
FROM Billing
GROUP BY patient_id
ORDER BY total_spent DESC
LIMIT 1;

SELECT *
FROM Appointments
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Doctors
    WHERE specialization = 'Dermatology'
);

SELECT MONTH(appointment_date) AS month,
COUNT(*) AS total_visits
FROM Appointments
GROUP BY MONTH(appointment_date);

SELECT patient_id,
DATEDIFF(discharge_date, admission_date)
AS stay_duration
FROM Medical_Records;

SELECT DATE_FORMAT(
treatment_date, '%d-%m-%Y'
)
FROM Medical_Records;

SELECT UPPER(name)
FROM Patients;

SELECT TRIM(name)
FROM Doctors;

SELECT COALESCE(
NULLIF(TRIM(phone_number), ''),
'Not Available'
)
FROM Patients;

SELECT doctor_id, doctor_name, patient_count,

RANK() OVER (
ORDER BY patient_count DESC
) AS doctor_rank

FROM (
    SELECT d.doctor_id,
    d.name AS doctor_name,
    COUNT(DISTINCT mr.patient_id) AS patient_count

    FROM Doctors d

    LEFT JOIN Medical_Records mr
    ON d.doctor_id = mr.doctor_id

    GROUP BY d.doctor_id, d.name
) AS doctor_stats;

SELECT appointment_id,
appointment_date,

COUNT(*) OVER (
ORDER BY appointment_date, appointment_id
) AS running_total

FROM Appointments;

SELECT p.patient_id,
p.name,
COUNT(mr.record_id) AS total_records,

CASE
    WHEN COUNT(mr.record_id) > 5
    THEN 'High'

    WHEN COUNT(mr.record_id) BETWEEN 3 AND 5
    THEN 'Medium'

    ELSE 'Low'
END AS Patient_Risk_Level

FROM Patients p

LEFT JOIN Medical_Records mr
ON p.patient_id = mr.patient_id

GROUP BY p.patient_id, p.name;

SELECT name, years_experience,

CASE
    WHEN years_experience > 15
    THEN 'Senior'

    WHEN years_experience BETWEEN 5 AND 15
    THEN 'Mid-Level'

    ELSE 'Junior'
END AS experience_category

FROM Doctors;