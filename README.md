 <div align="center">

<img width="262" height="148" alt="image" src="https://github.com/user-attachments/assets/0fadbf10-fa7a-46ef-ac84-76c506bcda58" />


# ✦ HDFC BANKING ANALYTICS ✦

### NEXT-GEN BANKING BUSINESS INTELLIGENCE

**An Interactive Power BI Dashboard | Data Analytics Project**

![Power BI](https://img.shields.io/badge/POWER%20BI-ADVANCED-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-ANALYTICS-0078D4?style=for-the-badge&logo=microsoft)
![Data Analytics](https://img.shields.io/badge/DATA-ANALYTICS-70071B?style=for-the-badge)
![Banking](https://img.shields.io/badge/DOMAIN-BANKING-FC5A0A?style=for-the-badge)

**500 BRANCHES** &nbsp; ◆ &nbsp; **100K ACCOUNTS** &nbsp; ◆ &nbsp; **500K TRANSACTIONS**

*“Behind every financial number lies an opportunity to discover a meaningful insight.”*

</div>

---

# ◈ 01 — PROJECT INTRODUCTION

## 📌 Overview

The **HDFC Banking Analytics Dashboard** is an interactive Business Intelligence project developed using Microsoft Power BI.

This project transforms banking datasets into meaningful visual insights through data preparation, analytical modeling, DAX calculations, and interactive visualizations.

It provides a consolidated analytical view of:

- Deposit performance and targets.
- Loan portfolio distribution.
- Branch-level performance.
- Banking transactions and account information.
- Financial trends and comparative analysis.

### 🎯 Project Vision

To transform raw banking data into actionable business intelligence through professional dashboard development and data-driven analysis.

---

# ◈ 02 — PROJECT AT A GLANCE

<div align="center">

| PROJECT METRIC | VALUE |
|:---:|:---:|
| 🏦 Total Branches | **500** |
| 👤 Total Accounts | **100,000** |
| 💳 Transaction Records | **500,000** |
| 📑 Loan Repayment Records | **150,000** |
| 📊 Report Pages | **03** |
| 🗂️ CSV Datasets | **07** |
| 📅 Data Coverage | **2023–2025** |

</div>

### 📅 Data Coverage

**Start Date:** 01 January 2023

**End Date:** 31 December 2025

---

# ◈ 03 — BUSINESS PROBLEM & OBJECTIVES

## 🎯 Problem Statement

Banking operations generate large volumes of financial and transactional data. However, raw datasets alone do not provide an immediate understanding of business performance.

The challenge is to organize this information into an interactive analytical solution that helps users explore deposits, loan portfolios, and branch-level performance.

### Project Objectives

- Monitor deposit performance against targets.
- Analyze loan portfolio distribution.
- Evaluate branch-level performance.
- Explore banking transactions.
- Analyze account and product information.
- Understand financial performance across time.
- Develop interactive Power BI dashboards.
- Present complex banking data through clear visualizations.

---

# ◈ 04 — DASHBOARD SHOWCASE

## 🏦 PART A — DEPOSIT ANALYTICS

<div align="center">

### PAGE 01 — DEPOSITS VS TARGETS

<img width="482" height="276" alt="PG-1" src="https://github.com/user-attachments/assets/4f9f6e04-3757-41cb-a19b-ac9c323dc0d4" />


*An analytical overview of banking deposits and target performance.*

</div>

### 📊 What This Page Delivers

The Deposits vs Targets page focuses on understanding deposit performance and comparing actual results against assigned targets.

| ANALYTICAL AREA | PURPOSE |
|---|---|
| Deposit KPIs | Monitor deposit performance |
| Deposit vs Targets | Compare actual deposits with targets |
| Time Analysis | Explore deposit trends |
| Branch Analysis | Compare branch-level performance |
| Interactive Filters | Explore selected data segments |

---

## 💳 PART B — LOAN PORTFOLIO ANALYTICS

<div align="center">

### PAGE 02 — LOAN PORTFOLIO

<img width="578" height="327" alt="PG-2" src="https://github.com/user-attachments/assets/2f0ee902-7dc4-414e-b089-f5b96ce8ed78" />

*An analytical view of the banking loan portfolio.*

</div>

### 🔍 What This Page Delivers

The Loan Portfolio page provides an analytical perspective on loan-related data and repayment information.

| ANALYTICAL AREA | PURPOSE |
|---|---|
| Loan KPIs | Understand loan portfolio metrics |
| Loan Product Analysis | Explore loan product distribution |
| Repayment Analysis | Analyze repayment records |
| Portfolio Trends | Explore loan-related trends |
| Interactive Filters | Compare selected data segments |

---

## 📈 PART C — BRANCH PERFORMANCE ANALYTICS

<div align="center">

### PAGE 03 — BRANCH PERFORMANCE

<img width="577" height="327" alt="PG-3" src="https://github.com/user-attachments/assets/22dd42ca-505b-4dc5-84f7-447d8cc55e3e" />


*An analytical overview of branch-level banking performance.*

</div>

### 📍 What This Page Delivers

The Branch Performance page focuses on analyzing banking performance across branches, cities, zones, and regions.

| ANALYTICAL AREA | PURPOSE |
|---|---|
| Branch KPIs | Monitor branch performance |
| City Analysis | Compare city-level performance |
| Zone Analysis | Explore zone-level distribution |
| Region Analysis | Understand regional performance |
| Branch Comparison | Evaluate differences across branches |

---

# ◈ 05 — DATASET ARCHITECTURE

## 🗂️ Dataset Information

This project uses seven CSV datasets to support banking analysis.

| DATASET FILE | DESCRIPTION |
|---|---|
| `DimDate.csv` | Date dimension and calendar information |
| `DimBranch.csv` | Branch details and geographical information |
| `DimProduct.csv` | Banking products and classifications |
| `DimAccount.csv` | Account-related information |
| `BranchDepositTargets.csv` | Branch-wise deposit targets |
| `FactTransactions.csv` | Banking transaction records |
| `FactLoanRepayments.csv` | Loan repayment records |

### 🧠 Data Model Architecture

The semantic model organizes data using dimension and fact tables.

| MODEL COMPONENT | ROLE |
|---|---|
| DimDate | Time-based analysis |
| DimBranch | Branch and geographical analysis |
| DimProduct | Banking product analysis |
| DimAccount | Account-level information |
| BranchDepositTargets | Deposit target analysis |
| FactTransactions | Transaction analysis |
| FactLoanRepayments | Loan repayment analysis |
| Measures | Centralized analytical calculations |

---

# ◈ 06 — PROJECT WORKFLOW

## 🔄 End-to-End Analytics Pipeline

```text
              RAW BANKING DATA
                     |
                     ▼
          ┌─────────────────────┐
          │   DATA COLLECTION   │
          │      CSV Files      │
          └──────────┬──────────┘
                     |
                     ▼
          ┌─────────────────────┐
          │    DATA CLEANING    │
          │     Power Query     │
          └──────────┬──────────┘
                     |
                     ▼
          ┌─────────────────────┐
          │    DATA MODELING    │
          │ Tables & Relations  │
          └──────────┬──────────┘
                     |
                     ▼
          ┌─────────────────────┐
          │   DAX CALCULATIONS  │
          │   KPIs & Measures   │
          └──────────┬──────────┘
                     |
          ┌──────────┼──────────┐
          ▼          ▼          ▼
       DEPOSIT      LOAN       BRANCH
      ANALYTICS   ANALYTICS  PERFORMANCE
          |          |          |
          └──────────┼──────────┘
                     ▼
          ┌─────────────────────┐
          │ INTERACTIVE REPORT  │
          │ FILTERS & VISUALS   │
          └──────────┬──────────┘
                     |
                     ▼
              BUSINESS INSIGHTS
```

---

# ◈ 07 — TECHNOLOGY STACK

| TECHNOLOGY | APPLICATION |
|---|---|
| Microsoft Power BI Desktop | Dashboard development |
| Power Query | Data cleaning and transformation |
| DAX | Analytical measures and calculations |
| CSV | Dataset format |
| Data Modeling | Analytical data organization |
| GitHub | Project hosting and version control |

### ⚡ Core Power BI Concepts

- Data transformation
- Data relationships
- Data modeling
- DAX measures
- KPI development
- Interactive slicers
- Data visualization
- Dashboard navigation
- Business Intelligence reporting

---

# ◈ 08 — ANALYTICAL CAPABILITIES

## 📊 Banking Intelligence

**01 — Deposit Performance**

Understand deposit performance and target comparisons.

**02 — Loan Portfolio Analysis**

Explore loan portfolio information and repayment records.

**03 — Branch Intelligence**

Compare banking performance across different branches.

**04 — Geographical Analysis**

Explore banking data across cities, zones, and regions.

**05 — Time-Series Analysis**

Analyze available banking data across the selected date range.

**06 — Product Analysis**

Understand the distribution of banking products.

**07 — Transaction Analysis**

Explore transaction-level information through interactive reporting.

*Note: These are analytical capabilities of the project. Actual business conclusions should be drawn from the dashboard's underlying data and filters.*

---

# ◈ 09 — KEY PROJECT FEATURES

| FEATURE | DESCRIPTION |
|---|---|
| Interactive Dashboard | Three analytical report pages |
| Deposit Analytics | Deposit vs target analysis |
| Loan Analytics | Loan portfolio analysis |
| Branch Analytics | Branch performance reporting |
| Data Modeling | Connected analytical tables |
| DAX Measures | Centralized calculations |
| Dynamic Filtering | Interactive report exploration |
| Dashboard Navigation | Easy switching between pages |

---

# ◈ 10 — PROJECT STRUCTURE

```text
HDFC-Banking-Analytics/
│
├── assets/
│   ├── hdfc_logo.png
│   └── Dashboard Assets & Icons
│
├── Dataset/
│   ├── DimDate.csv
│   ├── DimBranch.csv
│   ├── DimProduct.csv
│   ├── DimAccount.csv
│   ├── BranchDepositTargets.csv
│   ├── FactTransactions.csv
│   └── FactLoanRepayments.csv
│
├── Screenshots/
│   ├── Page1_Actual.png
│   ├── Page2_Actual.png
│   └── Page3_Actual.png
│
└── HDFC_Dashboard.pbix
```

---

# ◈ 11 — HOW TO RUN THE PROJECT

## 🚀 Getting Started

### STEP 01 — Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### STEP 02 — Open the Project Folder

```bash
cd HDFC-Banking-Analytics
```

### STEP 03 — Open the Power BI File

Open:

```text
HDFC_Dashboard.pbix
```

### STEP 04 — Configure Dataset Paths

If Power BI requests the source files, configure the paths to the CSV files inside the `Dataset` folder.

### STEP 05 — Refresh the Data

Use the Refresh option in Power BI Desktop if required.

### STEP 06 — Explore the Dashboard

Navigate through all three report pages and explore the available filters and visualizations.

---

# ◈ 12 — SKILLS DEMONSTRATED

<div align="center">

![Power BI](https://img.shields.io/badge/Power%20BI-DASHBOARD-F2C811?style=flat-square&logo=powerbi&logoColor=black)
![Data Cleaning](https://img.shields.io/badge/DATA-CLEANING-0078D4?style=flat-square)
![DAX](https://img.shields.io/badge/DAX-CALCULATIONS-70071B?style=flat-square)
![Data Modeling](https://img.shields.io/badge-DATA-MODELING-4CAF50?style=flat-square)
![Visualization](https://img.shields.io/badge-DATA-VISUALIZATION-FC5A0A?style=flat-square)

</div>

- Data Analytics
- Data Cleaning and Transformation
- Power Query
- DAX Calculations
- Data Modeling
- Business Intelligence
- KPI Development
- Financial Data Analysis
- Interactive Dashboard Design
- Data Visualization
- Analytical Thinking

---

# ◈ 13 — FUTURE ENHANCEMENTS

The project can be extended with additional analytical capabilities:

- Advanced banking performance analysis.
- Additional loan portfolio metrics.
- More detailed branch comparisons.
- Advanced time-series analysis.
- Additional interactive reporting pages.
- Enhanced analytical measures.
- Further data quality monitoring.

These enhancements require appropriate source data and validated calculations.

---

# ◈ 14 — PROJECT DEMONSTRATION

<div align="center">

## 🎬 WATCH THE DASHBOARD IN ACTION

**Explore the HDFC Banking Analytics dashboard demonstration.**

[▶ ADD YOUR PROJECT DEMONSTRATION VIDEO LINK HERE]

*Video demonstration can be added here.*

</div>

---

# ◈ 15 — ABOUT THE DEVELOPER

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

# ◈ 16 — ACKNOWLEDGEMENTS

I would like to express my sincere gratitude to **Mr. Girish Gondaliya** for his valuable guidance, encouragement, and support throughout this learning journey.

I am also thankful to the learning resources and communities that helped me develop my understanding of Microsoft Power BI and Data Analytics.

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

**This project represents my journey of learning, exploring, and growing in the world of Data Analytics.**

**BUILT WITH PASSION • POWERED BY DATA • CREATED WITH POWER BI**

### — CHAND KHIMANI —

**BCA Final Year | Aspiring Data Analyst**

![Made With](https://img.shields.io/badge/Made%20With-❤️%20%26%20Power%20BI-E91E63?style=for-the-badge)

*Thank you for taking the time to explore my work!*

</div>

---

<div align="center">

<sub>HDFC BANKING ANALYTICS | POWER BI PROJECT</sub>

</div>
