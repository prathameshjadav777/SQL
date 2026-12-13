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

<img width="308" height="133" alt="Screenshot 2026-12-13 131717" src="https://github.com/user-attachments/assets/f3db53b7-ac68-496a-ad27-9a575c4c7e4a" />
<img width="440" height="102" alt="Screenshot 2026-12-13 131400" src="https://github.com/user-attachments/assets/865a20a3-3e66-422d-a90d-2167ed480d3a" />
<img width="422" height="111" alt="Screenshot 2026-12-13 131323" src="https://github.com/user-attachments/assets/0f30fa99-3b7c-473f-9930-17cd2439aee7" />
<img width="285" height="95" alt="Screenshot 2026-12-13 131243" src="https://github.com/user-attachments/assets/3ddc2a88-5edd-4d4d-8e00-b79e944ed4bb" />
<img width="195" height="93" alt="Screenshot 2026-12-13 130840" src="https://github.com/user-attachments/assets/c8468be8-32d8-4c62-af0f-dfd37cc1d8b5" />
<img width="267" height="87" alt="Screenshot 2026-12-13 130736" src="https://github.com/user-attachments/assets/232154de-0751-4e24-9317-292270ac2be0" />
<img width="238" height="91" alt="Screenshot 2026-12-13 130632" src="https://github.com/user-attachments/assets/fb1d0255-d60e-492f-9892-ed91648edd92" />
<img width="338" height="95" alt="Screenshot 2026-12-13 130546" src="https://github.com/user-attachments/assets/1d29eaaa-a536-4f19-a1af-168b49ef1ecf" />
<img width="407" height="90" alt="Screenshot 2026-12-13 130512" src="https://github.com/user-attachments/assets/b7feecea-df66-44bf-b342-e3836cca9f9d" />
<img width="553" height="100" alt="Screenshot 2026-12-13 130429" src="https://github.com/user-attachments/assets/4dc3280e-8c95-4053-ae6f-a5c3dca763c1" />
<img width="386" height="98" alt="Screenshot 2026-12-13 130341" src="https://github.com/user-attachments/assets/9917cc74-b6a0-4060-a7d2-70570e7322c1" />
<img width="412" height="90" alt="Screenshot 2026-12-13 130225" src="https://github.com/user-attachments/assets/6a446b8d-aff0-4a21-9bb8-e48345dd28b3" />
<img width="372" height="86" alt="Screenshot 2026-12-13 130118" src="https://github.com/user-attachments/assets/1fe28cf8-72e7-44fc-b3aa-25dfaca55053" />
<img width="397" height="83" alt="Screenshot 2026-12-13 130019" src="https://github.com/user-attachments/assets/397c125a-dc43-443f-ab0b-3df3b8a9e689" />
<img width="475" height="87" alt="Screenshot 2026-12-13 125823" src="https://github.com/user-attachments/assets/3f312257-1ca6-4b96-ab7c-95c9ce2060de" />
<img width="560" height="116" alt="Screenshot 2026-12-13 125714" src="https://github.com/user-attachments/assets/4d367dc8-f5b5-49d2-ba28-36b7b805166e" />
<img width="418" height="98" alt="Screenshot 2026-12-13 125658" src="https://github.com/user-attachments/assets/72853479-c0d7-42ea-95b6-b749367d0da2" />
<img width="620" height="103" alt="Screenshot 2026-12-13 125636" src="https://github.com/user-attachments/assets/1dcac834-e8d6-4fcc-b836-9a6bef0f1540" />
<img width="591" height="147" alt="Screenshot 2026-12-13 131751" src="https://github.com/user-attachments/assets/e9978567-3de1-451b-97c7-1f277ec15075" />
<img width="446" height="130" alt="Screenshot 2026-12-13 131739" src="https://github.com/user-attachments/assets/d2a64b2b-87d1-42ea-9a89-84d4f897713d" />
<img width="657" height="113" alt="Screenshot 2026-12-13 131729" src="https://github.com/user-attachments/assets/091e612b-a4e5-4668-8f5d-8e6203729328" />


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


---

⭐ *If you found this helpful, please give it a star!* ⭐
