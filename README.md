<div align="center">

<img width="262" height="148" alt="image" src="https://github.com/user-attachments/assets/0fadbf10-fa7a-46ef-ac84-76c506bcda58" />

# ✦ HDFC BANKING ANALYTICS ✦

### NEXT-GEN BANKING BUSINESS INTELLIGENCE

**An Interactive Power BI Project (`PBIP / PBIR / TMDL`) | Data Analytics Project**

![Power BI](https://img.shields.io/badge/POWER%20BI-PBIP%20%2F%20TMDL-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-24%20MEASURES-0078D4?style=for-the-badge&logo=microsoft)
![Data Analytics](https://img.shields.io/badge/DATA-ANALYTICS-70071B?style=for-the-badge)
![Banking](https://img.shields.io/badge/DOMAIN-BANKING-FC5A0A?style=for-the-badge)

**500 BRANCHES** &nbsp; ◆ &nbsp; **100K ACCOUNTS** &nbsp; ◆ &nbsp; **500K TRANSACTIONS** &nbsp; ◆ &nbsp; **150K LOAN REPAYMENTS**

*“Behind every financial number lies an opportunity to discover a meaningful insight.”*

</div>

---

# ◈ 01 — PROJECT INTRODUCTION

Modern retail banking generates high-volume transactional, deposit, and loan repayment data across hundreds of branches. **HDFC Banking Analytics** is an enterprise-grade, three-page Power BI Project (**PBIP / PBIR / TMDL**) modeled on HDFC Bank's visual identity (`#002B5B` Navy, `#ED1C24` / `#C8102E` Red, `#F4F6F9` Canvas Gray) over a clean **Star Schema** data model.

It provides a consolidated analytical view of:
- **Deposit Mobilization vs. Monthly Targets** across financial years, quarters, regions, zones, branches, and deposit products.
- **Loan Portfolio Exposure & EMI Collections** across loan/credit products and branch hierarchies.
- **Branch Network & Channel Performance** across 500 branches and 7 transaction types (`UPI`, `NEFT`, `RTGS`, `ATM`, `Deposit`, `EMI`, `Withdrawal`).

---

# ◈ 02 — PROJECT AT A GLANCE

<div align="center">

| PROJECT METRIC | VALUE |
|:---:|:---:|
| 🏦 Total Branches | **500** |
| 👤 Total Accounts | **100,000** |
| 💳 Transaction Records | **500,000** |
| 📑 Loan Repayment Records | **150,000** |
| 🎯 Monthly Branch Targets | **18,000** |
| 📐 DAX Measures | **24** |
| 🔗 Star Schema Relationships | **10** |
| 📊 Report Pages | **03** |
| 🗂️ CSV Datasets | **07** |
| 📅 Data Coverage | **01 Jan 2023 – 31 Dec 2025** |

</div>

---

# ◈ 03 — BUSINESS PROBLEM & OBJECTIVES

Banking operations generate large volumes of financial and transactional data, but raw CSV extracts alone do not give branch managers and regional executives immediate visibility into performance.

### Project Objectives
- Centralize 7 banking CSV datasets (`DimDate`, `DimBranch`, `DimProduct`, `DimAccount`, `BranchDepositTargets`, `FactTransactions`, `FactLoanRepayments`) into an unambiguous **Star Schema**.
- Clean, type-cast, and enrich operational data using **Power Query (M)**.
- Build **24 reusable DAX measures** covering deposits, targets, YoY growth, loan exposure, EMI collections, and branch ranking.
- Deliver an executive **3-page Power BI dashboard** with unified navigation, dropdown slicers, `Clear Filters` bookmarks, and drill-down matrices.

---

# ◈ 04 — DASHBOARD SHOWCASE

## 🏦 PART A — DEPOSIT ANALYTICS

<div align="center">

### PAGE 01 — DEPOSITS VS TARGETS

<img width="482" height="276" alt="PG-1" src="https://github.com/user-attachments/assets/4f9f6e04-3757-41cb-a19b-ac9c323dc0d4" />

*An analytical overview of banking deposits and target performance.*

</div>

- **Slicers**: Financial Year, Quarter, Month, Region, Zone, Branch, Product Type + `Clear Filters` (`ClearFilters_P1`).
- **KPIs**: Total Deposits (Cr), Deposit Target (Cr), Achievement %, YoY Deposit Growth.
- **Visuals**: Actual Deposits vs Target (Monthly Clustered Column), Deposit Trend (`Year > Quarter > Month` Line Chart), Deposits by Product Type (Donut filtered to `Deposit` category), Geographic Deposit Distribution (`City` Map), Deposit Performance by Branch Hierarchy Matrix, and Key Insights.

---

## 💳 PART B — LOAN PORTFOLIO ANALYTICS

<div align="center">

### PAGE 02 — LOAN PORTFOLIO

<img width="578" height="327" alt="PG-2" src="https://github.com/user-attachments/assets/2f0ee902-7dc4-414e-b089-f5b96ce8ed78" />

*An analytical view of the banking loan portfolio.*

</div>

- **Slicers**: Financial Year, Quarter, Region, Zone, Branch, Loan Product + `Clear Filters` (`ClearFilters_P2`).
- **KPIs**: Total Loan Book (Cr), Active Loan Accounts, EMI Collection (Cr), Average EMI Amount (INR).
- **Visuals**: Loan Portfolio by Product (Treemap), Outstanding Loan Amount by Product (Bar), EMI Collection Trend (Line), Loan Exposure by Geography (Map), EMI Collection by Product (Donut), Loan Portfolio Matrix, and Key Insights.

---

## 📈 PART C — BRANCH PERFORMANCE ANALYTICS

<div align="center">

### PAGE 03 — BRANCH PERFORMANCE

<img width="577" height="327" alt="PG-3" src="https://github.com/user-attachments/assets/22dd42ca-505b-4dc5-84f7-4d8cc55e3e3e" />

*An analytical overview of branch-level banking performance.*

</div>

- **Slicers**: Financial Year, Quarter, Region, Zone, City, Product + `Clear Filters` (`ClearFilters_P3`).
- **KPIs**: Total Branches, Total Transactions, Avg Transaction Value (INR), Best Performing Branch.
- **Visuals**: Branch Network Performance (Map), Transaction Volume by Branch Hierarchy (Bar), Transactions Trend (Line), Transaction Type Distribution (Donut), Zone Performance: Deposits vs Loans (Clustered Column), Branch Performance Scorecard (Matrix), and Key Insights.

---

# ◈ 05 — DATASET, POWER QUERY & STAR SCHEMA

## 🗂️ Dataset Description

All source data resides in [`dataset/`](dataset/) as 7 UTF-8 CSV files:

| File | Table Type | Rows | Key Columns |
| :--- | :--- | ---: | :--- |
| `DimDate.csv` | Dimension | 1,096 | `DateKey`, `Date` (`2023-01-01` to `2025-12-31`), `Year`, `Quarter`, `Month`, `MonthName` |
| `DimBranch.csv` | Dimension | 500 | `BranchID` (`BR0001`–`BR0500`), `BranchName`, `City` (8 cities), `Zone` (5), `Region` (5) |
| `DimProduct.csv` | Dimension | 10 | `ProductCode`, `ProductName` (`Savings`, `Current`, `Salary`, `Fixed Deposit`, `Home Loan`, `Personal Loan`, `Vehicle Loan`, `Education Loan`, `Business Loan`, `Credit Card`) |
| `DimAccount.csv` | Dimension | 100,000 | `AccountID`, `BranchID`, `ProductCode`, `CustomerName` |
| `BranchDepositTargets.csv` | Fact (Targets) | 18,000 | `BranchID`, `Year`, `Month`, `DepositTarget` (2023–2025) |
| `FactTransactions.csv` | Fact | 500,000 | `TransactionID`, `DateKey`, `AccountID`, `BranchID`, `ProductCode`, `TransactionType`, `Amount` |
| `FactLoanRepayments.csv` | Fact | 150,000 | `RepaymentID`, `DateKey`, `AccountID`, `BranchID`, `ProductCode`, `EMIAmount`, `OutstandingBalance` |

## 🧹 Data Cleaning & Transformation (Power Query M)

Implemented in [`power_query/All_Queries.pq`](power_query/All_Queries.pq) and embedded in the TMDL partitions using the `DatasetFolderPath` parameter:
- **Header Promotion & Type Enforcement**: Promoted headers and enforced `Int64.Type`, `type date`, `Currency.Type`, and `type text` across all 7 tables.
- **Text Trimming**: Applied `Text.Trim` on `DimBranch` attributes (`BranchID`, `BranchName`, `City`, `Zone`, `Region`).
- **Derived Calendar Attributes (`DimDate`)**: Added `MonthShort`, `MonthYear` (`MMM yy`), `YearMonthSort` (`YYYYMM`), Indian April–March `FinancialYear` (`YYYY-YY`), and `FYQuarter` (`Q1`–`Q4`).
- **Product Categorization (`DimProduct`)**: Added `ProductCategory` (`Deposit` vs. `Loan / Credit`) to enable deposit-only donut filtering on Page 1.
- **Target Date Alignment (`BranchDepositTargets`)**: Computed `DateKey = [Year] * 10000 + [Month] * 100 + 1` to join monthly branch targets directly to `DimDate`.

## 🧠 Star Schema Data Model (10 Active Relationships)

Defined in [`HDFC_Banking_Analytics.SemanticModel/definition/relationships.tmdl`](HDFC_Banking_Analytics.SemanticModel/definition/relationships.tmdl) with **10 active single-direction (1-to-many) relationships**:
- `DimDate[DateKey]` → `FactTransactions[DateKey]`, `FactLoanRepayments[DateKey]`, `BranchDepositTargets[DateKey]`
- `DimBranch[BranchID]` → `FactTransactions[BranchID]`, `FactLoanRepayments[BranchID]`, `BranchDepositTargets[BranchID]`
- `DimProduct[ProductCode]` → `FactTransactions[ProductCode]`, `FactLoanRepayments[ProductCode]`
- `DimAccount[AccountID]` → `FactTransactions[AccountID]`, `FactLoanRepayments[AccountID]`

*(Connecting `DimBranch` and `DimProduct` directly to fact tables rather than chaining through `DimAccount` avoids ambiguous filter paths in VertiPaq.)*

---

# ◈ 06 — 24 DAX MEASURES OVERVIEW

All 24 measures live in the dedicated `_Measures` table ([`_Measures.tmdl`](HDFC_Banking_Analytics.SemanticModel/definition/tables/_Measures.tmdl) & [`dax/DAX_Measures.dax`](dax/DAX_Measures.dax)):

- **01_Deposits (9 measures)**: `Total Deposits (INR)`, `Total Deposits (Cr)`, `Total Deposits PY (Cr)`, `Deposit YoY Growth %`, `Deposit Target (INR)`, `Deposit Target (Cr)`, `Deposit Target PY (Cr)`, `Deposit Variance (Cr)`, `Target Achievement %`
- **02_Loans (8 measures)**: `Total Outstanding Loan (INR)`, `Total Outstanding Loan (Cr)`, `Total Outstanding Loan PY (Cr)`, `Loan Book YoY Growth %`, `Active Loan Accounts`, `Total EMI Collection (INR)`, `Total EMI Collection (Cr)`, `Average EMI Amount (INR)`
- **03_Branch_Performance (6 measures)**: `Total Branches`, `Total Transactions`, `Total Transaction Volume (Cr)`, `Average Transaction Value (INR)`, `Branch Achievement Rank`, `Top Performing Branch Name`
- **04_UI_Helpers (1 measure)**: `Data As Of Date`

---

# ◈ 07 — PROJECT WORKFLOW & TECHNOLOGY STACK

```text
RAW BANKING DATA (7 CSVs in dataset/)
        │
        ▼
POWER QUERY (M) — Type Casting, Trimming, FY & DateKey Derivation
        │
        ▼
STAR SCHEMA (TMDL) — 4 Dimensions, 3 Fact/Target Tables, 10 Relationships
        │
        ▼
DAX LAYER (_Measures) — 24 Time-Intelligence, KPI & Ranking Measures
        │
        ├──► Page 1: Deposits vs Targets
        ├──► Page 2: Loan Portfolio
        └──► Page 3: Branch Performance
```

| TECHNOLOGY | APPLICATION |
| :--- | :--- |
| **Microsoft Power BI Desktop (PBIP / PBIR / TMDL)** | Semantic modeling, report authoring, and interactive dashboards |
| **Power Query (M)** | Data cleaning, transformation, and `DatasetFolderPath` parameterization |
| **DAX** | 24 analytical measures and time-intelligence calculations |
| **Custom Theme & Assets** | `theme/HDFC_Banking_Theme.json` and standardized PNG/SVG icons |
| **GitHub** | Version control and PBIP project hosting |

---

# ◈ 08 — KEY BUSINESS INSIGHTS

- Across the 2023–2025 dataset, deposit transactions (`FactTransactions[TransactionType] = "Deposit"`) aggregate to **₹ 1,777.43 Cr** against **₹ 49,321.03 Cr** in branch deposit targets (`3.60%` overall achievement, `49.85%` YoY deposit growth).
- Deposit product distribution on Page 1 isolates **Savings**, **Current**, **Salary**, and **Fixed Deposit** accounts (excluding non-deposit loan/credit products via visual-level filtering).
- Loan portfolio analytics cover **150,000 repayment records** across 6 loan/credit products (`Home Loan`, `Personal Loan`, `Vehicle Loan`, `Education Loan`, `Business Loan`, `Credit Card`).
- Branch performance tracks **500 branches** and **500,000 transactions** across 7 channels (`UPI`, `NEFT`, `RTGS`, `ATM`, `Deposit`, `EMI`, `Withdrawal`).

---

# ◈ 09 — PROJECT STRUCTURE

```text
HDFC-Banking-Analytics/
├── HDFC_Banking_Analytics.pbip                # Main Power BI Project entry file
├── HDFC_Banking_Analytics.Report/             # PBIR report definition, 3 pages, bookmarks & theme resources
│   ├── definition.pbir
│   ├── definition/
│   └── StaticResources/RegisteredResources/
├── HDFC_Banking_Analytics.SemanticModel/      # TMDL semantic model (8 tables, 10 relationships, 24 measures)
│   ├── definition.pbism
│   └── definition/
├── dataset/                                   # 7 source CSV files
├── assets/                                    # Standardized PNG & SVG icons and HDFC logo assets
├── dax/                                       # DAX_Measures.dax
├── power_query/                               # All_Queries.pq
├── theme/                                     # HDFC_Banking_Theme.json
├── docs/                                      # POWER_BI_DESKTOP_SETUP.md
├── Documentation/                             # HDFC_Banking_Analytics_Project_Report.pdf
├── Output/                                    # Final rendered screenshots (PG-1.png, PG-2.png, PG-3.png)
├── .gitignore
└── README.md
```

---

# ◈ 10 — HOW TO OPEN THE PBIP PROJECT IN POWER BI DESKTOP

> **Note:** This repository uses the modern **Power BI Project (`.pbip`)** format (`HDFC_Banking_Analytics.pbip` + `HDFC_Banking_Analytics.Report/` + `HDFC_Banking_Analytics.SemanticModel/`), not a pre-compiled `.pbix` binary.

1. **Clone or download the repository**:
   ```bash
   git clone https://github.com/chandkhimani/HDFC-Banking-Analytics.git
   cd HDFC-Banking-Analytics
   ```
2. **Open the PBIP file**:
   - Double-click **`HDFC_Banking_Analytics.pbip`** in **Microsoft Power BI Desktop** (ensure *Power BI Project (.pbip)* support is enabled if using an older build).
3. **Update the local dataset folder path**:
   - Go to **Home → Transform data → Edit parameters**.
   - Set **`DatasetFolderPath`** to the local path of your `dataset` folder (for example, `C:\Users\<YourName>\...\HDFC-Banking-Analytics\dataset`) and click **OK**.
4. **Refresh & Enable Maps**:
   - Click **Home → Refresh** to load all 7 CSV files into the VertiPaq model.
   - To render the Bing Maps on all 3 pages, enable **File → Options and settings → Options → Global → Security → Use Map and Filled Map visuals**.
5. *(Optional)* Export a standalone `.pbix` anytime via **File → Save As → Power BI Report (`*.pbix`)**.

---

# ◈ 11 — CONCLUSION & FUTURE SCOPE

### Conclusion
The **HDFC Banking Analytics** PBIP project delivers a clean, modular, and visually consistent Star Schema BI solution with 24 DAX measures, Power Query ETL, and 3 executive dashboard pages adhering to HDFC branding.

### Future Scope
- Integrate **Loan Status / NPA Flag** and **Branch Type** (`Metro`, `Retail`, `Semi-Urban`, `Rural`) tables into the warehouse schema.
- Configure **Incremental Refresh** and **Row-Level Security (RLS)** by `Region` / `Zone` in Power BI Service.
- Automate scheduled refreshes via an On-Premises Data Gateway.

---

# ◈ 12 — SKILLS DEMONSTRATED & DEVELOPER DETAILS

<div align="center">

![Power BI](https://img.shields.io/badge/Power%20BI-PBIP%20DASHBOARD-F2C811?style=flat-square&logo=powerbi&logoColor=black)
![Data Cleaning](https://img.shields.io/badge/DATA-CLEANING-0078D4?style=flat-square)
![DAX](https://img.shields.io/badge/DAX-CALCULATIONS-70071B?style=flat-square)
![Data Modeling](https://img.shields.io/badge/DATA-MODELING-4CAF50?style=flat-square)
![Visualization](https://img.shields.io/badge/DATA-VISUALIZATION-FC5A0A?style=flat-square)

## 👩‍💻 CHAND KHIMANI

### BCA FINAL YEAR STUDENT

**Data Analytics | Power BI | Business Intelligence**

**Academic Mentor:** Mr. Girish Gondaliya  
**Project:** HDFC Banking Analytics Dashboard (`PBIP`)  
**Location:** India

</div>

---

# ◈ 13 — ACKNOWLEDGEMENTS

I would like to express my sincere gratitude to **Mr. Girish Gondaliya** for his valuable guidance, encouragement, and support throughout this project.

### Learning Resources
- [Microsoft Power BI Documentation](https://learn.microsoft.com/en-us/power-bi/)
- [Microsoft DAX Documentation](https://learn.microsoft.com/en-us/dax/)
- [Power BI Learning](https://learn.microsoft.com/en-us/training/powerplatform/power-bi)
- [DAX Guide](https://dax.guide/)
- [Power BI Community](https://community.fabric.microsoft.com/)

---

<div align="center">

# ✨ THANK YOU FOR VISITING! ✨

### Every number has a meaning.
### Every chart tells a story.
### Every insight opens a new opportunity.

**BUILT WITH PASSION • POWERED BY DATA • CREATED WITH POWER BI**

### — CHAND KHIMANI —

**BCA Final Year | Aspiring Data Analyst**

![Made With](https://img.shields.io/badge/Made%20With-❤️%20%26%20Power%20BI-E91E63?style=for-the-badge)

*Thank you for taking the time to explore my work!*

<sub>HDFC BANKING ANALYTICS | POWER BI PROJECT (PBIP)</sub>

</div>
