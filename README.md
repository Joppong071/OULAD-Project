# DSCD 606 - Data Management Techniques Semester Project

**A complete data-management solution for the AfiLearn University Learning Analytics Office, built on the Open University Learning Analytics Dataset (OULAD).**

Author: **Jennifer Oppong** (Student ID 22425191)

University of Ghana - Department of Computer Science - MPhil/MSc Data Science

---

## Overview

This project takes a real, large dataset (OULAD - over 10.6 million rows of student activity) all the way from raw CSV files to a secured, query-ready analytics system. It was completed across thirteen phases grouped into eight working notebooks, each building on the last to form one connected pipeline:

**Inspect -> Design and Build -> Tune -> ETL -> Warehouse -> NoSQL -> Big Data -> Secure**

The central analytical finding is that **student engagement predicts success**: students who earned a Distinction averaged 2,666 VLE clicks, while those who withdrew averaged just 314 - an early-warning signal the Analytics Office can act on.

---

## Files in this repository

### Notebooks (run in order, Session 1 to Session 8)

| Notebook | Phase(s) | What it does |
|---|---|---|
| Session1_Phase1_and_2_Inspection.ipynb | 1-2 | Data inspection, profiling, hidden-missing-value discovery |
| Session2_Phase3_and_4_Database.ipynb | 3-4 | SQLite database: schema, keys, load, SQL queries, transactions |
| Session3_Phase5_Query_Tuning.ipynb | 5 | Indexing and query optimisation (SCAN to SEARCH USING INDEX) |
| Session4_Phase6_ETL_Pipeline.ipynb | 6 | ETL pipeline (raw to clean to analytics) with data-quality checks |
| Session5_Phase7_Data_Warehouse.ipynb | 7 | Star-schema data warehouse (1 fact + 3 dimensions) |
| Session6_Phase8_NoSQL.ipynb | 8 | NoSQL models: document, key-value, and graph |
| Session7_Phase9_10_11_BigData.ipynb | 9-11 | Big-data processing of the 10.6M-row log with DuckDB |
| Session8_Phase12_Security.ipynb | 12 | Role-based access, sensitive-field handling, backup and recovery |

### Other files

| File | Description |
|---|---|
| oulad_queries.sql | SQL analytics queries, for use in DB Browser for SQLite |
| student_11391_profile.json | NoSQL document store - one student's full profile |
| results_keyvalue.json | NoSQL key-value store - all student results |
| nosql_graph.png | Student-material interaction graph (NoSQL graph model) |

---

## How to run

1. **Get the data.** Download the OULAD CSV files from the official page:
   https://analyse.kmi.open.ac.uk/open_dataset
   Place the seven CSV files (and OULAD.names) in a folder named "data" (or "Data") inside the project.

2. **Install the tools** (Anaconda recommended):

   ```
   conda install -c conda-forge duckdb networkx matplotlib -y
   ```

   pandas, sqlite3, matplotlib and Jupyter come with Anaconda; duckdb and networkx are added above.

3. **Run the notebooks in order** (Session 1 to Session 8). Each notebook auto-detects the data folder and produces its own outputs. Later notebooks depend on databases created by earlier ones:

   - Session 2 creates oulad.db
   - Session 4 creates oulad_etl.db
   - Session 5 creates oulad_warehouse.db

**Note on large files:** the raw OULAD CSVs (the studentVle.csv log alone is 453 MB) and the generated database files are NOT included in this repository due to size. The notebooks recreate all databases and outputs from the source CSVs.

---

## Tools used

- **SQLite** - relational database, transactions, indexing, warehouse (via Python and DB Browser for SQLite)
- **DuckDB** - big-data processing of the 10.6M-row VLE log
- **Python / pandas** in Jupyter - inspection, ETL, analysis
- **networkx + matplotlib** - the NoSQL interaction graph
- **JSON** - document and key-value NoSQL representations

---

## Dataset citation

Kuzilek, J., Hlosta, M., and Zdrahal, Z. (2017). Open University Learning Analytics dataset. Scientific Data, 4, 170171. https://doi.org/10.1038/sdata.2017.171
