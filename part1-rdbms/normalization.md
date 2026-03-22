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


## Normalization Justification
At first, keeping all data in one table may look simple and easy to manage. But in the given orders_flat.csv, this approach creates many problems in real usage. The table contains customer, product, sales representative, and order details all together, which causes a lot of repeated data.

For example, the office_address of a sales representative is repeated in many rows. If the address changes, we have to update it in every row. If we miss even one row, the data becomes inconsistent.

Similarly, product details like product_name and unit_price are repeated for every order. This increases unnecessary data storage and can lead to mistakes if values are not updated properly everywhere.

There are also other issues. We cannot add a new product unless there is an order. Also, if we delete an order, we may lose important product or customer information if that was the only record.

Normalization solves these problems by separating the data into different tables like customers, products, orders, and sales representatives. This reduces repetition, keeps data clean, and makes updates easier.

So, normalization is not over-engineering. It is a good practice that helps in maintaining accurate and reliable data, especially when the system grows bigger.