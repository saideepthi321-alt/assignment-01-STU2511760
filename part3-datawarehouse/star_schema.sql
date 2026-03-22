-- 1. DIMENSION TABLES
-- Date Dimension
CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE,
    day INT,
    month INT,
    year INT
);

-- Store Dimension
CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    store_city VARCHAR(100)
);

-- Product Dimension
CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

-- 2. FACT TABLE
CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY,
    date_id INT,
    store_id INT,
    product_id INT,
    units_sold INT,
    unit_price DECIMAL(10,2),
    total_sales DECIMAL(12,2),

    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- 3. INSERT INTO DIMENSIONS
-- Cleaned Dates (standardized to YYYY-MM-DD)
INSERT INTO dim_date VALUES
(1, '2023-08-29', 29, 8, 2023),
(2, '2023-12-12', 12, 12, 2023),
(3, '2023-02-05', 5, 2, 2023),
(4, '2023-02-20', 20, 2, 2023),
(5, '2023-01-15', 15, 1, 2023);

-- Stores (duplicates removed, standardized names)
INSERT INTO dim_store VALUES
(1, 'Chennai Anna', 'Chennai'),
(2, 'Delhi South', 'Delhi');

-- Products (category cleaned to Proper Case)
INSERT INTO dim_product VALUES
(1, 'Laptop', 'Electronics'),
(2, 'Phone', 'Electronics'),
(3, 'T-Shirt', 'Clothing'),
(4, 'Rice Bag', 'Groceries');

-- 4. INSERT INTO FACT TABLE

-- total_sales = units_sold * unit_price
-- NULL values handled

INSERT INTO fact_sales VALUES
(1, 1, 1, 1, 3, 49262.78, 147788.34),
(2, 2, 1, 2, 11, 23226.12, 255487.32),
(3, 3, 1, 1, 20, 48703.39, 974067.80),
(4, 4, 2, 2, 14, 23226.12, 325165.68),
(5, 5, 1, 1, 10, 58851.01, 588510.10),
(6, 3, 2, 3, 12, 52464, 629568),
(7, 2, 1, 4, 6, 58851.01, 353106.06),
(8, 1, 2, 2, 16, 2317.47, 37079.52),
(9, 4, 1, 3, 9, 27469.99, 247229.91),
(10, 5, 2, 4,3, 58851.01, 176553.03);
-- END
