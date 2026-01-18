# Delivery Database Management System 📦

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Database: MariaDB](https://img.shields.io/badge/Database-MariaDB-003545.svg?logo=mariadb)](https://mariadb.org/)
[![Analytics: Power BI](https://img.shields.io/badge/Analytics-Power_BI-F2C811.svg?logo=powerbi)](https://powerbi.microsoft.com/)
[![Language: SQL](https://img.shields.io/badge/Language-SQL-005C84.svg?logo=mysql)](https://www.mysql.com/)
[![Language: Python](https://img.shields.io/badge/Language-Python-3776AB.svg?logo=python)](https://www.python.org/)

A comprehensive database and analytics project simulating a supply chain and delivery management system. Built with **MariaDB**, managed via **HeidiSQL**, populated with a Python script, and analyzed with **Power BI**.

This project demonstrates skills in relational database design, advanced SQL querying, data generation, and business intelligence visualization.

## 📖 Table of Contents
- [About The Project](#about-the-project)
- [Key Features](#key-features)
- [Database Schema](#database-schema)
- [Advanced Database Features](#advanced-database-features)
- [Project Files](#project-files)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Usage & Data Analysis](#usage--data-analysis)
- [User Roles & Permissions](#user-roles--permissions)
- [License & Portfolio Note](#license--portfolio-note)
- [Contact](#contact)

## 🎯 About The Project
The **Delivery Database Management System** is a full-stack data project designed to model, populate, and analyze a functional supply chain ecosystem. It encompasses the entire flow from suppliers and products to customer orders and delivery statuses.

Created as a portfolio piece, this project showcases practical implementation of:
- **Relational Database Design**: A normalized schema with 9 core tables and defined relationships
- **Advanced SQL Operations**: Utilizing triggers, stored functions, complex constraints, and queries
- **Programmatic Data Workflows**: Using Python (`wgranie_rekordow.py`) to generate and insert large-scale, realistic test data (10,000 records)
- **Business Intelligence**: Translating raw database data into actionable visual insights using Power BI

## ✨ Key Features
- **Complete Relational Model**: Tracks suppliers, customers, employees, products, orders, and delivery statuses
- **Data Integrity Enforcement**: Uses `CHECK` constraints, `ENUM` types, and multiple triggers to ensure business logic
- **Automated Business Logic**: Implements triggers for real-time stock updates, order value calculation, and data validation
- **Programmable Components**: Includes a custom SQL function to calculate order values
- **Automated Data Generation**: A Python script that populates the database with 10,000 realistic records
- **Data Visualization Dashboard**: Interactive Power BI reports (`Część_analityczna_wizualna`) for visual analysis
- **Role-Based Security Model**: A well-defined permission structure for Admin, Employee, Customer, and External users

## 🗺️ Database Schema
The system's core is built around nine interconnected tables. Below is a summary based on the final structure from `struktura.sql`:

| Table | Description | Key Columns & Constraints |
|-------|-------------|---------------------------|
| **`dostawcy`** | Supplier companies | `id`, `nazwa`, `miasto`, `ulica`, `nr_budynku`, contact info. Primary Key: `id` |
| **`klienci`** | Customers. A default "Anonymous" client (id=1) exists for referential integrity | `id`, `imie`, `nazwisko`, address, contact info. Primary Key: `id` |
| **`pracownicy`** | Employees (internal or supplier-associated) | `id`, `imie`, `nazwisko`, `email`, `telefon`. Primary Key: `id` |
| **`produkty`** | Master product catalog | `id`, `nazwa`, `opis`, `cena`, `ilosc`. Primary Key: `id`. **Constraints:** `cena > 0`, `ilosc >= 0` |
| **`zamowienia`** | Customer order headers | `id`, `id_klienta`, `data_zamowienia`, `laczna_wartosc`. Primary/Foreign Key: `id`. **Trigger:** Prevents past dates, sets default value |
| **`elementy_zamowienia`** | Order line items (Junction table) | `id_zamowienia`, `id_produktu`. Foreign Keys to `zamowienia` and `produkty`. **Trigger:** Updates product `ilosc` on insert |
| **`pracownicy_dostawcow`** | Associates employees with specific suppliers (Junction table) | `id_dostawcy`, `id_pracownika`. Foreign Keys to `dostawcy` and `pracownicy` |
| **`produkty_dostawcow`** | Associates products with specific suppliers (Junction table) | `id_dostawcy`, `id_produktu`. Foreign Keys to `dostawcy` and `produkty` |
| **`status_dostaw`** | Tracks the delivery status for each order (1:1 with `zamowienia`) | `id_zamowienia`, `status` (ENUM: 'Przygotowywane', 'W drodze', 'Dostarczone', 'Anulowane'), `opis`, `data_dostarczenia`. **Trigger:** Sets default status |

**Relationships:**
- A `klient` can place many `zamowienia`
- A `zamowienie` has one `status_dostaw` and contains many `produkty` via `elementy_zamowienia`
- A `dostawca` can have many `pracownicy` (via `pracownicy_dostawcow`) and supply many `produkty` (via `produkty_dostawcow`)

A visual Entity-Relationship Diagram (ERD) is available in the file: [`dostawy.png`](dostawy.png)

## ⚙️ Advanced Database Features
The `struktura.sql` script implements sophisticated logic to automate operations and ensure data quality:

**Triggers:**
- `before_insert_produkty`: Validates and corrects `cena` and `ilosc` on product insertion
- `before_delete_klienci`: Reassigns orders to a default client before a customer is deleted
- `before_insert_status_dostaw`: Sets a default order status if none is provided
- `after_insert_elementy_zamowienia_update_ilosc`: **Automatically reduces product stock** when an item is added to an order
- `before_insert_zamowienia_data`: Prevents orders from being placed with a past date
- `before_insert_zamowienia`: Sets a default total value for new orders
- `po_dodaniu_zamowienia`: **Recalculates and updates the total order value** (`laczna_wartosc`) whenever a new item is added to an order

**Stored Function:**
- `oblicz_wartosc_zamowienia(id_)`: Calculates the total value of a specified order by summing the prices of all associated products

## 📁 Project Files
This repository contains the following key files:

| File | Purpose |
|------|---------|
| [`struktura.sql`](struktura.sql) | The core SQL script to create the **complete database schema**: tables, relationships, constraints, triggers, and functions |
| [`inne.sql`](inne.sql) | A collection of **advanced SQL operations**: complex `SELECT` queries, examples of sequences, and various SQL techniques |
| [`wgranie_rekordow.py`](wgranie_rekordow.py) | Python script to generate and insert **10,000** realistic sample records into the database |
| [`Część_analityczna_wizualna`](Część_analityczna_wizualna/) | Power BI report files containing dashboards and visualizations for data analysis |
| [`dostawy.png`](dostawy.png) | Image file depicting the database table structure and relationships (ER Diagram) |
| [`Poziomy uprawnien w bazie danych.txt`](Poziomy%20uprawnien%20w%20bazie%20danych.txt) | Documentation outlining the four user roles (Admin, Employee, Customer, Other) and their permissions |
| [`README.md`](README.md) | This file. Project overview and documentation |

## ⚙️ Prerequisites
Ensure you have the following software installed:

- **Database Server**: [MariaDB](https://mariadb.org/download/) (or MySQL)
- **Database Client**: [HeidiSQL](https://www.heidisql.com/) (or any MySQL/MariaDB client like MySQL Workbench)
- **Analytics Tool**: [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (to view and interact with reports)
- **Language Runtime**: [Python 3.7+](https://www.python.org/downloads/)
- **Python Library**: `mariadb` connector

## 🚀 Installation & Setup
Follow these steps to set up the project locally:

### 1. Install the Python MariaDB Connector
Open your terminal (Command Prompt, PowerShell, or bash) and run:

```bash
py -m pip install mariadb
```
Alternatively, you can use:
```bash
pip install mariadb
```


### 2. Create the Database Structure
1. Open your database client (**HeidiSQL**) and connect to your local MariaDB server.
2. Create a new database or ensure you have credentials for an existing one.
3. Open and execute the entire [`struktura.sql`](struktura.sql) script. This will:
   - Create the `dostawy` database.
   - Create all tables with their columns, primary keys, and foreign key constraints.
   - Implement all `CHECK` constraints, `ENUM` types, triggers, and the stored function.

### 3. Populate with Sample Data
1. Open the file [`wgranie_rekordow.py`](wgranie_rekordow.py) in a text editor or IDE.
2. **Configure the connection:** Locate the connection parameters (around line 7) and update them to match your MariaDB setup (user, password, host, database name).
### Example configuration in wgranie_rekordow.py
connection = mariadb.connect(
user="your_username",
password="your_password", # <-- Set your password here
host="localhost",
database="dostawy"
)
3. Run the Python script from your terminal:
```python
python wgranie_rekordow.py
```
This script will generate and insert 10,000 realistic records into the various tables of your database.

### 4. Explore SQL Queries and Features
1. In your database client (**HeidiSQL**), open the file [`inne.sql`](inne.sql).
2. Execute the queries within to see practical examples of:
   - Complex `SELECT` statements with `JOIN`s, `WHERE` clauses, and aggregation.
   - The use of sequences or other advanced SQL features specific to your project.
   - Calls to the custom function `oblicz_wartosc_zamowienia`.

### 5. Analyze Data in Power BI
1. Open the Power BI report file (`Część_analityczna_wizualna.pbix`).
2. When prompted, configure the data source connection to point to your local `dostawy` database.
3. Refresh the data to load your generated records into the report.
4. Explore the interactive dashboards and visualizations to gain insights into the simulated supply chain.

## 🔍 Usage & Data Analysis
Once set up, you can use the system to:
- **Simulate Business Operations:** Run `INSERT`, `UPDATE`, and `DELETE` statements to see the triggers in action (e.g., stock automatically decreasing upon order).
- **Perform Analytical Queries:** Use the examples in `inne.sql` as a foundation for your own analysis (e.g., sales trends by supplier, top customers, delivery performance metrics).
- **Interact with Dashboards:** Use the Power BI report to visually filter by date, supplier, product, or status to drill down into specific areas of the business.
- **Extend the System:** The modular structure is ideal for adding new features, such as:
  - Additional tables for `magazyny` (warehouses) or `platnosci` (payments).
  - More complex stored procedures for monthly reporting.
  - New visualizations in the Power BI report.

## 👥 User Roles & Permissions
The project defines a clear, role-based access control (RBAC) model, as detailed in [`Poziomy uprawnien w bazie danych.txt`](Poziomy%20uprawnien%20w%20bazie%20danych.txt). This is a conceptual model for application-level implementation.

| Role | Access Level | Typical Data Permissions (Conceptual) |
| :--- | :--- | :--- |
| **Administrator** | Full System Control | `CREATE`, `DROP`, `ALTER`, `GRANT`. Full access to all tables and users. |
| **Pracownik (Employee)** | Broad Operational Access | `SELECT`, `INSERT`, `UPDATE` on `zamowienia`, `status_dostaw`, `produkty`. Limited `DELETE`. |
| **Klient (Customer)** | Restricted Personal Access | `SELECT` on their own rows in `klienci`, `zamowienia`, `status_dostaw`. |
| **Inny (Other/External)** | Limited Public Data Access | `SELECT` on non-sensitive tables only (e.g., public `produkty` catalog without stock). |

## 📜 License & Portfolio Note
This project is licensed under the **MIT License**. The full license text is in the [LICENSE](LICENSE) file.

### 💼 Portfolio Note
This repository is a demonstration project for my portfolio. It highlights my ability to design, implement, and analyze a complete database system. You are welcome to:
- **Explore and learn** from the database design and SQL techniques.
- **Use the structure or code snippets** in your own projects, in accordance with the MIT License.
- **Fork and modify** the project for educational purposes.

## 📧 Contact
Miłosz Hasik – [hasikmilosz@gmail.com](mailto:hasikmilosz@gmail.com)

---

*Thank you for exploring this database project!*
