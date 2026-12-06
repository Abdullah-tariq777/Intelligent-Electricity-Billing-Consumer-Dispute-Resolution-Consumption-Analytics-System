# ⚡ Enerlytics

**Intelligent Electricity Billing, Consumer Dispute Resolution and Consumption Analytics System**

Enerlytics is a DBMS course project: a database system for managing electricity consumers, service connections, meters, 
meter readings, tariffs, bills, payments and consumer complaints. It is designed to support accurate billing, traceable payments, 
complaint handling, billing adjustments and consumption analysis.

**Repository:** [Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System)

---
📌 Project Overview

Enerlytics is a database management system designed to improve electricity billing accuracy, consumer complaint handling,
and electricity consumption analysis.

The system provides a structured platform for managing electricity consumers, connections, meters, meter readings, bills, 
payments, and billing disputes. It also helps identify unusual consumption patterns, investigate billing errors, and 
improve transparency between electricity providers and consumers.
---

🎯 Project Objectives

- Maintain accurate consumer and electricity connection records.
- Manage meter readings and electricity consumption.
- Generate and maintain electricity bills.
- Track consumer payments and outstanding balances.
- Handle billing complaints and disputes.
- Record billing adjustments and complaint resolutions.
- Analyze electricity consumption patterns.
- Identify unusual consumption and potential billing errors.

---

🌟 Project Significance

Enerlytics focuses on solving practical electricity billing problems by bringing consumer records, 
billing operations, complaint resolution, and consumption analytics into one organized database system.

Its main goal is to improve billing transparency, support accurate record management, and make consumer 
dispute resolution more efficient.

---

👥 Stakeholders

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
| 📁 Phase 5: Revised Phase 5 Document and Relational Schema | [Phase-05](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-05) |
| 🗺️ ERD Diagram (Google Drive) | [Open ERD](https://drive.google.com/file/d/1jfZJSCmYNw_p1yoY8yzC2T8LSXlLHiwS/view?usp=sharing) |
| 🧬 Relational Schema (Google Drive) | [Open Relational Schema](https://drive.google.com/file/d/1jBt0J2EM9IGbOKCL8moyob-zsN9yyX6R/view?usp=sharing) |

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
└── README.md
```

## 📖 Folder Mapping

| Folder | File | Description |
|---|---|---|
| [`Phase-01`](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-01) | `Phase_01_Enerlytics_Project_Proposal.pdf` | Project proposal: the problem, the idea and the scope of Enerlytics. |
| [`Phase-02`](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-02) | `project_requirement_document.pdf` | Project requirements document for the system. |
| [`Phase-03`](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-03) | `Enerlytics_Phase3_Entities_and_Relationships.pdf` | Structured data model: 16 entities with attributes, 20 relationships with cardinality and participation, special attributes and 18 business rules. |
| [`Phase-04`](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-04) | `Enerlytics_Phase4_ERD_description.pdf` | ERD description and design justification. The diagram itself is on [Google Drive](https://drive.google.com/file/d/1jfZJSCmYNw_p1yoY8yzC2T8LSXlLHiwS/view?usp=sharing). |
| [`Phase-05`](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-05) | [`Enerlytics_Phase5_Revised.pdf`](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/blob/main/Phase-05/Enerlytics_Phase5_Revised.pdf) | Revised Phase 5 document: relational schema and normalization. |
| [`Phase-05`](https://github.com/Abdullah-tariq777/Intelligent-Electricity-Billing-Consumer-Dispute-Resolution-Consumption-Analytics-System/tree/main/Phase-05) | `Enerlytics_Relational_Schema.png` | Relational schema diagram of the Enerlytics database. The diagram is also on [Google Drive](https://drive.google.com/file/d/1jBt0J2EM9IGbOKCL8moyob-zsN9yyX6R/view?usp=sharing). |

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

### Key design assumptions

- A consumer may own more than one electricity connection.
- Meter replacement history is kept through meter assignment records.
- A bill is generated for a connection and billing period using an applicable tariff.
- A bill can be settled through one or more payments (partial payments are allowed).
- Complaints are submitted by consumers and assigned to administrators for investigation and resolution.

---

## 🗺️ ERD (Phase 4)

The ERD uses **Crow's Foot notation** and shows keys, cardinalities, participation constraints and the weak entity (`BillDetail`).

👉 [View the ERD on Google Drive](https://drive.google.com/file/d/1jfZJSCmYNw_p1yoY8yzC2T8LSXlLHiwS/view?usp=sharing)

---

## 🧬 Relational Schema (Phase 5)

The relational schema maps the Phase 4 ERD into relational tables with their primary keys and foreign keys.

👉 [View the Relational Schema on Google Drive](https://drive.google.com/file/d/1jBt0J2EM9IGbOKCL8moyob-zsN9yyX6R/view?usp=sharing)

---

## 📅 Project Progress

| Phase | Topic | Status |
|---|---|---|
| Phase 1 | Project Proposal | ✅ Completed |
| Phase 2 | Project Requirements | ✅ Completed |
| Phase 3 | Entities and Relationships | ✅ Completed |
| Phase 4 | ERD | ✅ Completed |
| Phase 5 | Relational Schema | ✅ Completed |

---

🛠️ Tools and Technologies

- Database Management: PostgreSQL
- ERD Designing: Draw.io
- Version Control: Git
- Repository Hosting: GitHub

🤖 AI Application Track

The primary focus is on database design, implementation, constraints, queries, and analytics

---

## 🚀 How to Use This Repository

1. Open the phase folder you want to review, using the links above.
2. Open the PDF inside it, or download it.
3. For the ERD, open the Google Drive link in the Quick Links table.
4. For the relational schema, open its Google Drive link in the Quick Links table.

---

Project Name: Enerlytics
---
Academic Project: Database Systems
---
Members : Abdullah Tariq and Soban Sajid
