## ETL Decisions
Decision 1 — Standardizing Date Formats

Problem:
The raw CSV had inconsistent date formats (for example: DD-MM-YYYY, MM/DD/YYYY, etc.). This can create issues while grouping data by month or year in reporting.

Resolution:
I converted all dates into a standard format YYYY-MM-DD before loading into the dim_date table. This ensures consistent time-based analysis like monthly sales and trends.



Decision 2 — Fixing Category Casing and Inconsistency

Problem:
Product categories in the dataset had inconsistent casing and naming (for example: electronics, ELECTRONICS, Electronics). This can lead to incorrect grouping and duplicate categories in reports.

Resolution:
I standardized all category values into Proper Case (e.g., Electronics, Clothing). This ensures accurate aggregation and avoids duplicate category entries in the dim_product table.



Decision 3 — Handling Missing and Derived Values

Problem:
Some records had missing values or did not directly contain total sales amount. Also, relying on raw fields can lead to inconsistency in reporting.

Resolution:
I calculated total_sales as units_sold × unit_price for all records to ensure consistency. For any missing values, I either removed invalid rows or used logical defaults where appropriate. This ensures the fact table contains clean and reliable numeric measures.