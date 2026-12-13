# 🔄 DataTransformer

> 🗄️ A hands-on MySQL project covering database design, sample data, joins, subqueries, date and string functions, window functions, and conditional logic.

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Queries-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Complete-success?style=for-the-badge)

---

## 📑 Table of Contents

- [✨ Overview](#-overview)
- [🗂️ Database Schema](#️-database-schema)
- [🚀 Getting Started](#-getting-started)
- [🧪 Queries and Outputs](#-queries-and-outputs)
- [🎬 Demo Video](#-demo-video)
- [🛠️ Tech Stack](#️-tech-stack)
- [📚 What I Learned](#-what-i-learned)
- [👤 Author](#-author)

---

## ✨ Overview

**DataTransformer** is a small relational database that models **customers**, **orders**, and **employees**. The included script creates the schema, inserts sample data, and runs a set of queries that show how SQL can transform raw data into useful insights.

| 🧩 Concept | 📝 Demonstrated In |
|---|---|
| 🏗️ Schema design and keys | Tables with primary keys and a foreign key |
| 🔗 Joins | Inner, left, right, and union |
| 🎯 Subqueries | Filtering rows above the average |
| 📅 Date functions | Year, month, day difference, and date formatting |
| 🔤 String functions | Concatenation, replace, upper, lower, and trim |
| 📊 Window functions | Running total and ranking |
| 🔀 Conditional logic | Case expressions for discounts and salary categories |

---

## 🗂️ Database Schema

| 📋 Table | 🔑 Columns | 🔗 Relationship |
|---|---|---|
| 👤 **Customers** | CustomerID (primary key), FirstName, LastName, Email, RegistrationDate | One customer can have many orders |
| 🧾 **Orders** | OrderID (primary key), CustomerID (foreign key), OrderDate, TotalAmount | Each order belongs to one customer |
| 💼 **Employees** | EmployeeID (primary key), FirstName, LastName, Department, HireDate, Salary | Stands alone |

---

## 🚀 Getting Started

### ✅ Prerequisites

- 🐬 MySQL 8.0 or later (or any MySQL-compatible server)
- 🧰 A client such as MySQL Workbench, DBeaver, or the MySQL command-line tool

### ▶️ Run the project

1. 🔐 Log in to your MySQL server.
2. 📂 Open and run the DATA_TRANSFORMER script file.
3. ✅ The database, tables, and sample data are created, and the queries run.

> 💡 **Tip:** The script creates a database named DataTransformer. If that name already exists on your server, delete it first or the script will stop with an error.

---

## 🧪 Queries and Outputs

### 📸 Screenshots

> 🖼️ Add your own screenshots to the docs/screenshots folder and they will appear here.

| # | 🔍 Step | 🖼️ Screenshot |
|---|---|---|
| 1 | 🏗️ Tables created | ![Tables](docs/screenshots/01-tables-created.png) |
| 2 | 📥 Sample data inserted | ![Data](docs/screenshots/02-sample-data.png) |
| 3 | 🔗 Join results | ![Joins](docs/screenshots/03-joins.png) |
| 4 | 📊 Window and case results | ![Window](docs/screenshots/04-window-case.png) |

---

### 1️⃣ 📋 Viewing the Data

Three queries display every row in the Customers, Orders, and Employees tables.

**👤 Customers**

| CustomerID | FirstName | LastName | Email | RegistrationDate |
|:---:|---|---|---|---|
| 1 | pratham | jadav | pratham.jadav@email.com | 2022-03-15 |
| 2 | Jane | patrick | jane.patrick@email.com | 2021-11-02 |

**🧾 Orders**

| OrderID | CustomerID | OrderDate | TotalAmount |
|:---:|:---:|---|---:|
| 101 | 1 | 2023-07-01 | 150.50 |
| 102 | 2 | 2023-07-03 | 200.75 |

---

### 2️⃣ 🔗 Joins

**🤝 Inner join:** shows only customers who have placed orders.

| OrderID | FirstName | LastName | OrderDate | TotalAmount |
|:---:|---|---|---|---:|
| 101 | pratham | jadav | 2023-07-01 | 150.50 |
| 102 | Jane | patrick | 2023-07-03 | 200.75 |

**⬅️ Left join:** shows every customer, along with their orders if they have any.

**➡️ Right join:** shows every order, along with its customer.

**🔀 Union:** combines the left and right join results and removes duplicates.

> 🧠 MySQL has no full outer join, so a left join combined with a right join through a union simulates one.

---

### 3️⃣ 🎯 Subqueries: Above-Average Values

- 🧾 **Orders above the average amount:** The average order is **175.63**, so only order **102** qualifies.
- 💼 **Employees above the average salary:** The average salary is **52,500**, so only **Susan Lee** qualifies.

---

### 4️⃣ 📅 Date Functions

**📆 Year and month:**

| OrderID | OrderDate | OrderYear | OrderMonth |
|:---:|---|:---:|:---:|
| 101 | 2023-07-01 | 2023 | 7 |
| 102 | 2023-07-03 | 2023 | 7 |

**🗓️ Formatted date:**

| OrderID | FormattedDate |
|:---:|---|
| 101 | 01-Jul-2023 |
| 102 | 03-Jul-2023 |

> ⏳ The days-since-order calculation changes every day, so it is not listed here.

---

### 5️⃣ 🔤 String Functions

**🏷️ Full name:**

| FullName |
|---|
| pratham jadav |
| Jane patrick |

**🔠 Upper and lower case:**

| UpperName | LowerName |
|---|---|
| PRATHAM | jadav |
| JANE | patrick |

> 🔁 The name replacement runs without error, but no rows match, so names stay unchanged. The email trim removes stray spaces, and this sample data has none.

---

### 6️⃣ 📊 Window Functions

**💰 Running total:**

| OrderID | OrderDate | TotalAmount | RunningTotal |
|:---:|---|---:|---:|
| 101 | 2023-07-01 | 150.50 | 150.50 |
| 102 | 2023-07-03 | 200.75 | 351.25 |

**🏅 Rank by amount:**

| OrderID | TotalAmount | OrderRank |
|:---:|---:|:---:|
| 102 | 200.75 | 🥇 1 |
| 101 | 150.50 | 🥈 2 |

---

### 7️⃣ 🔀 Case Logic

**🏷️ Discount tiers:** amounts over 1000 get 10%, amounts over 500 get 5%, and everything else gets 0%.

| OrderID | TotalAmount | Discount |
|:---:|---:|:---:|
| 101 | 150.50 | 0% |
| 102 | 200.75 | 0% |

**🏢 Salary categories:** salaries of 55,000 or more are High, 50,000 or more are Medium, and everything else is Low.

| EmployeeID | FirstName | Salary | SalaryCategory |
|:---:|---|---:|:---:|
| 1 | Mark | 50,000.00 | 🟡 Medium |
| 2 | Susan | 55,000.00 | 🟢 High |

---

## 🎬 Demo Video

> 📹 **Watch the walkthrough:** *(add your video link here)*

[![Demo Video](docs/screenshots/demo-thumbnail.png)](https://your-video-link-here)

🎥 **Suggested recording outline (about 3 minutes):**

1. 🏗️ `0:00` Introduce the project and its schema
2. 📥 `0:30` Run the script and show the tables being created
3. 🔗 `1:00` Compare the inner, left, and right joins
4. 📊 `1:45` Show subqueries, window functions, and case logic
5. ✅ `2:30` Wrap up

---

## 🛠️ Tech Stack

- 🐬 MySQL
- 🧮 SQL
- 🧰 MySQL Workbench

---

## 📚 What I Learned

- 🧱 Designing tables with primary and foreign keys
- 🔗 Choosing the right join for the question being asked
- 🧮 Using subqueries and window functions for analysis
- 🧼 Cleaning and formatting text and dates in queries
- 🧭 Writing conditional logic with case expressions

---

## 👤 Author

**Pratham Jadav**
📧 pratham.jadav@email.com
💻 Computer Engineering Student

---

⭐ *If you found this helpful, please give it a star!* ⭐
