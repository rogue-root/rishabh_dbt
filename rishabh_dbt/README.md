# Retail analytics dbt project

This project transforms the retail source tables into Bronze, Silver, and Gold
schemas in the configured Databricks catalog.

## Model layers

- **Bronze** copies the six source tables without business transformations.
- **Silver** uses explicit column lists, trims string fields, converts blank
  strings to `NULL`, and lowercases customer email addresses. Fact grain and
  source surrogate keys are retained.
- **Gold** exposes reporting dimensions and facts, plus daily store sales,
  product sales, and returns summary marts.

## Gold model grains and measures

- `gold_fact_sales`: one row per `sales_id`; includes quantity, gross sales,
  discounts, and net sales.
- `gold_fact_returns`: one row per returned `sales_id`; adds the customer key
  from the matching sales record.
- `gold_sales_daily_store`: one row per date and store.
- `gold_sales_by_product`: one row per product across all dates.
- `gold_returns_summary`: one row per return date, store, product, and reason.

Returns are reported separately from sales; `net_sales` is the source sales
amount after discounts and does not subtract refunds.

## Build and inspect

Run these commands from this project directory with the configured dbt profile:

```text
dbt parse
dbt build --target dev
dbt docs generate --target dev
```
