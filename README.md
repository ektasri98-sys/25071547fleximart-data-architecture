# FlexiMart Data Architecture Project

**Student Name:** Ekta  
**Student ID:**  BITSoM_BA_25071547
**Email:** ektasri.98@gmail.com
**Date:** 31 December 2025

---

## Project Overview

This project demonstrates the end-to-end data architecture of the FlexiMart retail platform.
It covers relational database ETL processing, NoSQL data modeling using MongoDB, and a
data warehouse built using a star schema to support analytical and OLAP queries.

---

## Repository Structure
├── data/
│ ├── customers_raw.csv
│ ├── products_raw.csv
│ └── sales_raw.csv
├── etl/
│ ├── etl_pipeline.py
│ └── data_quality_report.txt
├── nosql/
│ ├── nosql_analysis.md
│ ├── mongodb_operations.js
│ └── products_catalog.json
├── sql/
│ ├── schema.sql
│ ├── business_queries.sql
│ ├── warehouse_schema.sql
│ ├── warehouse_data.sql
│ └── analytics_queries.sql
├── star_schema_design.md
└── README.md

---

## Technologies Used
- Python 3.x with pandas for ETL processing
- MySQL for relational database and data warehouse design
- MongoDB for NoSQL document-based storage
- SQL for business queries and OLAP analytics
- VS Code as the development environment

---

## Setup Instructions

- Raw CSV files are placed inside the `data` folder.
- ETL pipeline is implemented using Python to clean and prepare data.
- SQL files contain schema definitions and analytical queries.
- MongoDB operations are written in JavaScript for NoSQL implementation.
- All code and documentation are organized folder-wise for clarity.

---

## Key Learnings

- Learned how to design and implement an end-to-end data pipeline.
- Understood differences between relational databases and NoSQL databases.
- Gained practical experience in star schema design and OLAP analytics.
- Improved SQL skills for aggregation, joins, and business analysis.

---

## Challenges Faced

- Cleaning inconsistent and missing data during ETL required careful handling.
- Understanding star schema relationships and foreign keys took time initially.
- Writing complex OLAP queries became easier after breaking them into steps.

---

## Conclusion

This project helped in building a strong foundation in data engineering and analytics concepts. By working with ETL pipelines, relational databases, NoSQL databases, and data warehousing, the project provided real-world exposure to modern data architecture practices.
