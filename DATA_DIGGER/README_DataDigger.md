# 🔎 DataDigger --- Customer & Order Management System

> A beginner-friendly MySQL project for managing customers, orders,
> products, and order line items --- and exploring the data with SQL
> queries.

![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-336791)
![Project](https://img.shields.io/badge/Project-DataDigger-6C63FF)

------------------------------------------------------------------------

## 📌 About the Project

**DataDigger** is a relational database project built in MySQL. It
stores customer information, tracks customer orders, maintains a product
catalogue, and records the products and quantities included in each
order.

The project demonstrates how related tables work together through
**primary keys, foreign keys, CRUD operations, aggregate functions,
filtering, sorting, and multi-table JOINs**.

## ✨ Features

-   👤 **Customer management** --- store customer names, email
    addresses, and locations.
-   🧾 **Order tracking** --- record order dates, customer references,
    and order totals.
-   📦 **Product catalogue** --- maintain product prices and stock
    quantities.
-   🧩 **Order details** --- connect orders with products, quantities,
    and subtotals.
-   🔍 **Data filtering** --- use `WHERE`, `BETWEEN`, and date-based
    conditions.
-   📊 **Data analysis** --- calculate `MAX`, `MIN`, `AVG`, and `SUM`.
-   🔗 **Relational reporting** --- combine four tables using `JOIN`.
-   📈 **Top products** --- find the most frequently ordered products.

## 🗂️ Database Structure

The database is named `DataDigger` and contains four tables:

  Table            Purpose
  ---------------- -------------------------------------------------
  `Customers`      Customer details
  `Orders`         Orders placed by customers
  `Products`       Product names, prices, and stock
  `OrderDetails`   Products and quantities belonging to each order

### 🔗 Relationships

-   One customer can have multiple orders.
-   One order can contain multiple order-detail records.
-   One product can appear in multiple order-detail records.

`Orders.CustomerID` references `Customers.CustomerID`.\
`OrderDetails.OrderID` references `Orders.OrderID`.\
`OrderDetails.ProductID` references `Products.ProductID`.

## 🛠️ Technologies Used

-   **MySQL** --- relational database management system
-   **MySQL Workbench** --- SQL editor and database interface
-   **SQL** --- database definition, data manipulation, and queries

## 🚀 Getting Started

### 1. Install and open MySQL Workbench

Make sure your MySQL Server is running, then open MySQL Workbench and
connect to your local server.

### 2. Open the SQL script

Open `DATA_DIGGER.sql` in a Workbench SQL tab.

### 3. Execute the script

Run the script from top to bottom using the lightning-bolt **Execute**
button. It creates the database and tables, inserts sample records,
performs updates and deletions, and runs the analysis queries.

### 4. Check the database

Refresh the **SCHEMAS** panel. Expand `DataDigger` → **Tables** to view
the four tables. You can inspect their contents with `SELECT` queries.

> ⚠️ The script contains `CREATE DATABASE DataDigger;` and sample
> `INSERT`, `UPDATE`, and `DELETE` statements. If you run it again, it
> may fail because the database/tables already exist, or the data may be
> changed again. Use a fresh schema or reset the project data before
> rerunning.

## 🧠 SQL Concepts Demonstrated

  -----------------------------------------------------------------------
  Concept                             Used for
  ----------------------------------- -----------------------------------
  `CREATE DATABASE`, `CREATE TABLE`   Creating the database and its
                                      structure

  `PRIMARY KEY`, `AUTO_INCREMENT`     Unique row identification

  `FOREIGN KEY`                       Maintaining relationships between
                                      tables

  `INSERT`                            Adding sample records

  `SELECT`, `WHERE`                   Retrieving and filtering records

  `UPDATE`, `DELETE`                  Modifying and removing records

  `ORDER BY`, `BETWEEN`               Sorting and range filtering

  `CURDATE()`, `INTERVAL`             Date-based filtering and sample
                                      order dates

  `MAX()`, `MIN()`, `AVG()`, `SUM()`  Aggregate calculations

  `COUNT()`, `GROUP BY`               Counting and grouping records

  `JOIN`                              Producing a combined
                                      customer-order-product report

  `LIMIT`                             Restricting the number of returned
                                      rows
  -----------------------------------------------------------------------

## 📸 Output Screenshots

<img width="515" height="171" alt="Screenshot 2026-12-13 113503" src="https://github.com/user-attachments/assets/25bac72d-5b4c-480c-98e3-9f7e45bd397a" />


<img width="522" height="128" alt="Screenshot 2026-12-13 114105" src="https://github.com/user-attachments/assets/ffab5b44-c79c-4122-98e6-581390ab6be7" />

<img width="507" height="128" alt="Screenshot 2026-12-13 114119" src="https://github.com/user-attachments/assets/23755c20-3f39-450b-b72f-a209176d4949" />

<img width="532" height="118" alt="Screenshot 2026-12-13 114134" src="https://github.com/user-attachments/assets/dfbc830b-100b-44dc-b6d5-a39e8fb750ae" />

<img width="531" height="150" alt="Screenshot 2026-12-13 114148" src="https://github.com/user-attachments/assets/af0da486-31aa-4b00-9328-74918c6ec1ac" />

<img width="502" height="178" alt="Screenshot 2026-12-13 114259" src="https://github.com/user-attachments/assets/95bc9a56-9fd1-4fa7-8250-1c82a86d829f" />

<img width="447" height="173" alt="Screenshot 2026-12-13 114312" src="https://github.com/user-attachments/assets/68cabca4-cf43-426e-a59c-4802ede74caa" />


## 🎬 Demo Video

## 📁 Project Files

``` text
DataDigger/
│
├── DATA_DIGGER.sql
├── README.md
└── data_digger_screenshots/
    ├── customers.png
    ├── products.png
    ├── orders.png
    ├── order_details.png
    └── joined_report.png
```

## 🎯 Learning Outcomes

By completing DataDigger, you practise designing a relational database,
defining table relationships, manipulating records, analysing data with
aggregate functions, and generating reports from multiple related
tables.

------------------------------------------------------------------------

⭐ **If you found this project useful, consider giving the repository a
star!**
