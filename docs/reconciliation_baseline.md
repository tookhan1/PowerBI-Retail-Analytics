# Reconciliation Baseline (`powerbi-retail-analytics`)

Generated automatically by `scripts/generate_star_schema.py` (deterministic seed `20250101`).
Use these exact post-Power-Query figures to verify `$0.00` parity in Power BI Desktop.

## 1. Raw vs. Cleaned Parity Summary

| Metric | Raw CSV (`fact_sales.csv`) | Expected Cleaned (Post-M) | Expected PBI Delta |
| --- | ---: | ---: | ---: |
| Fact Row Count | 189,997 | 189,995 | 0 |
| Total Units | 370,807 | 370,801 | 0 |
| Total GrossRevenue | $3,219,648.19 | $3,219,620.13 | $0.00 |
| Total NetRevenue | $3,021,219.24 | $3,021,191.18 | $0.00 |
| Total COGS | $1,875,694.81 | $1,875,677.27 | $0.00 |
| Total GrossProfit | $1,145,524.43 | $1,145,513.91 | $0.00 |
| Gross Margin % | — | 37.92% | 0.00% |
| Average Order Value (AOV) | — | $15.90 | $0.00 |

## 2. Exact DAX Reconciliation Constants

Copy these exact unrounded/2-decimal constants into `[Reconciliation Delta]` in `dax/measures.dax`:

- **Expected Clean NetRevenue:** `3021191.18`
- **Expected Clean GrossProfit:** `1145513.91`
- **Expected Clean Row Count:** `189995`
- **Expected Clean Total Units:** `370801`

## 3. Clean Breakdown by Year

| Year | Orders | Units | NetRevenue | GrossProfit |
| --- | ---: | ---: | ---: | ---: |
| 2025 | 91,444 | 178,482 | $1,430,102.54 | $537,571.41 |
| 2026 | 98,551 | 192,319 | $1,591,088.64 | $607,942.50 |

## 4. Clean Breakdown by Channel

| Channel | Orders | Units | NetRevenue | GrossProfit |
| --- | ---: | ---: | ---: | ---: |
| Flagship | 62,235 | 121,119 | $1,012,609.40 | $401,560.56 |
| Online | 39,237 | 76,118 | $626,437.96 | $239,744.60 |
| Outlet | 27,510 | 54,579 | $403,587.51 | $128,860.50 |
| Supermarket | 61,013 | 118,985 | $978,556.31 | $375,348.25 |

## 5. Injected Raw-Data Quirks (Cleaned by Power Query `.pq`)

- **Trailing/leading whitespace fields (`dim_store` + `dim_product`):** 11 values
- **Mixed-case / whitespace `Channel` rows (`fact_sales`):** 15 rows
- **Exact duplicate rows (`fact_sales`):** 2 rows
- **Leading-zero 12-digit `UPC_12` strings (`dim_product`):** 24 of 24 SKUs
