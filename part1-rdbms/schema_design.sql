CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE sales_reps (
    sales_rep_id INT PRIMARY KEY,
    sales_rep_name VARCHAR(100) NOT NULL,
    sales_rep_email VARCHAR(100),
    office_address VARCHAR(255)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    sales_rep_id INT NOT NULL,
    order_date DATE NOT NULL,

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES sales_reps(sales_rep_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Rohan Mehta', 'rohan@gmail.com', 'Mumbai'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Delhi'),
(3, 'Amit Verma', 'amit@gmail.com', 'Bangalore'),
(4, 'Sneha Iyer', 'sneha@gmail.com', 'Chennai'),
(5, 'Vikram Singh', 'vikram@gmail.com', 'Mumbai');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Mouse', 'Accessories', 800.00),
(103, 'Desk Chair', 'Furniture', 8500.00),
(104, 'Notebook', 'Stationery', 120.00),
(105, 'Headphones', 'Electronics', 3200.00);

INSERT INTO sales_reps VALUES
(201, 'Deepak Joshi', 'deepak@corp.com', 'Mumbai HQ, Nariman Point, Mumbai - 400021'),
(202, 'Anita Desai', 'anita@corp.com', 'Delhi Office, Connaught Place, New Delhi - 110001'),
(203, 'Ravi Kumar', 'ravi@corp.com', 'South Zone, MG Road, Bangalore - 560001'),
(204, 'Rajesh', 'Rajesh@corp.com', 'Mumbai HQ, Nariman Point, Mumbai - 400021'),
(205, 'Naresh', 'Naresh@corp.com', 'South Zone, MG Road, Bangalore - 560001');


INSERT INTO orders VALUES
(301, 1, 201, '2024-01-10'),
(302, 2, 202, '2024-01-11'),
(303, 3, 203, '2024-01-12'),
(304, 4, 204, '2024-01-13'),
(305, 5, 205, '2024-01-14');

INSERT INTO order_items VALUES
(1, 301, 101, 1, 75000.00),
(2, 301, 103, 2, 4000.00),
(3, 302, 102, 1, 30000.00),
(4, 303, 104, 1, 1500.00),
(5, 304, 105, 3, 2400.00);