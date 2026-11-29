# Data model and business metrics

## Model

The report uses one imported `Sales` table at sales-line grain. Each row represents one line item; an order can contain multiple lines. No relationships are required for this flat model. The 20 source fields are supplemented in Power Query with Year, Year Month, Quarter, and Profit Status.

The model uses fixed-decimal currency for Sales, Cost, Profit, and Unit Price, plus a decimal fraction for Discount. IDs remain text. The report is built from standard Power BI visuals and uses slicers for year, region, category, and customer segment.

## Core DAX measures

```dax
Total Sales = SUM(Sales[Sales])
Total Profit = SUM(Sales[Profit])
Total Orders = DISTINCTCOUNT(Sales[Order ID])
Total Quantity = SUM(Sales[Quantity])
Profit Margin = DIVIDE([Total Profit], [Total Sales])
Average Order Value = DIVIDE([Total Sales], [Total Orders])
```

Additional measures cover customers, lines, line averages, discounts, and negative-profit lines. The full measure list is in [`measures.dax`](measures.dax).

## Interpretation

- Sales is net of discount. Do not subtract discounts from Sales a second time.
- Profit is Sales minus Cost; negative-profit lines are retained.
- Profit Margin is weighted as total profit divided by total sales, not an average of line margins.
- Distinct order counts can overlap across categories, products, and discount groups, so grouped counts are not additive.
- AOV under product/category/discount filters is selected line sales divided by distinct orders with those lines; it is not the full basket value.
- Average Discount and Average Unit Price are unweighted line averages.
- Loss Amount is signed and therefore negative.

## KPI snapshot

The following unfiltered values were checked against the refreshed Power BI Desktop model for the 26 November 2026 snapshot:

| KPI | Verified value |
|---|---:|
| Net sales | JOD 1,393,756.13 |
| Profit | JOD 330,313.43 |
| Distinct orders | 2,500 |
| Quantity | 13,531 |
| Profit margin | 23.70% |
| Average order value | JOD 557.50 |
| Customers | 843 |
| Sales lines | 5,000 |
| Negative-profit lines | 139 (2.78%) |
| Signed loss amount | JOD -4,293.83 |

The evidence reports 1,169 of 1,169 live model comparisons passing. UI slicer clicks and cross-filter interactions were configured but not manually exercised through Desktop UI.
