# Data preparation methodology

## Input and query

The report loads the cleaned CSV through Power Query. The original messy classroom input is not packaged, so the PBIP does not claim to perform the raw-data cleaning exercise. The query definition is also provided in [`sales-query.pq`](sales-query.pq).

The `DataFilePath` model parameter is configurable. After cloning, open the PBIP in Power BI Desktop, edit the parameter in **Transform data / Manage Parameters**, and point it to the local `data/iAnalyze_Retail_Clean.csv` file before refreshing. No machine-specific absolute path is stored in the repository.

## Type and helper-column steps

- Read the UTF-8 CSV and promote the first row to headers.
- Keep identifiers and descriptive labels as text; parse `Order Date` as a date.
- Parse `Quantity` as a whole number; parse currency columns as fixed decimal using `en-US`; keep `Discount` as a decimal fraction.
- Add `Year`, `Year Month` (`yyyy-MM`), `Quarter`, and `Profit Status` (`Loss`, `Break-even`, `Profit`).

## Decisions

The cleaned CSV is the authoritative input for the report. Preserve negative-profit lines because they are meaningful for loss analysis. Keep sales net of discount; do not subtract the discount a second time. A distinct order can cover multiple sales lines, so category, product, and discount-level distinct order counts can overlap.
