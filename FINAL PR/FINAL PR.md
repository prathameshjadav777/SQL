# 🎓 University Course Management Database

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Complete-success?style=for-the-badge)
![License](https://img.shields.io/badge/License-Educational-blue?style=for-the-badge)

> A relational database for managing students, instructors, departments, courses, and enrollments, complete with sample data and a set of practical queries.

---

## 📚 Table of Contents

- [✨ Features](#-features)
- [🗂️ Database Schema](#️-database-schema)
- [⚙️ Setup](#️-setup)
- [🧪 Sample Data](#-sample-data)
- [🔍 Queries Included](#-queries-included)
- [🖼️ Output Screenshots](#️-output-screenshots)
- [🛠️ Tech Stack](#️-tech-stack)
- [📄 License](#-license)

---

## ✨ Features

- 🏛️ **Departments** management with unique names
- 🧑‍🎓 **Student** records with enrollment tracking
- 👩‍🏫 **Instructor** profiles linked to departments
- 📖 **Course** catalogue with credit validation
- 📝 **Enrollments** with a unique student-course constraint
- 🔗 Full **referential integrity** using foreign keys
- 📊 Analytical queries: joins, aggregates, subqueries, and window functions

---

## 🗂️ Database Schema

```mermaid
erDiagram
    DEPARTMENTS ||--o{ INSTRUCTORS : employs
    DEPARTMENTS ||--o{ COURSES : offers
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : has

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName UK
    }
    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        date BirthDate
        date EnrollmentDate
    }
    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        int DepartmentID FK
        decimal Salary
    }
    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

| Table | Purpose | Key Constraints |
|---|---|---|
| 🏛️ `Departments` | Academic departments | `DepartmentName` is `UNIQUE` |
| 🧑‍🎓 `Students` | Student information | `Email` is `UNIQUE` and `NOT NULL` |
| 👩‍🏫 `Instructors` | Faculty members | FK to `Departments`, `Salary` is required |
| 📖 `Courses` | Course catalogue | FK to `Departments`, `CHECK (Credits > 0)` |
| 📝 `Enrollments` | Student-course links | FK to `Students` and `Courses`, `UNIQUE (StudentID, CourseID)` |

---

## ⚙️ Setup

### Prerequisites
- 🐬 MySQL 8.0 or later
- 💻 A client such as MySQL Workbench, DBeaver, or the `mysql` CLI

### Installation

```bash
# 1. Clone or download the project
git clone https://github.com/your-username/university-course-management.git
cd university-course-management

# 2. Run the script in MySQL
mysql -u your_user -p < FINAL_PR.sql
```

> ⚠️ The script begins with `USE UniversityCourseManagement;`, so create the database first:
> ```sql
> CREATE DATABASE UniversityCourseManagement;
> ```

---

## 🧪 Sample Data

| Entity | Records | Highlights |
|---|---|---|
| 🏛️ Departments | 2 | Computer Science, Mathematics |
| 🧑‍🎓 Students | 12 | Enrolled across 2021 to 2024 |
| 👩‍🏫 Instructors | 2 | Alice Johnson (CS), Bob Lee (Math) |
| 📖 Courses | 6 | SQL, Data Structures, Database Systems, Linear Algebra, Networks, Statistics |
| 📝 Enrollments | 18 | Students spread across courses |

The script also includes **insert, select, update, and delete** tests on temporary records (IDs `99` and `199`) so that CRUD operations can be verified without affecting the main data.

---

## 🔍 Queries Included

| # | 🔎 Query Focus | 🧠 Concept Used |
|---|---|---|
| 1 | Students enrolled since 2023 | `WHERE` with dates |
| 2 | Mathematics courses | `JOIN` + `LIMIT` |
| 3 | Courses with more than 5 students | `GROUP BY` + `HAVING` |
| 4 | Students taking both SQL and Data Structures | `HAVING COUNT(DISTINCT ...)` |
| 5 | Average course credits | `AVG()` |
| 6 | Highest salary in Computer Science | `MAX()` + `JOIN` |
| 7 | Student count per department | `LEFT JOIN` + aggregation |
| 8 | Student-course listing | `INNER JOIN` |
| 9 | All students, with or without courses | `LEFT JOIN` |
| 10 | Students in popular courses (>10 students) | Subquery with `IN` |
| 11 | Enrollment year extraction | `YEAR()` |
| 12 | Instructor full names | `CONCAT()` |
| 13 | Running enrollment total | Window function `COUNT() OVER` |
| 14 | Senior or junior classification | `CASE` + `DATE_SUB()` |

---

## 🖼️ Output Screenshots
<img width="497" height="247" alt="Screenshot 2026-12-20 123932" src="https://github.com/user-attachments/assets/f018f33a-3fb2-4ee9-9fcf-8ab5bd6a8655" />
<img width="587" height="240" alt="Screenshot 2026-12-20 123903" src="https://github.com/user-attachments/assets/a2460fab-1e53-44a0-a104-f7ebbe80958f" />
<img width="257" height="90" alt="Screenshot 2026-12-20 123834" src="https://github.com/user-attachments/assets/f0f791e9-3e28-4dc2-8cc9-8a7b58f83515" />
<img width="530" height="241" alt="Screenshot 2026-12-20 123812" src="https://github.com/user-attachments/assets/46212df9-ee88-4f0e-81fc-6e63d6e893d1" />
<img width="312" height="247" alt="Screenshot 2026-12-20 123748" src="https://github.com/user-attachments/assets/9b11cca6-5514-47b4-9284-b8d2e314aac6" />
<img width="388" height="250" alt="Screenshot 2026-12-20 123718" src="https://github.com/user-attachments/assets/081665da-db99-4574-a04b-5efe163c6542" />
<img width="437" height="242" alt="Screenshot 2026-12-20 123649" src="https://github.com/user-attachments/assets/daaeb7c6-4f50-47dc-a035-e7b64753a0c9" />
<img width="393" height="80" alt="Screenshot 2026-12-20 123621" src="https://github.com/user-attachments/assets/e9d8fab0-7b2a-41ba-90a2-51135553d86f" />
<img width="173" height="60" alt="Screenshot 2026-12-20 123555" src="https://github.com/user-attachments/assets/0f63b5bd-605c-4ee6-b529-910b8ec564ff" />
<img width="217" height="55" alt="Screenshot 2026-12-20 123531" src="https://github.com/user-attachments/assets/fe152781-22e3-4e58-84dc-b6c634b1be03" />
<img width="317" height="242" alt="Screenshot 2026-12-20 123503" src="https://github.com/user-attachments/assets/f3d0b8d1-cf97-496f-837e-29540eed5369" />
<img width="307" height="166" alt="Screenshot 2026-12-20 123430" src="https://github.com/user-attachments/assets/c1e725af-7c82-4437-b18f-4db17b528e8d" />

---

## 🛠️ Tech Stack

| Technology | Role |
|---|---|
| 🐬 **MySQL** | Database engine |
| 🗃️ **SQL (DDL and DML)** | Schema definition and data manipulation |
| 📐 **Mermaid** | ER diagram rendering on GitHub |

---


---

<div align="center">



</div>
