# iAnalyze Retail Power BI Dashboard

An end-to-end retail data analytics and business intelligence project using Microsoft Power BI, Power Query, and synthetic Jordanian retail data.

> **Private educational project.** The clean dataset and completed dashboard can disclose answers to ongoing student activities. Keep this repository private unless the project owner separately approves broader sharing.

## Project overview

iAnalyze Retail is a fictional Jordan-based retailer selling Technology, Furniture, and Office Supplies. This project explores sales, profitability, product mix, regional performance, customer segments, and discounts using synthetic 2024–2025 sales-line data in Jordanian dinars (JOD). No real customer or business transactions are represented.

The editable **Power BI Project (PBIP/PBIR)** is the primary dashboard deliverable. The project was developed for iAnalyze Academy as an educational exercise. Read the [project overview](docs/project-overview.md) and [company background](docs/company-background.md).

## Business problem and objectives

Management wants to understand where revenue and profit come from, how results vary across products, cities, regions, customer segments, and time, and which discount patterns warrant investigation. The project prepares a typed dataset, validates business rules, models sales-line metrics, and presents evidence-backed observations with clear limits.

The company and transaction records are fictional/synthetic. Do not interpret the results as evidence about real Jordanian businesses.

## Dataset

[`data/iAnalyze_Retail_Clean.csv`](data/iAnalyze_Retail_Clean.csv) is the cleaned dataset loaded by the report: 5,000 sales lines, 2,500 distinct orders, and 843 synthetic customers. Its 20 source fields cover IDs, dates, customers, geography, products, quantity, unit price, discount, sales, cost, profit, and shipping mode.

The original messy dataset is published on [Kaggle](https://www.kaggle.com/datasets/khaledamireh/ianalyze-retail-messy-sales-dataset). This repository packages the clean version used by the report, not the raw classroom input. See [`DATA-LICENSE.md`](DATA-LICENSE.md) for attribution and the dataset's CC BY-SA 4.0 terms.

## Tools and technologies

- Microsoft Power BI Desktop and PBIP/PBIR
- Power Query (M) for source typing and helper columns
- DAX for sales, profit, order, margin, average-order-value, discount, and loss measures
- CSV data; JSON report and theme definitions

## Data quality and preparation

The supplied source validation for the clean snapshot reports checks for expected fields, blanks and whitespace, identifier uniqueness, duplicate rows, valid ranges, date/order consistency, product and geography mappings, and financial calculations within JOD 0.01 rounding tolerance. The classroom messy input is omitted, so this repository does not assert raw-input defect counts or before-and-after changes. See the [data quality assessment](docs/data-quality-assessment.md), [preparation methodology](docs/data-preparation-methodology.md), and [data dictionary](docs/data-dictionary.md).

## Data model and calculations

The model uses one imported `Sales` table at sales-line grain; no relationships are required. Power Query adds Year, Year Month, Quarter, and Profit Status. Core DAX measures include:

```dax
Total Sales = SUM(Sales[Sales])
Total Profit = SUM(Sales[Profit])
Total Orders = DISTINCTCOUNT(Sales[Order ID])
Total Quantity = SUM(Sales[Quantity])
Profit Margin = DIVIDE([Total Profit], [Total Sales])
Average Order Value = DIVIDE([Total Sales], [Total Orders])
```

Definitions and interpretation notes are in [data model and metrics](docs/data-model-and-metrics.md); the full measure list is [`docs/measures.dax`](docs/measures.dax). Sales is already net of discount. Profit margin is weighted. Distinct order counts overlap across groups, and filtered AOV is selected line sales per distinct order containing those lines.

## Dashboard pages

1. **Executive Overview** — KPI cards, monthly sales and profit, category and region comparisons, year comparison, and summary notes.
2. **Product Performance** — top and bottom products, subcategory results, profitability table, and sales-versus-profit scatter plot.
3. **Regional Performance** — region and city results, margins, and category comparisons.
4. **Customer & Discount Analysis** — customer-segment results, discount comparisons, loss-line detail, and discount-risk views.

The four existing pages use standard built-in visuals. Read the [page descriptions and view genuine screenshots](docs/dashboard-pages.md).

## Verified KPI snapshot

Unfiltered values below were checked against the refreshed Power BI Desktop model for the 26 November 2026 snapshot:

| KPI | Value |
|---|---:|
| Net sales | JOD 1,393,756.13 |
| Profit | JOD 330,313.43 |
| Distinct orders | 2,500 |
| Quantity | 13,531 |
| Weighted profit margin | 23.70% |
| Average order value | JOD 557.50 |
| Customers | 843 |
| Sales lines | 5,000 |
| Negative-profit lines | 139 (2.78%) |
| Signed loss amount | JOD -4,293.83 |

The supplied live-model evidence reports 1,169 of 1,169 comparisons passing. Manual slicer clicks and cross-filter interactions were configured in the report source but not exercised through the Desktop UI; see [runtime validation notes](docs/power-bi-desktop-validation.md).

## Business observations and recommendations

In this synthetic snapshot, Technology has the highest category sales while Office Supplies has a higher margin on lower sales. South has a lower margin and a higher average discount than North and Central, meriting a like-for-like mix review. The 30% and 40% discount groups show substantially lower margins, with the 40% group negative overall. These are descriptive patterns and do not prove discounting caused lower profit.

Suggested follow-up: review high-discount transactions by product and region, compare South within comparable product mixes, and monitor revenue alongside weighted margin. See [verified observations and recommendations](docs/insights-and-recommendations.md).

## Open and use the PBIP project

1. Install Microsoft Power BI Desktop.
2. Open `powerbi/Project/iAnalyze_Retail_Final_Dashboard.pbip`.
3. In Power Query, edit the `DataFilePath` parameter to the local full path of `data/iAnalyze_Retail_Clean.csv`.
4. Refresh the model, then use the Year, Region, Category, and Customer Segment slicers to explore the report.

The repository stores a placeholder parameter value rather than a path tied to one computer. Set it for the machine where you open the project. Power BI Service and a gateway are not required.

## Repository structure

```text
├── data/                 Clean synthetic retail CSV
├── docs/                 Business case, questions, dictionary, methods, metrics
├── powerbi/
│   ├── Project/          Complete editable PBIP/PBIR and semantic model source
│   └── iAnalyzeTheme.json
├── screenshots/          Four genuine report captures
├── .gitignore
├── DATA-LICENSE.md
└── README.md
```

Private instructor references and answer material, validation receipts, local Power BI settings and caches, authoring dependencies, and credentials are excluded.

## Author and credits

Dataset publisher: **Khaled Amireh**, as credited by the linked Kaggle dataset. Project context: iAnalyze Academy educational exercise. The business and all transaction data are fictional/synthetic.

## License information

The cleaned dataset and its adaptations retain the source dataset's **CC BY-SA 4.0** license and attribution. No blanket license is applied to the dashboard, screenshots, or unrelated project files. See [`DATA-LICENSE.md`](DATA-LICENSE.md) before reuse.
