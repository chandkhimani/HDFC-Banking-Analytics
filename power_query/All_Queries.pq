// ============================================================================
// HDFC Banking Analytics - Power Query (M) Transformation Scripts
// Parameter: DatasetFolderPath = "D:\POWER BI\PR-3\HDFC_Banking_Analytics\dataset"
// ============================================================================

// --- 1. Parameter: DatasetFolderPath ---
"D:\POWER BI\PR-3\HDFC_Banking_Analytics\dataset" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=true]

// --- 2. DimDate ---
let
    Source = Csv.Document(File.Contents(DatasetFolderPath & "\DimDate.csv"), [Delimiter=",", Columns=6, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"DateKey", Int64.Type},
        {"Date", type date},
        {"Year", Int64.Type},
        {"Quarter", type text},
        {"Month", Int64.Type},
        {"MonthName", type text}
    }),
    AddMonthShort = Table.AddColumn(Typed, "MonthShort", each Date.ToText([Date], "MMM"), type text),
    AddMonthYear = Table.AddColumn(AddMonthShort, "MonthYear", each Date.ToText([Date], "MMM yy"), type text),
    AddYearMonthSort = Table.AddColumn(AddMonthYear, "YearMonthSort", each [Year] * 100 + [Month], Int64.Type),
    AddFinancialYear = Table.AddColumn(AddYearMonthSort, "FinancialYear", each
        let
            fyStart = if [Month] >= 4 then [Year] else [Year] - 1,
            fyEnd = Text.End(Text.From(fyStart + 1), 2)
        in
            Text.From(fyStart) & "-" & fyEnd,
        type text),
    AddFYQuarter = Table.AddColumn(AddFinancialYear, "FYQuarter", each
        if [Month] >= 4 and [Month] <= 6 then "Q1"
        else if [Month] >= 7 and [Month] <= 9 then "Q2"
        else if [Month] >= 10 and [Month] <= 12 then "Q3"
        else "Q4",
        type text)
in
    AddFYQuarter

// --- 3. DimBranch ---
let
    Source = Csv.Document(File.Contents(DatasetFolderPath & "\DimBranch.csv"), [Delimiter=",", Columns=5, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"BranchID", type text},
        {"BranchName", type text},
        {"City", type text},
        {"Zone", type text},
        {"Region", type text}
    }),
    Cleaned = Table.TransformColumns(Typed, {
        {"BranchID", Text.Trim, type text},
        {"BranchName", Text.Trim, type text},
        {"City", Text.Trim, type text},
        {"Zone", Text.Trim, type text},
        {"Region", Text.Trim, type text}
    })
in
    Cleaned

// --- 4. DimProduct ---
let
    Source = Csv.Document(File.Contents(DatasetFolderPath & "\DimProduct.csv"), [Delimiter=",", Columns=2, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"ProductCode", type text},
        {"ProductName", type text}
    }),
    AddProductCategory = Table.AddColumn(Typed, "ProductCategory", each
        if List.Contains({"SAV001", "CUR001", "SAL001", "FD001"}, [ProductCode]) then "Deposit"
        else "Loan / Credit",
        type text)
in
    AddProductCategory

// --- 5. DimAccount ---
let
    Source = Csv.Document(File.Contents(DatasetFolderPath & "\DimAccount.csv"), [Delimiter=",", Columns=4, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"AccountID", type text},
        {"BranchID", type text},
        {"ProductCode", type text},
        {"CustomerName", type text}
    })
in
    Typed

// --- 6. BranchDepositTargets ---
let
    Source = Csv.Document(File.Contents(DatasetFolderPath & "\BranchDepositTargets.csv"), [Delimiter=",", Columns=4, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"BranchID", type text},
        {"Year", Int64.Type},
        {"Month", Int64.Type},
        {"DepositTarget", Currency.Type}
    }),
    AddDateKey = Table.AddColumn(Typed, "DateKey", each [Year] * 10000 + [Month] * 100 + 1, Int64.Type)
in
    AddDateKey

// --- 7. FactTransactions (500,000 rows) ---
let
    Source = Csv.Document(File.Contents(DatasetFolderPath & "\FactTransactions.csv"), [Delimiter=",", Columns=7, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"TransactionID", type text},
        {"DateKey", Int64.Type},
        {"AccountID", type text},
        {"BranchID", type text},
        {"ProductCode", type text},
        {"TransactionType", type text},
        {"Amount", Currency.Type}
    })
in
    Typed

// --- 8. FactLoanRepayments (150,000 rows) ---
let
    Source = Csv.Document(File.Contents(DatasetFolderPath & "\FactLoanRepayments.csv"), [Delimiter=",", Columns=7, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders, {
        {"RepaymentID", type text},
        {"DateKey", Int64.Type},
        {"AccountID", type text},
        {"BranchID", type text},
        {"ProductCode", type text},
        {"EMIAmount", Currency.Type},
        {"OutstandingBalance", Currency.Type}
    })
in
    Typed
