# Hospital Management System (`hospital_management_db`)

A relational MySQL database built for our **CSE 205 (Database Management Systems)** group project (Group 2) at the **University of Development Alternative (UODA)**. The system connects hospital departments, doctors, patients, appointments, prescriptions, pharmacy inventory, and patient billing in a normalized 3NF schema.

---

## Group Members

| Student Name | Student ID | Role |
| :--- | :--- | :--- |
| Ahnaf Mubassir Bin Muktadir | 261075 | SQL queries, views, indexing, transactions, and GitHub setup |
| Umme Habiba | 251038 | Database schema design and sample data |
| Sania Sultana Oney | 261030 | ER diagram, normalization analysis, and project report |

---

## Repository Structure

```text
CSE205-Hospital-Management-DBMS/
├── diagrams/
│   └── er_diagram.png                # Entity-Relationship diagram
├── docs/
│   ├── final_project_report.md       # Complete 13-section project report with query outputs
│   ├── schema_and_normalization.md   # Relational schema, keys, and 1NF–3NF breakdown
│   └── screenshots/                  # MySQL Workbench output screenshots
├── sql/
│   ├── 01_schema.sql                 # Database and 8-table DDL with constraints
│   ├── 02_seed_data.sql              # Sample data across all 8 tables
│   ├── 03_queries.sql                # 18 SQL queries (filtering, aggregates, joins, subqueries, DML)
│   ├── 04_advanced.sql               # Views, composite index, and COMMIT/ROLLBACK transactions
│   └── full_project.sql              # Single combined executable script
└── README.md
```

---

## Database Overview

The database uses **MySQL 8.0+** with the **InnoDB** storage engine across eight tables normalized to **Third Normal Form (3NF)**:

1. **`departments`** — Hospital departments and floor locations
2. **`doctors`** — Doctor profiles, specializations, consultation fees, and department links
3. **`patients`** — Patient demographics and contact records
4. **`medicines`** — Pharmacy medicine catalog, unit prices, and stock levels
5. **`appointments`** — Scheduled, completed, and cancelled patient visits
6. **`prescriptions`** — Visit diagnoses and prescription headers (`1:1` with appointments)
7. **`prescription_details`** — Itemized prescribed medicines, dosages, durations, and quantities (`M:N` bridge)
8. **`billing`** — Consultation charges, medicine charges, total amounts, and payment statuses (`1:1` with appointments)

![Hospital Management System ER Diagram](diagrams/er_diagram.png)

---

## How to Run the Database

### Option 1: One-Click Full Execution.
1. Open `sql/full_project.sql`.
2. Run it.

### Option 2: Step-by-Step Modular Execution
Run the scripts inside `sql/` in numerical order:
1. `sql/01_schema.sql`
2. `sql/02_seed_data.sql`
3. `sql/03_queries.sql`
4. `sql/04_advanced.sql`

Yes, in numerical order or else it might not work as intended

---

## Documentation Links
* **[Final Project Report](docs/final_project_report.md)** — Full project write-up, SQL queries, and output screenshots.
* **[Schema & Normalization (3NF)](docs/schema_and_normalization.md)** — Detailed breakdown of keys, referential integrity rules, and normalization steps.
