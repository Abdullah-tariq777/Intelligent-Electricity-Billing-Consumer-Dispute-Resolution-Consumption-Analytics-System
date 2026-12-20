# ⚡ Enerlytics

**Intelligent Electricity Billing, Consumer Dispute Resolution and Consumption Analytics System**

Enerlytics is a DBMS course project: a database system for managing electricity consumers, service connections, meters, meter readings, tariffs, bills, payments and consumer complaints. It is designed to support accurate billing, traceable payments, complaint handling, billing adjustments and consumption analysis.

**Repository:** [Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System)

---

## 📌 Project Overview

Enerlytics is a database management system designed to improve electricity billing accuracy, consumer complaint handling, and electricity consumption analysis.

The system provides a structured platform for managing electricity consumers, connections, meters, meter readings, bills, payments, and billing disputes. It also helps identify unusual consumption patterns, investigate billing errors, and improve transparency between electricity providers and consumers.

---

## 🎯 Project Objectives

- Maintain accurate consumer and electricity connection records.
- Manage meter readings and electricity consumption.
- Generate and maintain electricity bills.
- Track consumer payments and outstanding balances.
- Handle billing complaints and disputes.
- Record billing adjustments and complaint resolutions.
- Analyze electricity consumption patterns.
- Identify unusual consumption and potential billing errors.

---

## 🌟 Project Significance

Enerlytics focuses on solving practical electricity billing problems by bringing consumer records, billing operations, complaint resolution, and consumption analytics into one organized database system.

Its main goal is to improve billing transparency, support accurate record management, and make consumer dispute resolution more efficient.

---

## 👥 Stakeholders

1. Consumers: View bills, payments, and submit complaints.
2. Electricity Providers: Manage connections, meters, readings, and billing.
3. Billing Staff: Generate bills and investigate billing issues.
4. Complaint Management Staff: Handle and resolve consumer disputes.
5. Administrators: Manage system records and monitor operations.

---

## 📌 Quick Links

| Resource | Link |
|---|---|
| 📁 Phase 1: Project Proposal | [Phase-01](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-01) |
| 📁 Phase 2: Project Requirements | [Phase-02](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-02) |
| 📁 Phase 3: Entities and Relationships | [Phase-03](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-03) |
| 📁 Phase 4: ERD and Design Description | [Phase-04](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-04) |
| 📁 Phase 5: Relational Schema and Normalization | [Phase-05](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-05) |
| 📁 Phase 6: Physical Database | [Phase-06](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-06) |
| 📁 Phase 7: SQL Queries | [Phase 07](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase%2007) |
| 🗺️ ERD Diagram | [Open ERD](https://drive.google.com/file/d/1jfZJSCmYNw_p1yoY8yzC2T8LSXlLHiwS/view?usp=sharing) |
| 🧬 Relational Schema | [Open Relational Schema](https://drive.google.com/file/d/1jBt0J2EM9IGbOKCL8moyob-zsN9yyX6R/view?usp=sharing) |

---

## 🗂️ Repository Structure

```text
Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/
│
├── Phase-01/
│   └── Phase_01_Enerlytics_Project_Proposal.pdf
│
├── Phase-02/
│   └── project_requirement_document.pdf
│
├── Phase-03/
│   └── Enerlytics_Phase3_Entities_and_Relationships.pdf
│
├── Phase-04/
│   └── Enerlytics_Phase4_ERD_description.pdf
│
├── Phase-05/
│   ├── Enerlytics_Phase5_Revised.pdf
│   └── Enerlytics_Relational_Schema.png
│
├── Phase-06/
│   ├── Enerlytics_DDL_script.sql
│   ├── Enerlytics_Data_Dictionary.pdf
│   ├── Enerlytics_sample_data.sql
│   ├── DDL_script.png
│   ├── Sample_Data.png
│   └── Total_Rows.png
│
├── Phase 07/
│   ├── Enerlytics_Phase7.pdf
│   └── Enerlytics_Phase7_Queries_Q1_to_Q20.sql
│
└── README.md
```

---

## 📖 Folder Mapping

| Folder | Files | Description |
|---|---|---|
| Phase-01 | `Phase_01_Enerlytics_Project_Proposal.pdf` | Project proposal explaining the problem, idea, and scope of Enerlytics. |
| Phase-02 | `project_requirement_document.pdf` | Project requirements and system specifications. |
| Phase-03 | `Enerlytics_Phase3_Entities_and_Relationships.pdf` | Data model containing 16 entities, 20 relationships, attributes, cardinalities, participation constraints, and 18 business rules. |
| Phase-04 | `Enerlytics_Phase4_ERD_description.pdf` | ERD description and design justification. |
| Phase-05 | `Enerlytics_Phase5_Revised.pdf` | Revised relational schema and normalization documentation. |
| Phase-05 | `Enerlytics_Relational_Schema.png` | Relational schema diagram. |
| Phase-06 | `Enerlytics_DDL_script.sql` | SQL DDL script for creating the physical database and defining constraints. |
| Phase-06 | `Enerlytics_Data_Dictionary.pdf` | Data dictionary documenting the database structure. |
| Phase-06 | `Enerlytics_sample_data.sql` | SQL script containing sample database records. |
| Phase-06 | `DDL_script.png`, `Sample_Data.png`, `Total_Rows.png` | Supporting screenshots of database implementation and sample data. |
| Phase 07 | `Enerlytics_Phase7.pdf` | Phase 7 report documenting the SQL query work. |
| Phase 07 | `Enerlytics_Phase7_Queries_Q1_to_Q20.sql` | PostgreSQL script containing 20 SQL queries. |

---

## 🧩 Data Model at a Glance

The Phase 3 model has 16 core entities:

| Area | Entities |
|---|---|
| Consumers and connections | `Consumer`, `ElectricityConnection` |
| Metering | `Meter`, `MeterAssignment`, `MeterReading` |
| Tariffs | `Tariff`, `TariffSlab` |
| Billing and payments | `Bill`, `BillDetail`, `Payment`, `BillingAdjustment` |
| Complaints | `ComplaintCategory`, `Complaint`, `ComplaintAssignment`, `ComplaintResolution` |
| Administration | `Administrator` |

### Key Design Assumptions

- A consumer may own more than one electricity connection.
- Meter replacement history is maintained through meter assignment records.
- A bill is generated for a connection and billing period using an applicable tariff.
- A bill can be settled through one or more payments; partial payments are allowed.
- Complaints are submitted by consumers and assigned to administrators for investigation and resolution.

---

## 🗺️ ERD (Phase 4)

The ERD uses **Crow's Foot notation** and shows keys, cardinalities, participation constraints, and the weak entity (`BillDetail`).

👉 [View the ERD on Google Drive](https://drive.google.com/file/d/1jfZJSCmYNw_p1yoY8yzC2T8LSXlLHiwS/view?usp=sharing)

---

## 🧬 Relational Schema (Phase 5)

The relational schema maps the Phase 4 ERD into relational tables with their primary keys and foreign keys.

👉 [View the Relational Schema on Google Drive](https://drive.google.com/file/d/1jBt0J2EM9IGbOKCL8moyob-zsN9yyX6R/view?usp=sharing)

---

## 🗄️ Physical Database (Phase 6)

Phase 6 focuses on implementing the Enerlytics database in PostgreSQL.

It includes:

- **DDL Implementation:** Creating database tables and defining primary keys, foreign keys, unique constraints, not-null constraints, check constraints, and default values.
- **Data Dictionary:** Documenting the database tables, attributes, and their structure.
- **Sample Data:** Populating the database with sample records to support testing and query execution.
- **Implementation Evidence:** Screenshots showing the DDL script, sample data, and total rows.

### Phase 6 Files

- [Open DDL Script](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/blob/main/Phase-06/Enerlytics_DDL_script.sql)
- [Open Data Dictionary](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/blob/main/Phase-06/Enerlytics_Data_Dictionary.pdf)
- [Open Sample Data Script](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/blob/main/Phase-06/Enerlytics_sample_data.sql)

---

## 🧮 SQL Queries (Phase 7)

Phase 7 applies SQL to the Enerlytics database through **20 PostgreSQL queries**. These queries retrieve and analyze information across consumers, electricity connections, meters, meter readings, tariffs, bills, payments, complaints, billing adjustments, and administrators.

The query set demonstrates:

- **Joins:** Combining related information from multiple database tables.
- **Aggregate Functions:** Using `SUM`, `COUNT`, `AVG`, `MIN`, and `MAX`.
- **GROUP BY and HAVING:** Grouping records and filtering aggregated results.
- **Subqueries:** Using scalar, `IN`, and correlated subqueries.
- **CTEs:** Organizing complex queries using `WITH`.
- **Window Functions:** Using `RANK`, `LAG`, and running totals.
- **Set Operations:** Using `UNION`, `INTERSECT`, and `EXCEPT`.
- **Conditional Expressions:** Using `CASE` for conditional calculations.

### Phase 7 Files

- [Open Phase 7 Report (PDF)](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/blob/main/Phase%2007/Enerlytics_Phase7.pdf)
- [Open PostgreSQL Queries (Q1–Q20)](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/blob/main/Phase%2007/Enerlytics_Phase7_Queries_Q1_to_Q20.sql)

---

## 📅 Project Progress

| Phase | Topic | Status |
|---|---|---|
| Phase 1 | Project Proposal | ✅ Completed |
| Phase 2 | Project Requirements | ✅ Completed |
| Phase 3 | Entities and Relationships | ✅ Completed |
| Phase 4 | ERD | ✅ Completed |
| Phase 5 | Relational Schema and Normalization | ✅ Completed |
| Phase 6 | Physical Database Implementation | ✅ Completed |
| Phase 7 | SQL Queries (Q1–Q20) | ✅ Completed |

---

## 🛠️ Tools and Technologies

- **Database Management:** PostgreSQL
- **ERD Designing:** Draw.io
- **Version Control:** Git
- **Repository Hosting:** GitHub

---

## 🤖 AI Application Track

The primary focus of Enerlytics is on database design, implementation, constraints, SQL queries, and consumption analytics.

---

## 🚀 How to Use This Repository

1. Open the phase folder you want to review using the links above.
2. Open the PDF document inside the relevant folder.
3. For the ERD, use the Google Drive link provided above.
4. For the relational schema, use its Google Drive link.
5. For Phase 6, review the DDL script, data dictionary, and sample data.
6. For Phase 7, open the PDF report or PostgreSQL SQL script to review the 20 queries.

---

**Project Name:** Enerlytics

**Academic Project:** Database Systems

**Members:** Abdullah Tariq and Soban Sajid
