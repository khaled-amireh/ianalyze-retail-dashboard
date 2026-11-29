# Data Dictionary and Validation Rules

All 20 fields are required in the intended normalized dataset. Text labels use the exact spelling and capitalization below, without leading or trailing spaces. IDs are text, not numerical measures.

| Column | Intended type | Meaning and validation rule |
|---|---|---|
| Line ID | Text | Sales-line identifier; format LN- followed by six digits; must be unique. |
| Order ID | Text | Order grouping identifier; format ORD-YYYY-NNNNN; may repeat. |
| Order Date | Date | Date of order record; YYYY-MM-DD; between 2024-01-01 and 2025-12-31 inclusive. |
| Customer ID | Text | Synthetic customer identifier; CUST- followed by four digits; may repeat. |
| Customer Segment | Text | Consumer, Corporate, or Home Office. |
| Location | Text | Country - City; must agree with Country and City. |
| Country | Text | Jordan only. |
| City | Text | One of the approved cities in the region mapping below. |
| Region | Text | North, Central, or South; must agree with City. |
| Category | Text | Technology, Furniture, or Office Supplies; must agree with the product catalog. |
| Sub-Category | Text | Must agree with the product catalog below. |
| Product ID | Text | Stable catalog identifier PRD-001 through PRD-014; may repeat. |
| Product Name | Text | Must match Product ID in the catalog. |
| Quantity | Whole number | 1–10 units inclusive. |
| Unit Price | Decimal | Pre-discount price per unit in JOD; exercise screening range 7–750 inclusive. Values outside this range require investigation. |
| Discount | Decimal | Fraction between 0 and 0.40 inclusive; 0.20 means 20%. Expected levels: 0, 0.05, 0.10, 0.15, 0.20, 0.30, 0.40. |
| Sales | Decimal | Net line revenue in JOD; positive; Quantity × Unit Price × (1 − Discount), rounded to two decimals. |
| Cost | Decimal | Positive total line cost in JOD, not cost per unit. |
| Profit | Decimal | Sales − Cost, in JOD; negative, zero and positive values are allowed. |
| Ship Mode | Text | Standard or Express. |

## Approved geography

| Region | Cities |
|---|---|
| North | Ajloun, Irbid, Jerash |
| Central | Amman, Madaba, Salt, Zarqa |
| South | Aqaba, Karak, Ma'an |

## Product catalog

| Product ID | Product Name | Category | Sub-Category |
|---|---|---|---|
| PRD-001 | Wireless Mouse | Technology | Accessories |
| PRD-002 | USB-C Hub | Technology | Accessories |
| PRD-003 | Laptop | Technology | Computers |
| PRD-004 | Monitor | Technology | Computers |
| PRD-005 | Keyboard | Technology | Accessories |
| PRD-006 | Office Chair | Furniture | Chairs |
| PRD-007 | Standing Desk | Furniture | Desks |
| PRD-008 | Bookshelf | Furniture | Storage |
| PRD-009 | Study Desk | Furniture | Desks |
| PRD-010 | Notebook Pack | Office Supplies | Paper |
| PRD-011 | Pen Set | Office Supplies | Writing |
| PRD-012 | Desk Organizer | Office Supplies | Organization |
| PRD-013 | Printer Paper | Office Supplies | Paper |
| PRD-014 | Marker Set | Office Supplies | Writing |

## Cross-field checks

- Compare Sales with Quantity × Unit Price × (1 − Discount), allowing a difference of up to JOD 0.01 for rounding.
- Compare Profit with Sales − Cost using the same tolerance.
- Check Location, Country, City and Region against the geography mapping.
- Check Product ID, Product Name, Category and Sub-Category against the catalog.
- Repeated customer, product and order identifiers are not automatically duplicates. Check Line ID and full-row duplication separately.
- All lines sharing an Order ID must agree on Order Date, Customer ID, Customer Segment, Location, Country, City, Region and Ship Mode. Each Customer ID has one fixed segment in this exercise. Order ID year must match Order Date year.
- A technically valid number may still violate a business rule. An unusual value is a signal to investigate, not an instruction to delete it.

The unit-price screening range is an educational rule chosen to cover the reference catalog's observed prices, not a claim about real retail prices. These rules describe expected normalized values, not the current quality of the raw CSV.
