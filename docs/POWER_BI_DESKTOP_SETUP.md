# Power BI Desktop Setup & Verification Guide

This project is delivered as a **Power BI Project (`.pbip`)** using TMDL semantic model definitions and a 3-page report definition. Follow these steps on a Windows machine with **Power BI Desktop** installed to load the data, test interactions, and save a compiled `.pbix`.

## Prerequisites
- **Microsoft Power BI Desktop** (latest 2024/2025+ release with PBIP/TMDL support).
- Ensure **PBIP** preview features (if on an older build) are enabled under:
  `File > Options and settings > Options > Preview features > Power BI Project (.pbip) save option`.

## Step 1: Open the Project
1. Double-click `D:\POWER BI\PR-3\HDFC_Banking_Analytics\HDFC_Banking_Analytics.pbip` (or open it via `File > Open report > Browse this device` in Power BI Desktop).
2. Power BI Desktop will load the Semantic Model (`HDFC_Banking_Analytics.SemanticModel`) and Report (`HDFC_Banking_Analytics.Report`).

## Step 2: Verify the Dataset Path Parameter
1. Go to **Home > Transform data > Edit parameters**.
2. Confirm `DatasetFolderPath` points to:
   `D:\POWER BI\PR-3\HDFC_Banking_Analytics\dataset`
3. If you moved the repository to another folder or PC, update `DatasetFolderPath` to your local `dataset` directory and click **OK**.

## Step 3: Load & Refresh Data
1. Click **Home > Refresh** to import all 7 CSV tables (including 500,000 rows in `FactTransactions` and 150,000 rows in `FactLoanRepayments`).
2. Verify in **Model view** that all 10 Star Schema relationships are active and single-direction (`DimDate`, `DimBranch`, `DimProduct`, `DimAccount` → Facts).

## Step 4: Configure Bookmarks & Assets (Optional Polish)
1. **Clear Filters Button**: Create a bookmark named `ClearFilters` with all slicers reset, then bind each page's red `Clear Filters` button (`Action > Type: Bookmark > ClearFilters`).
2. **SVG Icons / Logo**: Insert the SVG files from `assets/images/` (`hdfc_logo.svg`, `sidebar_building.svg`) and `assets/icons/` onto the header, sidebar, and KPI cards if desired.
3. **Slicer Style**: Set the top slicer visuals to **Dropdown** format under `Format visual > Slicer settings > Options > Style > Dropdown` to match the reference screenshots.

## Step 5: Test & Save as `.pbix`
1. Test all 3 sidebar navigation buttons (`Deposits vs Targets`, `Loan Portfolio`, `Branch Performance`) using `Ctrl + Click`.
2. Test cross-filtering across slicers, charts, maps, and matrices.
3. Save as a compiled `.pbix`: `File > Save As > Power BI Report (*.pbix)`.
4. Export screenshots of all 3 pages for your GitHub repository.
