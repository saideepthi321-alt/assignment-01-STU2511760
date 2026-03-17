## Anomaly Analysis
Insert Anomaly

Problem: You cannot insert data about a new entity unless another related entity exists.

Example from dataset:

Suppose you want to add a new product (e.g., product_id = P999, product_name = "Wireless Mouse").

In this table, a product can only be added if there is an order_id.

Why this is an anomaly:

Product information is tightly coupled with order data.

You cannot store product details independently.

Reference columns:

product_id, product_name, category, unit_price

Requires order_id to exist which is a violation




Update Anomaly

Problem: Same data is repeated in multiple rows, leading to inconsistency when updating.

Example from dataset:

Rows 1, 2, 8, 9 (based on your preview) all have:

office_address = "Mumbai HQ, Nariman Point, Mumbai - 400021"

If the office address changes:

You must update all rows manually

If one row is missed → inconsistent data

Why this is an anomaly:

Redundant storage of office_address

High risk of partial updates

Reference columns:

sales_rep_id, office_address