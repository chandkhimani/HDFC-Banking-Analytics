 <div align="center">

<img width="262" height="148" alt="HDFC Logo" src="https://github.com/user-attachments/assets/0fadbf10-fa7a-46ef-ac84-76c506bcda58" />

# ✦ HDFC BANKING ANALYTICS ✦

### NEXT-GEN BANKING BUSINESS INTELLIGENCE

**An Interactive Power BI Project | Data Analytics Project**

![Power BI](https://img.shields.io/badge/POWER%20BI-PBIP%20%2F%20TMDL-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-24%20MEASURES-0078D4?style=for-the-badge&logo=microsoft)
![Data Analytics](https://img.shields.io/badge/DATA-ANALYTICS-70071B?style=for-the-badge)
![Banking](https://img.shields.io/badge/DOMAIN-BANKING-FC5A0A?style=for-the-badge)

**500 BRANCHES** ◆ **100K ACCOUNTS** ◆ **500K TRANSACTIONS** ◆ **150K LOAN REPAYMENTS**

*“Behind every financial number lies an opportunity to discover a meaningful insight.”*

</div>

---

# ◈ 01 — PROJECT INTRODUCTION

Modern banking generates large volumes of transactional, deposit, and loan repayment data across multiple branches.

**HDFC Banking Analytics** is a three-page Power BI Business Intelligence project designed to convert banking datasets into meaningful visual insights.

The project follows a Star Schema data model and uses Power Query, DAX calculations, and interactive visualizations.

### Project Highlights

- Deposit Mobilization vs Monthly Targets.
- Loan Portfolio and EMI Collections.
- Branch Network and Transaction Performance.
- Financial Year and Regional Analysis.
- Interactive Filters and Dashboard Navigation.

---

# ◈ 02 — PROJECT AT A GLANCE

| PROJECT METRIC | VALUE |
|---|---:|
| Total Branches | **500** |
| Total Accounts | **100,000** |
| Transaction Records | **500,000** |
| Loan Repayment Records | **150,000** |
| Monthly Branch Targets | **18,000** |
| DAX Measures | **24** |
| Star Schema Relationships | **10** |
| Report Pages | **03** |
| CSV Datasets | **07** |
| Data Coverage | **2023–2025** |

---

# ◈ 03 — BUSINESS PROBLEM & OBJECTIVES

Banking operations generate large amounts of financial information. Raw CSV files alone do not provide an easy way to understand overall banking performance.

### Project Objectives

- Centralize seven banking CSV datasets.
- Clean and transform data using Power Query.
- Create a Star Schema data model.
- Develop 24 reusable DAX measures.
- Analyze deposits and monthly targets.
- Monitor loan portfolios and EMI collections.
- Compare branch-level performance.
- Build an interactive three-page dashboard.

---

# ◈ 04 — DASHBOARD SHOWCASE

## 🏦 PART A — DEPOSIT ANALYTICS

### PAGE 01 — DEPOSITS VS TARGETS

<img width="100%" alt="Page 1 - Deposits vs Targets" src="https://github.com/user-attachments/assets/4f9f6e04-3757-41cb-a19b-ac9c323dc0d4" />

*An analytical overview of banking deposits and target performance.*

**Interactive Slicers:**
- Financial Year
- Quarter
- Month
- Region
- Zone
- Branch
- Product Type

**KPIs:**
- Total Deposits (Cr)
- Deposit Target (Cr)
- Achievement %
- YoY Deposit Growth

**Visualizations:**
- Actual Deposits vs Target
- Monthly Deposit Trend
- Deposits by Product Type
- Geographic Deposit Distribution
- Branch Performance Matrix
- Key Insights

---

## 💳 PART B — LOAN PORTFOLIO ANALYTICS

### PAGE 02 — LOAN PORTFOLIO

<img width="100%" alt="Page 2 - Loan Portfolio" src="https://github.com/user-attachments/assets/2f0ee902-7dc4-414e-b089-f5b96ce8ed78" />

*An analytical view of the banking loan portfolio.*

**Interactive Slicers:**
- Financial Year
- Quarter
- Region
- Zone
- Branch
- Loan Product

**KPIs:**
- Total Loan Book (Cr)
- Active Loan Accounts
- EMI Collection (Cr)
- Average EMI Amount (INR)

**Visualizations:**
- Loan Portfolio by Product
- Outstanding Loan by Product
- EMI Collection Trend
- Loan Exposure by Geography
- EMI Collection by Product
- Loan Portfolio Matrix
- Key Insights

---

## 📈 PART C — BRANCH PERFORMANCE ANALYTICS

### PAGE 03 — BRANCH PERFORMANCE

<img width="100%" alt="Page 3 - Branch Performance" src="https://github.com/user-attachments/assets/a463855e-b25c-4ba2-b7fa-60359027e564" />

*An analytical overview of branch-level banking performance.*

**Interactive Slicers:**
- Financial Year
- Quarter
- Region
- Zone
- City
- Product

**KPIs:**
- Total Branches
- Total Transactions
- Average Transaction Value
- Best Performing Branch

**Visualizations:**
- Branch Network Performance
- Transaction Volume by Branch
- Transaction Trend
- Transaction Type Distribution
- Zone Performance: Deposits vs Loans
- Branch Performance Scorecard
- Key Insights

---

# ◈ 05 — DATASET ARCHITECTURE

The project uses seven CSV datasets.

| DATASET FILE | TABLE TYPE | ROWS |
|---|---|---:|
| DimDate.csv | Dimension | 1,096 |
| DimBranch.csv | Dimension | 500 |
| DimProduct.csv | Dimension | 10 |
| DimAccount.csv | Dimension | 100,000 |
| BranchDepositTargets.csv | Fact / Targets | 18,000 |
| FactTransactions.csv | Fact | 500,000 |
| FactLoanRepayments.csv | Fact | 150,000 |

### Data Coverage

**Start Date:** 01 January 2023

**End Date:** 31 December 2025

---

# ◈ 06 — DATA CLEANING & TRANSFORMATION

Data preparation was performed using **Power Query (M)**.

### Data Cleaning Steps

1. Promoted the first row as column headers.
2. Applied appropriate data types.
3. Used Text.Trim on branch attributes.
4. Created additional calendar attributes.
5. Derived Financial Year and FY Quarter.
6. Added ProductCategory classification.
7. Created DateKey for monthly deposit targets.

### Important Transformations

- Header Promotion
- Data Type Enforcement
- Text Trimming
- Date and Calendar Preparation
- Product Categorization
- Target Date Alignment

These transformations prepare the datasets for consistent reporting and analysis.

---

# ◈ 07 — STAR SCHEMA DATA MODEL

The project uses a Star Schema with four dimension tables and three fact/target tables.

### Dimension Tables

- DimDate
- DimBranch
- DimProduct
- DimAccount

### Fact and Target Tables

- FactTransactions
- FactLoanRepayments
- BranchDepositTargets

### Model Relationships

**10 Active Relationships:**

- DimDate → FactTransactions
- DimDate → FactLoanRepayments
- DimDate → BranchDepositTargets
- DimBranch → FactTransactions
- DimBranch → FactLoanRepayments
- DimBranch → BranchDepositTargets
- DimProduct → FactTransactions
- DimProduct → FactLoanRepayments
- DimAccount → FactTransactions
- DimAccount → FactLoanRepayments

All relationships use single-direction filtering.

---

# ◈ 08 — 24 DAX MEASURES OVERVIEW

All measures are organized in the dedicated `_Measures` table.

### 01 — Deposits (9 Measures)

- Total Deposits (INR)
- Total Deposits (Cr)
- Total Deposits PY (Cr)
- Deposit YoY Growth %
- Deposit Target (INR)
- Deposit Target (Cr)
- Deposit Target PY (Cr)
- Deposit Variance (Cr)
- Target Achievement %

### 02 — Loans (8 Measures)

- Total Outstanding Loan (INR)
- Total Outstanding Loan (Cr)
- Total Outstanding Loan PY (Cr)
- Loan Book YoY Growth %
- Active Loan Accounts
- Total EMI Collection (INR)
- Total EMI Collection (Cr)
- Average EMI Amount (INR)

### 03 — Branch Performance (6 Measures)

- Total Branches
- Total Transactions
- Total Transaction Volume (Cr)
- Average Transaction Value (INR)
- Branch Achievement Rank
- Top Performing Branch Name

### 04 — UI Helpers (1 Measure)

- Data As Of Date

---

# ◈ 09 — KEY BUSINESS INSIGHTS

The project provides analytical visibility into:

**01 — Deposit Performance**

Deposit transactions aggregate to ₹1,777.43 Cr against ₹49,321.03 Cr in branch deposit targets.

**02 — Deposit Growth**

The documented overall YoY deposit growth is 49.85%.

**03 — Deposit Product Distribution**

Analyze Savings, Current, Salary, and Fixed Deposit products.

**04 — Loan Portfolio**

Analyze 150,000 loan repayment records across six loan/credit products.

**05 — Branch Performance**

Compare 500 branches and 500,000 transaction records.

**06 — Transaction Channels**

Explore UPI, NEFT, RTGS, ATM, Deposit, EMI, and Withdrawal.

*Note: These are dataset-level project metrics; dashboard filters may change the displayed values.*

---

# ◈ 10 — PROJECT WORKFLOW & TECHNOLOGY STACK

### End-to-End Analytics Pipeline

```text
RAW BANKING DATA
       |
       ▼
7 CSV DATASETS
       |
       ▼
POWER QUERY (M)
Data Cleaning & Transformation
       |
       ▼
STAR SCHEMA
4 Dimensions + 3 Fact/Target Tables
       |
       ▼
DAX MEASURES
24 Analytical Calculations
       |
       ▼
POWER BI DASHBOARDS
       |
       ├── Deposits vs Targets
       ├── Loan Portfolio
       └── Branch Performance
       |
       ▼
BUSINESS INSIGHTS
```

### Technology Stack

| TECHNOLOGY | APPLICATION |
|---|---|
| Microsoft Power BI Desktop | Dashboard Development |
| Power Query (M) | Data Cleaning and Transformation |
| DAX | Analytical Calculations |
| Star Schema | Data Modeling |
| CSV | Source Datasets |
| GitHub | Version Control and Project Hosting |

---

# ◈ 11 — PROJECT STRUCTURE

```text
HDFC-Banking-Analytics/
│
├── HDFC_Banking_Analytics.pbix
│
├── dataset/
│   ├── DimDate.csv
│   ├── DimBranch.csv
│   ├── DimProduct.csv
│   ├── DimAccount.csv
│   ├── BranchDepositTargets.csv
│   ├── FactTransactions.csv
│   └── FactLoanRepayments.csv
│
├── output/
│   ├── PG-1.png
│   ├── PG-2.png
│   └── PG-3.png
│
├── assets/
│   └── Dashboard icons and logo assets
│
└── README.md
```

---

# ◈ 12 — HOW TO DOWNLOAD & OPEN THE PROJECT

### Step 01 — Download Repository

Visit the GitHub repository:

https://github.com/chandkhimani/HDFC-Banking-Analytics

Click **Code → Download ZIP**.

### Step 02 — Extract Files

Extract the downloaded ZIP folder.

### Step 03 — Open Power BI Report

Open:

`HDFC_Banking_Analytics.pbix`

using Microsoft Power BI Desktop.

### Step 04 — Explore Dashboard

Navigate through all three report pages:

- Deposits vs Targets
- Loan Portfolio
- Branch Performance

### Step 05 — Optional Data Refresh

To refresh from the included CSV datasets:

1. Open Home → Transform Data.
2. Select Edit Parameters.
3. Update `DatasetFolderPath` to the extracted `dataset` folder.
4. Apply the changes.
5. Select Refresh.

**Note:** The PBIX contains the embedded data model and report pages. A local CSV path update is required only when refreshing from the downloaded CSV files.

### Step 06 — Map Visuals

If map visuals are disabled, check:

File → Options and Settings → Options → Global → Security.

Enable Map and Filled Map visuals if required.

---

# ◈ 13 — PROJECT DEMONSTRATION

<div align="center">

## 🎬 WATCH THE DASHBOARD IN ACTION

**Explore the complete HDFC Banking Analytics project presentation.**

https://drive.google.com/file/d/1x7O8BFsIJLQXo1gEF6droFNIFlcMGbAG/view?usp=sharing

**Video Duration:** 12–13 Minutes

**Project:** HDFC Banking Analytics

**Tool:** Microsoft Power BI Desktop

*Discover the project workflow, dataset preparation, data modeling, DAX measures, and all three interactive dashboard pages.*

</div>

---

# ◈ 14 — CONCLUSION & FUTURE SCOPE

### Conclusion

The HDFC Banking Analytics project demonstrates how raw banking datasets can be transformed into meaningful business intelligence using Power BI.

The project combines data preparation, Star Schema modeling, DAX calculations, and interactive dashboard development.

It provides a consolidated view of deposit performance, loan portfolios, and branch-level operations.

### Future Scope

- Add Loan Status and NPA analysis.
- Introduce customer segmentation.
- Implement Row-Level Security.
- Configure Incremental Refresh.
- Automate scheduled data refresh.
- Extend analytical capabilities with additional datasets.

---

# ◈ 15 — SKILLS DEMONSTRATED

- Data Analytics
- Power BI Dashboard Development
- Power Query
- DAX Calculations
- Data Cleaning
- Data Transformation
- Star Schema Modeling
- Data Relationships
- KPI Development
- Interactive Data Visualization
- Business Intelligence
- GitHub Version Control

---

# ◈ 16 — ABOUT THE DEVELOPER

<div align="center">

## 👩‍💻 CHAND KHIMANI

### BCA FINAL YEAR STUDENT

**Data Analytics | Power BI | Business Intelligence**

Currently exploring Data Analytics and developing practical projects to strengthen my knowledge of data visualization, analytical thinking, and business intelligence.

**Academic Mentor:** Mr. Girish Gondaliya

**Project:** HDFC Banking Analytics Dashboard

**Location:** India

</div>

---

# ◈ 17 — ACKNOWLEDGEMENTS

I would like to express my sincere gratitude to **Mr. Girish Gondaliya** for his valuable guidance, encouragement, and support throughout this project.

I am also thankful to the learning resources and communities that helped me strengthen my understanding of Power BI and Data Analytics.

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

<sub>HDFC BANKING ANALYTICS | POWER BI PROJECT</sub>

</div>
