# Training Institute Student & Placement Analytics

An end-to-end data analytics project evaluating student admissions, course revenue, attendance, academic completion, and placement performance across a multi-state training institute. Built using **Advanced Excel**, **Python**, **MySQL**, and **Power BI**.

---

## Project Overview

Training institutes manage high volumes of student data spanning marketing leads, admissions, fee collection, batch attendance, and placement drives. This project audits raw enrollment data (`Project_Work.csv`), performs Excel-based quality profiling and pivot analysis (`Project_Work.xlsx`), resolves pipeline anomalies in Python, executes SQL business and cohort queries, and delivers an interactive Power BI dashboard for management decision-making.

---

## Tech Stack & Tools

* **Advanced Excel**: Initial data profiling, data quality validation sheets, and multi-dimensional pivot table summaries (`Project_Work.xlsx`).
* **Python (`Pandas`, `NumPy`, `Matplotlib`, `Seaborn`)**: Automated data quality auditing, deduplication, date anomaly correction, vectorized metric calculations, visual EDA, and compressed Parquet export.
* **MySQL**: Fact table schema creation (`fact_student_training`), business KPI analysis, advanced SQL queries, and pre-aggregated reporting views for Power BI.
* **Power BI**: Star-schema data modeling, custom DAX measures, and an interactive multi-page executive dashboard.

---

## Repository Structure

```text
├── data/
│   ├──  Project_Work.csv                                    # Raw student training & placement dataset (~4.6 MB)
│   ├── training_institute_student_analytics_clean.parquet   # Cleaned & type-optimized dataset (~738 KB)
├── excel/
│   └── Project_Work.xlsx                                    # Excel workbook with Data Quality checks & Pivot Tables (~8.3 MB)
├── notebooks/
│   ├── 01_Data_Quality_Check.ipynb     # Null checks, duplicate detection, Email & Phone No Validation and date anomaly audit
│   ├── 02_Data_Cleaning.ipynb          # Deduplication, date-order fixes & standardization
│   ├── 03_Numpy.ipynb                  # Vectorized calculations & statistical summaries
│   └── 04_Visualisation.ipynb          # Exploratory charts & distribution plots
├── sql/
│   ├── 01_Fact_Student_Training.sql    # Database & fact_student_training table schema
│   ├── 02_business_analysis.sql        # Course revenue, fee collection & enrollment queries
│   ├── 03_Advanced_SQL_Queries.sql     # Ranking, cohort & multi-dimensional performance queries
│   └── 04_Views_For_PowerBI.sql        # Pre-aggregated SQL views powering Power BI visuals
└── powerbi/
    └── training_institute_dashboard.pbix  # Interactive Power BI dashboard (~10.8 MB)