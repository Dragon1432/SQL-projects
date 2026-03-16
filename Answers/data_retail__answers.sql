-- ===========================================================
--  INDUSTRY 2: RETAIL / E-COMMERCE
--  Online Store Database - Sample Data
--  NOTE TO STUDENT: Write your SQL queries below each task
-- ===========================================================

-- -------------------------------------------------------
-- STEP 1: CREATE TABLES
-- -------------------------------------------------------

CREATE TABLE categories (
    category_id   INT PRIMARY KEY,
    category_name VARCHAR(50),
    description   VARCHAR(100)
);

CREATE TABLE products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(100),
    category_id   INT,
    price         DECIMAL(10,2),
    stock_qty     INT,
    brand         VARCHAR(50),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE customers (
    customer_id  INT PRIMARY KEY,
    full_name    VARCHAR(100),
    email        VARCHAR(100),
    city         VARCHAR(50),
    state        VARCHAR(50),
    join_date    DATE,
    tier         VARCHAR(20)
    -- tier values: 'Bronze', 'Silver', 'Gold', 'Platinum'
);

CREATE TABLE orders (
    order_id      INT PRIMARY KEY,
    customer_id   INT,
    order_date    DATE,
    status        VARCHAR(20),
    -- status values: 'Delivered', 'Cancelled', 'Returned', 'Pending'
    payment_mode  VARCHAR(20),
    -- payment_mode values: 'COD', 'Card', 'UPI', 'Wallet'
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id      INT PRIMARY KEY,
    order_id     INT,
    product_id   INT,
    quantity     INT,
    unit_price   DECIMAL(10,2),
    discount_pct DECIMAL(5,2),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE returns (
    return_id   INT PRIMARY KEY,
    order_id    INT,
    product_id  INT,
    return_date DATE,
    reason      VARCHAR(100),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- -------------------------------------------------------
-- STEP 2: INSERT DATA
-- -------------------------------------------------------

INSERT INTO categories VALUES
(1, 'Electronics',    'Gadgets and devices'),
(2, 'Fashion',        'Clothing and accessories'),
(3, 'Groceries',      'Daily essentials'),
(4, 'Home & Kitchen', 'Furniture and appliances'),
(5, 'Sports',         'Fitness and outdoor gear');

INSERT INTO products VALUES
(201, 'Samsung Galaxy S23',  1, 75000.00,  50, 'Samsung'),
(202, 'iPhone 14',           1,110000.00,  30, 'Apple'),
(203, 'Sony WH-1000XM5',     1, 28000.00,  80, 'Sony'),
(204, 'Levis 511 Jeans',     2,  3500.00, 200, 'Levis'),
(205, 'Nike Air Max',        2,  8999.00, 120, 'Nike'),
(206, 'Basmati Rice 5kg',    3,   450.00, 500, 'India Gate'),
(207, 'Olive Oil 1L',        3,   799.00, 300, 'Borges'),
(208, 'Mixer Grinder',       4,  3200.00, 100, 'Bajaj'),
(209, 'Yoga Mat',            5,   999.00, 150, 'Decathlon'),
(210, 'Protein Powder 1kg',  5,  2500.00,  90, 'MuscleBlaze');

INSERT INTO customers VALUES
(3001, 'Aarav Mehta',   'aarav@gmail.com',   'Mumbai',    'Maharashtra', '2022-06-01', 'Gold'),
(3002, 'Neha Kapoor',   'neha@gmail.com',    'Delhi',     'Delhi',       '2021-03-15', 'Platinum'),
(3003, 'Rohit Singh',   'rohit@gmail.com',   'Jaipur',    'Rajasthan',   '2023-01-20', 'Bronze'),
(3004, 'Pooja Iyer',    'pooja@gmail.com',   'Chennai',   'Tamil Nadu',  '2020-11-10', 'Silver'),
(3005, 'Karthik Nair',  'karthik@gmail.com', 'Bangalore', 'Karnataka',   '2022-08-25', 'Gold'),
(3006, 'Divya Rao',     'divya@gmail.com',   'Hyderabad', 'Telangana',   '2023-05-05', 'Bronze'),
(3007, 'Amit Sharma',   'amit@gmail.com',    'Pune',      'Maharashtra', '2021-12-30', 'Silver'),
(3008, 'Shweta Gupta',  'shweta@gmail.com',  'Lucknow',   'UP',          '2022-04-18', 'Gold'),
(3009, 'Vijay Kumar',   'vijay@gmail.com',   'Ahmedabad', 'Gujarat',     '2020-07-07', 'Platinum'),
(3010, 'Sneha Pillai',  'sneha@gmail.com',   'Kochi',     'Kerala',      '2023-09-11', 'Bronze');

INSERT INTO orders VALUES
(4001, 3001, '2024-01-05', 'Delivered', 'Card'),
(4002, 3002, '2024-01-08', 'Delivered', 'UPI'),
(4003, 3003, '2024-01-10', 'Cancelled', 'COD'),
(4004, 3004, '2024-01-15', 'Delivered', 'Wallet'),
(4005, 3005, '2024-02-01', 'Delivered', 'Card'),
(4006, 3001, '2024-02-10', 'Delivered', 'UPI'),
(4007, 3006, '2024-02-14', 'Returned',  'COD'),
(4008, 3002, '2024-02-20', 'Delivered', 'Card'),
(4009, 3007, '2024-03-01', 'Delivered', 'UPI'),
(4010, 3008, '2024-03-05', 'Delivered', 'Card'),
(4011, 3009, '2024-03-10', 'Delivered', 'UPI'),
(4012, 3010, '2024-03-15', 'Pending',   'COD'),
(4013, 3004, '2024-03-20', 'Delivered', 'Wallet'),
(4014, 3005, '2024-03-25', 'Delivered', 'Card');

INSERT INTO order_items VALUES
(7001, 4001, 201, 1,  75000.00,  5.00),
(7002, 4001, 209, 2,    999.00,  0.00),
(7003, 4002, 202, 1, 110000.00, 10.00),
(7004, 4003, 204, 2,   3500.00,  0.00),
(7005, 4004, 206, 3,    450.00,  5.00),
(7006, 4005, 203, 1,  28000.00,  8.00),
(7007, 4006, 205, 1,   8999.00,  0.00),
(7008, 4007, 208, 1,   3200.00, 15.00),
(7009, 4008, 210, 2,   2500.00,  5.00),
(7010, 4009, 207, 2,    799.00,  0.00),
(7011, 4010, 201, 1,  75000.00, 10.00),
(7012, 4011, 202, 1, 110000.00,  5.00),
(7013, 4013, 205, 2,   8999.00, 10.00),
(7014, 4014, 203, 1,  28000.00,  0.00);

INSERT INTO returns VALUES
(6001, 4007, 208, '2024-02-20', 'Defective product'),
(6002, 4003, 204, '2024-01-12', 'Size mismatch');

-- -------------------------------------------------------
-- WRITE YOUR QUERIES BELOW
-- -------------------------------------------------------

-- TASK 1: [Your query here]
select product_name , price, brand 
from products 
where price > 5000
order by price desc;

-- TASK 2: [Your query here]
select tier, count(customer_id) from customers
group by tier ;
-- task 3
SELECT order_id, customer_id, order_date, status, payment_mode
FROM orders
WHERE status = 'Delivered';
-- task4 
select product_name,  stock_qty
from products where stock_qty < 100 ;
-- task 5
select  payment_mode ,count(order_id)
from orders 
group by payment_mode;
-- task 6 

-- task 7

-- task8 

-- task 9
 
 -- task 10
 
-- tsk 11
SELECT 
    c.customer_id,
    c.full_name,
    order_count,
    CASE
        WHEN order_count >= 3 THEN 'Loyal Customer'
        WHEN order_count = 2 THEN 'Returning Customer'
        WHEN order_count = 1 THEN 'One-Time Buyer'
    END AS customer_type
FROM (
    SELECT 
        customer_id,
        COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
) oc
JOIN customers c
    ON oc.customer_id = c.customer_id
ORDER BY order_count DESC;
-- task 12

-- task 13
SELECT 
    c.category_name,
    p.product_name,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)) AS revenue,
    RANK() OVER (
        PARTITION BY c.category_name
        ORDER BY SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)) DESC
    ) AS product_rank
FROM order_items oi
JOIN products p 
    ON oi.product_id = p.product_id
JOIN categories c 
    ON p.category_id = c.category_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY c.category_name, p.product_name
ORDER BY c.category_name, product_rank;

-- task 14 
WITH last_orders AS (
    SELECT 
        c.customer_id,
        c.full_name,
        c.email,
        c.tier,
        MAX(o.order_date) AS last_order_date
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
        AND o.status = 'Delivered'
    GROUP BY c.customer_id, c.full_name, c.email, c.tier
)

SELECT 
    full_name,
    email,
    tier,
    last_order_date,
    DATEDIFF(CURRENT_DATE, last_order_date) AS days_since_last_order
FROM last_orders
WHERE DATEDIFF(CURRENT_DATE, last_order_date) > 30
   OR last_order_date IS NULL
ORDER BY days_since_last_order DESC;
-- task 15
SELECT 
    c.full_name,
    o.order_date,
    SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100)) AS order_value,
    SUM(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct/100))) 
        OVER (
            PARTITION BY c.customer_id
            ORDER BY o.order_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_spend
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.full_name, o.order_date
ORDER BY c.full_name, o.order_date;
-- (continue for all tasks given in the assignment sheet)
