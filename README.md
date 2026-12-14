# Power BI Sales & Sustainability Reporting

**By Saloni Bhul** — Profit Protection Data Specialist | MSc Data Science
LinkedIn: https://www.linkedin.com/in/saloni-bhul-b7842b187

> **Synthetic data disclaimer:** All data in this repo is generated sample data for portfolio demonstration. No employer, customer or confidential data is used. Dashboard image is a labelled mockup, not a Power BI screenshot.

## Business problem
Combine sales performance with sustainability indicators (waste, packaging, estimated CO2e) so managers see commercial and environmental impact together. CO2e is estimated with illustrative factors — awareness-level, not audited carbon accounting.

## Data model (star schema)
Fact table from `data/sample_data.csv` joined to dim_date, dim_location and dim_category/supplier. See `docs/data-model.md`.

## Report pages
Sales overview; Category performance; Waste & damages; Sustainability indicators; Targets vs actual

## Visuals
KPI cards, sales trend, category bar, waste %, CO2e estimate, target gauge-style bar, slicers

## Key DAX measures
See `dax/measures.dax`.

## Power Query steps
Import CSV, promote headers, set types, trim text, remove blanks/duplicates, split fact/dimensions, add date table. See `power-query/queries.m`.

## Insights (from synthetic data)
Sales growth can mask rising waste; high-margin categories not always lowest waste; packaging reduction opportunities in top-volume lines; targets need monthly tracking.

## How to rebuild in Power BI Desktop
1. Get Data > Text/CSV > `data/sample_data.csv`
2. Transform data using steps in `power-query/queries.m`
3. Create date table, relationships (single-direction, dimension to fact)
4. Add measures from `dax/measures.dax`
5. Build pages/visuals listed above, add slicers and drill-through
6. Format: KPI cards top, consistent colours, data labels, titles with units (£, %)

## Skills demonstrated
Power BI, DAX, Power Query, sustainability reporting awareness, sales analytics, Excel
