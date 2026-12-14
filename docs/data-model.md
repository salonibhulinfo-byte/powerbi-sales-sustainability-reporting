# Data model — Power BI Sales & Sustainability Reporting

Star schema: fact table (grain: one row per date/location/category or delivery line) with dim_date, dim_location, dim_category/supplier.

Columns: date, location, category, units_sold, sales_gbp, gross_profit_gbp, waste_units, packaging_kg, estimated_co2e_kg

Relationships: dimensions 1-to-many fact, single direction. Mark dim_date as date table. Hide keys, format currency £ and percentages, add descriptions to measures.
