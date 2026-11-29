# Data quality assessment

## Scope

The repository includes the cleaned sales-line CSV used by the PBIP report. It does not include the original messy classroom input, so this assessment documents checks on the clean snapshot and does not claim counts of raw-data defects or cleaning changes.

## Validation areas

The source validation evidence for the 26 November 2026 snapshot reports passing checks covering:

- 20 expected source fields; 5,000 lines; 2,500 distinct orders; 843 synthetic customers.
- Required values, whitespace, unique line identifiers, and full-row duplicates.
- ID formats, valid dates, order-year agreement, and numeric ranges.
- Country/city/region agreement and product/catalog consistency.
- Consistent order-level attributes across lines and a fixed segment per customer.
- Sales = Quantity × Unit Price × (1 − Discount), and Profit = Sales − Cost, with a JOD 0.01 rounding tolerance.

These are checks on the supplied cleaned dataset. The clean CSV passed the supplied source validation and matched the Desktop model KPI snapshot documented in [data model and metrics](data-model-and-metrics.md).

## Interpretation limits

A valid range does not guarantee business plausibility. Negative profit is permitted and retained. The transaction data is synthetic, and aggregate relationships do not establish cause and effect. The private instructor reference tables and detailed validation receipts are not part of this repository.
