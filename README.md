# 🧑‍💼 HR Workforce Analytics Platform  
**End-to-End Data Engineering & Analytics Project using Snowflake, Python & Streamlit**

---

## 📌 Project Overview

This project implements a **complete HR Workforce Analytics system** that ingests employee data, processes it using a Python-based ETL pipeline, stores it in a **Snowflake cloud data warehouse**, performs analytical SQL queries, and visualizes insights through an interactive **Streamlit dashboard**.

The solution follows **industry-style data engineering practices**, including dimensional modeling, cloud warehousing, secure configuration, and optional governance features.

---

## 🏗️ System Architecture
```
CSV Data
↓
Python ETL (Pandas)
↓
Snowflake Data Warehouse
├── COMPUTE_WH (Compute)
└── HR_ANALYTICS_DB
└── PUBLIC
├── DIM_EMPLOYEE
├── DIM_DEPARTMENT
├── DIM_LOCATION
├── DIM_DATE
└── FACT_WORKFORCE
↓
Analytics SQL (CTEs, Window Functions)
↓
Streamlit Dashboard
```

---

## 🧰 Tech Stack

| Layer | Technology |
|-----|-----------|
| Programming | Python |
| ETL | Pandas |
| Data Warehouse | Snowflake |
| Compute | Snowflake `COMPUTE_WH` |
| Analytics | SQL (CTE, Window Functions) |
| Visualization | Streamlit |
| Config Management | `.env` / Environment Variables |

---

## 📁 Project Structure
```
Wipro_Group11/
│
├── data/
│ └── employees.csv
│
├── etl/
│ ├── extract.py
│ ├── transform.py
│ ├── load.py
│ └── run_etl.py
│
├── spark_jobs/
│ ├── batch_processing.py
│ └── streaming_processing.py
│
├── sql/
│ ├── schema.sql
│ ├── analytics_queries.sql
│ └── security.sql
│
├── dashboard/
│ └── app.py
│
├── .env # Not committed
├── requirements.txt
└── README.md
```

---

## 🗄️ Data Model

### ⭐ Fact Table
**FACT_WORKFORCE**
- Employee_ID
- Department_ID
- Location_ID
- Date_ID
- Salary
- Bonus
- Overtime_Hours
- Performance_Score
- Absenteeism_Days
- Attrition_Flag

### ⭐ Dimension Tables
- **DIM_EMPLOYEE**
- **DIM_DEPARTMENT**
- **DIM_LOCATION**
- **DIM_DATE**

The model follows a **Star Schema**, optimized for analytical workloads.

---

## 🔄 ETL Pipeline

1. **Extract**
   - Reads employee data from CSV using Pandas

2. **Transform**
   - Handles missing values
   - Converts data types
   - Encodes attrition flags

3. **Load**
   - Inserts data into Snowflake dimension and fact tables
   - Uses Snowflake Python Connector
   - Compute managed via `COMPUTE_WH`

---

## 📊 Analytics Features

Implemented using Snowflake SQL:

- Average Salary by Department (CTE)
- Salary Ranking within Departments (Window Function)
- Attrition Rate Analysis
- Monthly Salary Trend
- Performance vs Salary
- Top Performers Identification

---

## 📈 Streamlit Dashboard

The dashboard provides:
- Average Salary by Department
- Attrition Count Visualization
- Live data fetched from Snowflake
- Secure configuration using environment variables

---

## 🔐 Security & Governance (Optional / Advanced)

Designed enterprise-grade governance layer:
- Role-Based Access Control (RBAC)
- Column-Level Masking (Salary)
- Row-Level Security (Department-based access)
- Query & Access History for auditing

> These features are included as an **advanced design layer** and can be enabled when required.

---

## ⚙️ Setup Instructions

### 1️⃣ Install Dependencies
```bash
pip install -r requirements.txt
```

### 2️⃣ Create a .env file in the project root
### 3️⃣ Create Tables
```
Run sql/schema.sql in Snowflake SQL Worksheet.
```
### 4️⃣ Run ETL
```
python etl/run_etl.py
```
### 5️⃣ Launch Dashboard
```
streamlit run dashboard/app.py
```

---
🧠 Key Learning Outcomes
- Cloud Data Warehousing with Snowflake
- Dimensional Modeling (Star Schema)
- Python-based ETL Pipelines
- Analytical SQL (CTE, Window Functions)
- Secure Configuration using Environment Variables
- Interactive Data Visualization
- Enterprise Data Governance Concepts

---
🚀 Future Enhancements
- Incremental Loads using MERGE
- Machine Learning-based Attrition Prediction
- Real-time Streaming KPIs
- Role-based Dashboards
- Dockerized Deployment
