<div align="center">

# 🏥 Hospital Management System

### A relational MySQL database for managing patients, doctors, appointments, medical records & billing

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-7-success?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [📖 About the Project](#-about-the-project)
- [✨ Features](#-features)
- [🗂️ Database Schema](#️-database-schema)
- [🔗 ER Diagram](#-er-diagram)
- [🚀 Getting Started](#-getting-started)
- [📸 Output Screenshots](#-output-screenshots)
- [🧠 SQL Concepts Covered](#-sql-concepts-covered)
- [⚠️ Notes & Possible Improvements](#️-notes--possible-improvements)
- [📁 Project Structure](#-project-structure)

---

## 📖 About the Project

This project models the core operations of a hospital using a normalized **MySQL** database. It covers the full flow from **registering a patient → booking an appointment → recording diagnosis & treatment → generating a bill**, and includes a rich set of analytical queries for reports such as revenue per department, doctor rankings and patient risk levels.

> 🎯 Great for learning **DDL, DML, joins, subqueries, aggregate functions, window functions and CASE logic** in one realistic project.

---

## ✨ Features

| | Feature |
|---|---|
| 🧑‍🤝‍🧑 | Patient registration with contact details |
| 👨‍⚕️ | Doctor profiles with specialization, fees & experience |
| 🏢 | Department management (many-to-many with doctors) |
| 📅 | Appointment scheduling with status tracking |
| 📋 | Medical records: diagnosis, prescription, admission & discharge |
| 💰 | Billing with payment status tracking |
| 📊 | Analytics: revenue, rankings, monthly visits, stay duration |

---

## 🗂️ Database Schema

**Database name:** `Hospital_Management`

| # | Table | Purpose | Key Columns |
|---|-------|---------|-------------|
| 1 | 🧑 `Patients` | Patient details | `patient_id` (PK), `email` (UNIQUE) |
| 2 | 👨‍⚕️ `Doctors` | Doctor details & fees | `doctor_id` (PK), `specialization`, `consultation_fee` |
| 3 | 🏢 `Departments` | Hospital departments | `department_id` (PK), `department_name` (UNIQUE) |
| 4 | 🔗 `Doctor_Department` | Doctor ↔ Department mapping | Composite PK (`doctor_id`, `department_id`) |
| 5 | 📅 `Appointments` | Bookings | `patient_id` (FK), `doctor_id` (FK), `status` ENUM |
| 6 | 📋 `Medical_Records` | Diagnosis & treatment | `patient_id` (FK), `doctor_id` (FK) |
| 7 | 💳 `Billing` | Invoices | `patient_id` (FK), `appointment_id` (FK), `payment_status` ENUM |

---

## 🔗 ER Diagram

```mermaid
erDiagram
    PATIENTS ||--o{ APPOINTMENTS : books
    DOCTORS ||--o{ APPOINTMENTS : attends
    PATIENTS ||--o{ MEDICAL_RECORDS : has
    DOCTORS ||--o{ MEDICAL_RECORDS : writes
    APPOINTMENTS ||--o| BILLING : generates
    PATIENTS ||--o{ BILLING : pays
    DOCTORS ||--o{ DOCTOR_DEPARTMENT : works_in
    DEPARTMENTS ||--o{ DOCTOR_DEPARTMENT : contains

    PATIENTS {
        int patient_id PK
        varchar name
        date dob
        varchar gender
        varchar phone_number
        varchar email UK
        varchar address
        date registration_date
    }
    DOCTORS {
        int doctor_id PK
        varchar name
        varchar specialization
        varchar available_days
        decimal consultation_fee
        int years_experience
    }
    DEPARTMENTS {
        int department_id PK
        varchar department_name UK
    }
    DOCTOR_DEPARTMENT {
        int doctor_id PK, FK
        int department_id PK, FK
    }
    APPOINTMENTS {
        int appointment_id PK
        int patient_id FK
        int doctor_id FK
        datetime appointment_date
        enum status
    }
    MEDICAL_RECORDS {
        int record_id PK
        int patient_id FK
        int doctor_id FK
        varchar diagnosis
        text prescription
        date admission_date
        date discharge_date
    }
    BILLING {
        int invoice_id PK
        int patient_id FK
        int appointment_id FK
        decimal amount
        enum payment_status
        date payment_date
    }
```

---

## 🚀 Getting Started

### ✅ Prerequisites
- 🐬 MySQL Server 8.0+ (or MariaDB 10.5+)
- 🖥️ MySQL Workbench / DBeaver / MySQL CLI

### ▶️ Run the project

```bash
# 1️⃣ Clone the repository
git clone https://github.com/<your-username>/hospital-management.git
cd hospital-management

# 2️⃣ Run the script
mysql -u root -p < HOSPITAL_MANAGEMENT.sql
```

Or open `HOSPITAL_MANAGEMENT.sql` in **MySQL Workbench** and click ⚡ **Execute**.

---

## 📸 Output Screenshots

> 💡 Screenshots were captured after running the **complete script**, so they show the final state of the data (e.g. the old cancelled appointment has been cleaned up by the `DELETE` statements).

### 🏗️ 1. Tables Created
```sql
SHOW TABLES;
```
![Show Tables](screenshots/01_show_tables.png)

---

### 📥 2. Sample Data

<details open>
<summary><b>🧑 Patients</b></summary>

![Patients](screenshots/02_patients.png)
</details>

<details>
<summary><b>👨‍⚕️ Doctors</b></summary>

![Doctors](screenshots/03_doctors.png)
</details>

<details>
<summary><b>📅 Appointments</b></summary>

![Appointments](screenshots/04_appointments.png)
</details>

<details>
<summary><b>📋 Medical Records</b></summary>

![Medical Records](screenshots/05_medical_records.png)
</details>

<details>
<summary><b>💳 Billing</b></summary>

![Billing](screenshots/06_billing.png)
</details>

---

### 💰 3. Billing & Revenue Reports

**🏆 Top patients by total billing**

![Top Patients](screenshots/07_top_patients.png)

**🏢 Revenue by department (paid invoices only)**

![Department Revenue](screenshots/09_dept_revenue.png)

**💵 Total hospital revenue**

![Total Revenue](screenshots/10_total_revenue.png)

---

### 🔍 4. Filtering & Joins

**💎 Doctors with consultation fee above ₹1000**

![Fee Filter](screenshots/08_fee_over_1000.png)

**🔗 Doctors with their departments (INNER JOIN)**

![Doctor Department](screenshots/11_doctor_dept_join.png)

---

### 📈 5. Analytics

**📆 Monthly appointment count**

![Monthly Visits](screenshots/12_monthly_visits.png)

**🛏️ Hospital stay duration (DATEDIFF)**

![Stay Duration](screenshots/13_stay_duration.png)

---

### 🪟 6. Window Functions

**🥇 Doctor ranking by number of patients (`RANK()`)**

![Doctor Rank](screenshots/14_doctor_rank.png)

**🔢 Running total of appointments**

![Running Total](screenshots/15_running_total.png)

---

### 🧩 7. CASE Logic

**🚦 Patient risk level based on number of records**

![Patient Risk](screenshots/16_patient_risk.png)

**🎖️ Doctor experience category**

![Experience](screenshots/17_experience.png)

---

## 🧠 SQL Concepts Covered

| Category | Concepts |
|----------|----------|
| 🏗️ **DDL** | `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE`, constraints (PK, FK, UNIQUE, NOT NULL, ENUM, DEFAULT) |
| ✏️ **DML** | `INSERT`, `UPDATE`, `DELETE` (with nested subquery) |
| 🔎 **Filtering** | `WHERE`, `AND`, `OR`, `IN`, `NOT EXISTS`, `BETWEEN` |
| 📊 **Aggregation** | `SUM`, `COUNT`, `AVG`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT` |
| 🔗 **Joins** | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `UNION` (full outer join emulation) |
| 🧬 **Subqueries** | Nested & correlated subqueries, derived tables |
| 🪟 **Window Functions** | `RANK() OVER`, `COUNT() OVER` (running total) |
| 🧩 **Conditional Logic** | `CASE WHEN`, `COALESCE`, `NULLIF` |
| 🕒 **Date & String** | `CURDATE`, `NOW`, `DATE_SUB`, `DATEDIFF`, `DATE_FORMAT`, `MONTH`, `UPPER`, `TRIM` |

---

## ⚠️ Notes & Possible Improvements

- 🛠️ `SET SQL_SAFE_UPDATES = 0` needs a trailing semicolon (`;`), otherwise the next query is merged into it and fails.
- 🗑️ The `DELETE` statements use `NOW()`, so the result depends on the day you run the script (cancelled appointments older than 6 months are removed along with their bills).
- 🔁 `ALTER TABLE Appointments ADD CONSTRAINT fk_patient ...` creates a **duplicate** foreign key, since `patient_id` already references `Patients` in the `CREATE TABLE`. It can be removed.
- 👥 The query for doctors with more than 50 patients returns no rows with this small sample data.
- 🚀 Ideas: add indexes on `appointment_date` and `payment_status`, add `ON DELETE` rules, create views for reports, and add stored procedures for booking.

---

## 📁 Project Structure

```
🏥 hospital-management/
├── 📄 HOSPITAL_MANAGEMENT.sql   # Schema, sample data & queries
├── 📘 README.md                 # Project documentation
└── 📸 screenshots/              # Query output images
```

---

<div align="center">

⭐ If you found this project helpful, consider giving it a star! ⭐

Made with ❤️ and SQL

</div>
