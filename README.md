# HDFC Banking Analytics — Power BI Business Intelligence Project

An enterprise-grade, three-page Power BI analytics solution (**PBIP / TMDL / PBIR**) designed around a clean **Star Schema** data model over **500,000 banking transactions**, **150,000 loan repayments**, **100,000 customer accounts**, **500 branches**, and **18,000 monthly branch deposit targets** (2023–2025).

---

## 1. Project Introduction

Modern retail banking generates high-volume transactional, deposit, and loan repayment data across hundreds of branches. **HDFC Banking Analytics** transforms raw CSV operational extracts into an interactive, executive-ready Power BI dashboard suite modeled on HDFC Bank's visual identity (`#002B5B` Navy, `#ED1C24` / `#C8102E` Red, `#F4F6F9` Canvas Gray).

---

## 2. Project Objectives

- Centralize multi-table banking data (`DimDate`, `DimBranch`, `DimProduct`, `DimAccount`, `BranchDepositTargets`, `FactTransactions`, `FactLoanRepayments`) into a normalized **Star Schema**.
- Track **Deposit Mobilization vs. Monthly Targets** across financial years, quarters, regions, zones, branches, and deposit products.
- Analyze **Loan Portfolio Exposure & EMI Collections** across loan products and branch hierarchies.
- Monitor **Branch Network & Transaction Channel Performance** across 500 branches and 7 transaction types (`UPI`, `NEFT`, `RTGS`, `ATM`, `Deposit`, `EMI`, `Withdrawal`).
- Deliver a consistent, accessible UI with unified icon sizing, cross-page navigation, and drill-down hierarchies.

---

## 3. Tools & Technologies

| Tool / Technology | Purpose |
| :--- | :--- |
| **Microsoft Power BI Desktop (PBIP / PBIR / TMDL)** | Semantic modeling, report authoring, and interactive visualization |
| **Power Query (M Language)** | CSV ingestion, data type enforcement, trimming, and derived columns |
| **DAX (Data Analysis Expressions)** | 24 time-intelligence, KPI, ranking, and aggregation measures |
| **Custom JSON Theme (`HDFC_Banking_Theme.json`)** | Standardized HDFC color palette, card borders, and typography |
| **Custom PNG Icon Assets (`assets/png/`)** | Standardized navigation, KPI, header, action, and insights icons |

---

## 4. Dataset Description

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

---

## 5. Data Cleaning & Transformation (Power Query M)

Implemented in [`power_query/All_Queries.pq`](power_query/All_Queries.pq) and embedded in the TMDL partitions using the `DatasetFolderPath` parameter:
- **Header Promotion & Type Enforcement**: Promoted headers and enforced `Int64.Type`, `type date`, `Currency.Type`, and `type text` across all 7 tables.
- **Text Trimming**: Applied `Text.Trim` on `DimBranch` attributes (`BranchID`, `BranchName`, `City`, `Zone`, `Region`).
- **Derived Calendar Attributes (`DimDate`)**: Added `MonthShort`, `MonthYear` (`MMM yy`), `YearMonthSort` (`YYYYMM`), Indian April–March `FinancialYear` (`YYYY-YY`), and `FYQuarter` (`Q1`–`Q4`).
- **Product Categorization (`DimProduct`)**: Added `ProductCategory` (`Deposit` vs. `Loan / Credit`) to enable clean deposit-only donut filtering.
- **Target Date Alignment (`BranchDepositTargets`)**: Computed `DateKey = [Year] * 10000 + [Month] * 100 + 1` to join monthly branch targets directly to `DimDate`.

---

## 6. Star Schema Data Model

Defined in [`HDFC_Banking_Analytics.SemanticModel/definition/relationships.tmdl`](HDFC_Banking_Analytics.SemanticModel/definition/relationships.tmdl) with **10 active single-direction (1-to-many) relationships**:
- `DimDate[DateKey]` → `FactTransactions[DateKey]`, `FactLoanRepayments[DateKey]`, `BranchDepositTargets[DateKey]`
- `DimBranch[BranchID]` → `FactTransactions[BranchID]`, `FactLoanRepayments[BranchID]`, `BranchDepositTargets[BranchID]`
- `DimProduct[ProductCode]` → `FactTransactions[ProductCode]`, `FactLoanRepayments[ProductCode]`
- `DimAccount[AccountID]` → `FactTransactions[AccountID]`, `FactLoanRepayments[AccountID]`

*(Connecting `DimBranch` and `DimProduct` directly to fact tables rather than chaining through `DimAccount` avoids ambiguous filter paths in VertiPaq.)*

---

## 7. 24 DAX Measures Overview

All 24 measures live in the dedicated `_Measures` table ([`_Measures.tmdl`](HDFC_Banking_Analytics.SemanticModel/definition/tables/_Measures.tmdl) & [`dax/DAX_Measures.dax`](dax/DAX_Measures.dax)):

- **01_Deposits (9 measures)**: `Total Deposits (INR)`, `Total Deposits (Cr)`, `Total Deposits PY (Cr)`, `Deposit YoY Growth %`, `Deposit Target (INR)`, `Deposit Target (Cr)`, `Deposit Target PY (Cr)`, `Deposit Variance (Cr)`, `Target Achievement %`
- **02_Loans (8 measures)**: `Total Outstanding Loan (INR)`, `Total Outstanding Loan (Cr)`, `Total Outstanding Loan PY (Cr)`, `Loan Book YoY Growth %`, `Active Loan Accounts`, `Total EMI Collection (INR)`, `Total EMI Collection (Cr)`, `Average EMI Amount (INR)`
- **03_Branch_Performance (6 measures)**: `Total Branches`, `Total Transactions`, `Total Transaction Volume (Cr)`, `Average Transaction Value (INR)`, `Branch Achievement Rank`, `Top Performing Branch Name`
- **04_UI_Helpers (1 measure)**: `Data As Of Date`

---

## 8. Three Dashboard Pages

1. **Page 1 — Deposits vs Targets (`ReportSectionPage1`)**:
   - **Slicers**: Financial Year, Quarter, Month, Region, Zone, Branch, Product Type + Clear Filters.
   - **KPIs**: Total Deposits (Cr), Deposit Target (Cr), Achievement %, YoY Deposit Growth.
   - **Visuals**: Actual Deposits vs Target (Monthly), Deposit Trend (`Year > Quarter > Month`), Deposits by Product Type (filtered to `Deposit` category), Geographic Deposit Distribution (`City`), Deposit Performance by Branch Hierarchy Matrix, Key Insights.
2. **Page 2 — Loan Portfolio (`ReportSectionPage2`)**:
   - **Slicers**: Financial Year, Quarter, Region, Zone, Branch, Loan Product + Clear Filters.
   - **KPIs**: Total Loan Book (Cr), Active Loan Accounts, EMI Collection (Cr), Average EMI Amount (INR).
   - **Visuals**: Loan Portfolio by Product (Treemap), Outstanding Loan Amount by Product (Bar), EMI Collection Trend, Loan Exposure by Geography (Map), EMI Collection by Product (Donut), Loan Portfolio Matrix, Key Insights.
3. **Page 3 — Branch Performance (`ReportSectionPage3`)**:
   - **Slicers**: Financial Year, Quarter, Region, Zone, City, Product + Clear Filters.
   - **KPIs**: Total Branches, Total Transactions, Avg Transaction Value (INR), Best Performing Branch.
   - **Visuals**: Branch Network Performance (Map), Transaction Volume by Branch Hierarchy (Bar), Transactions Trend, Transaction Type Distribution (Donut), Zone Performance: Deposits vs Loans (Column), Branch Performance Scorecard (Matrix), Key Insights.

---

## 9. Key Business Insights

- Across the 2023–2025 dataset, total deposit transactions (`FactTransactions[TransactionType] = "Deposit"`) aggregate to **₹ 1,777.43 Cr** against **₹ 49,321.03 Cr** in branch deposit targets (`3.60%` overall achievement, `49.85%` YoY deposit growth).
- Deposit product distribution is balanced across **Savings**, **Current**, **Salary**, and **Fixed Deposit** accounts (excluding non-deposit loan/credit products via visual-level filtering).
- Loan portfolio analytics cover **150,000 repayment records** across 6 loan/credit products (`Home Loan`, `Personal Loan`, `Vehicle Loan`, `Education Loan`, `Business Loan`, `Credit Card`).
- Branch performance tracks **500 branches** and **500,000 transactions** across 7 channels (`UPI`, `NEFT`, `RTGS`, `ATM`, `Deposit`, `EMI`, `Withdrawal`).

---

## 10. Conclusion & Future Scope

### Conclusion
The **HDFC Banking Analytics** PBIP project delivers a structured, scalable, and visually consistent Star Schema BI solution with 24 DAX measures, clean Power Query transformations, and 3 executive dashboard pages adhering to HDFC branding.

### Future Scope
- Integrate **Loan Status / NPA Flag** and **Branch Type** (`Metro`, `Retail`, `Semi-Urban`, `Rural`) tables into the warehouse schema for delinquency and branch-tier analytics.
- Configure **Incremental Refresh** and **Row-Level Security (RLS)** by `Region` / `Zone` in Power BI Service.
- Automate scheduled CSV refreshes via an On-Premises Data Gateway.

---

## 11. Author & Guidance

- **Author**: Chand Khimani
- **Program**: BCA Final Year
- **Guided by**: Mr. Girish Gondaliya
