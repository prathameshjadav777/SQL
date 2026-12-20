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

> 📸 Add your screenshots to the `docs/screenshots/` folder and update the links below.

| Screenshot | Preview |
|---|---|
| 🏗️ Database and table creation | ![Table creation](docs/screenshots/01-table-creation.png) |
| 🧑‍🎓 Students table output | ![Students output](docs/screenshots/02-students-output.png) |
| 📖 Course enrollment query | ![Course enrollment](docs/screenshots/03-course-enrollment.png) |
| 📊 Aggregate results | ![Aggregates](docs/screenshots/04-aggregates.png) |
| 🪟 Window function output | ![Window function](docs/screenshots/05-window-function.png) |

🔗 **Live links:** Add links to your hosted screenshots, GitHub Gist, or demo video here.

---

## 🛠️ Tech Stack

| Technology | Role |
|---|---|
| 🐬 **MySQL** | Database engine |
| 🗃️ **SQL (DDL and DML)** | Schema definition and data manipulation |
| 📐 **Mermaid** | ER diagram rendering on GitHub |

---

## 📄 License

This project is for **educational purposes**.
Feel free to learn from it, adapt it, and build on it. ⭐

---

<div align="center">

### ⭐ If you found this useful, consider giving it a star! ⭐

Made with ❤️ and lots of ☕ by **[Your Name]**

</div>
