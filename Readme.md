# Data Analyst Assignment – PlatinumRx

## Objective
This project demonstrates core data analysis skills across three domains:
- SQL (Database design & querying)
- Spreadsheets (Data manipulation & analysis)
- Python (Programming logic & data processing)

The assignment simulates real-world scenarios using Hotel and Clinic Management Systems.

---

## Project Structure

Data_Analyst_Assignment/
│
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql
│   ├── 02_Hotel_Queries.sql
│   ├── 03_Clinic_Schema_Setup.sql
│   └── 04_Clinic_Queries.sql
│
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx
│
├── Python/
│   ├── 01_Time_Converter.py
│   └── 02_Remove_Duplicates.py
│
└── README.md

---

## Tools & Technologies Used

- **SQL:** MySQL / PostgreSQL
- **Spreadsheet:** Microsoft Excel / Google Sheets
- **Programming:** Python 3
- **IDE/Tools:** VS Code / Jupyter Notebook

---

## Phase 1: SQL Analysis

### Hotel Management System

#### Key Tasks:
1. Retrieve last booked room for each user
2. Calculate booking-wise billing for November 2021
3. Filter bills greater than 1000 in October 2021
4. Identify most and least ordered items per month
5. Find customers with second highest bill per month

#### Concepts Used:
- JOIN operations
- GROUP BY & Aggregations
- HAVING clause
- Window Functions (RANK, DENSE_RANK)
- Date filtering (MONTH, YEAR)

---

### Clinic Management System

#### Key Tasks:
1. Revenue generated per sales channel
2. Top 10 valuable customers
3. Monthly revenue, expenses, and profit analysis
4. Most profitable clinic per city
5. Second least profitable clinic per state

#### Concepts Used:
- Aggregations (SUM)
- Subqueries & CTEs
- Window Functions
- Profit calculation (Revenue - Expenses)

---

## Phase 2: Spreadsheet Analysis

### Dataset:
- **ticket sheet:** Ticket details (created_at, closed_at, outlet_id)
- **feedbacks sheet:** Feedback data linked via cms_id

---

### Tasks Performed:

#### 1. Data Mapping
- Used **VLOOKUP** to populate `ticket_created_at` in feedbacks sheet

#### 2. Time-Based Analysis
Created helper columns:
- **Same Day:** Checks if ticket created and closed on same date
- **Same Hour:** Checks if both timestamps fall within same hour

#### 3. Aggregation
- Used **Pivot Tables** to calculate:
  - Outlet-wise same day closures
  - Outlet-wise same hour closures

---

## Phase 3: Python Implementation

### 1. Time Conversion Script
- Converts minutes into human-readable format
- Example:
  - Input: 130 → Output: "2 hrs 10 minutes"

#### Logic:
- Hours = minutes // 60
- Remaining minutes = minutes % 60

---

### 2. Remove Duplicate Characters
- Removes duplicate characters from a string using loop

#### Logic:
- Iterate through string
- Add character only if not already present

---

## Key Highlights

- Structured and modular project organization
- Use of advanced SQL concepts like Window Functions
- Practical spreadsheet analysis using real-world logic
- Clean and readable Python implementations
- Edge-case handling in scripts

---

## Assumptions

- Bill amount = item_quantity × item_rate
- Date comparisons are based on exact timestamp values
- Sample data used for testing queries

---

## How to Run

### SQL:
1. Open MySQL Workbench / PostgreSQL
2. Run schema setup files
3. Execute query files

### Excel:
1. Open `Ticket_Analysis.xlsx`
2. Check formulas and pivot tables

### Python:
```bash
python 01_Time_Converter.py
python 02_Remove_Duplicates.py