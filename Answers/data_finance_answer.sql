-- ===========================================================
--  INDUSTRY 3: FINANCE / BANKING
--  Bank Operations Database - Sample Data
--  NOTE TO STUDENT: Write your SQL queries below each task
-- ===========================================================

-- -------------------------------------------------------
-- STEP 1: CREATE TABLES
-- -------------------------------------------------------

CREATE TABLE branches (
    branch_id   INT PRIMARY KEY,
    branch_name VARCHAR(100),
    city        VARCHAR(50),
    state       VARCHAR(50)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name   VARCHAR(100),
    email       VARCHAR(100),
    phone       VARCHAR(15),
    city        VARCHAR(50),
    dob         DATE,
    kyc_status  VARCHAR(20)
    -- kyc_status values: 'Verified', 'Pending', 'Rejected'
);

CREATE TABLE accounts (
    account_id   INT PRIMARY KEY,
    customer_id  INT,
    branch_id    INT,
    account_type VARCHAR(20),
    -- account_type values: 'Savings', 'Current', 'FD', 'RD'
    balance      DECIMAL(15,2),
    open_date    DATE,
    status       VARCHAR(20),
    -- status values: 'Active', 'Dormant', 'Closed'
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id)   REFERENCES branches(branch_id)
);

CREATE TABLE transactions (
    txn_id      INT PRIMARY KEY,
    account_id  INT,
    txn_date    DATE,
    txn_type    VARCHAR(20),
    -- txn_type values: 'Credit', 'Debit'
    amount      DECIMAL(12,2),
    channel     VARCHAR(20),
    -- channel values: 'ATM', 'NetBanking', 'UPI', 'Branch', 'Cheque'
    description VARCHAR(100),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

CREATE TABLE loans (
    loan_id       INT PRIMARY KEY,
    customer_id   INT,
    branch_id     INT,
    loan_type     VARCHAR(30),
    -- loan_type values: 'Home', 'Car', 'Personal', 'Education'
    principal     DECIMAL(12,2),
    interest_rate DECIMAL(5,2),
    tenure_months INT,
    disbursed_dt  DATE,
    status        VARCHAR(20),
    -- status values: 'Active', 'Closed', 'Defaulted'
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id)   REFERENCES branches(branch_id)
);

CREATE TABLE loan_repayments (
    repay_id    INT PRIMARY KEY,
    loan_id     INT,
    due_date    DATE,
    paid_date   DATE,
    emi_amount  DECIMAL(10,2),
    paid_status VARCHAR(20),
    -- paid_status values: 'Paid', 'Pending', 'Overdue'
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

-- -------------------------------------------------------
-- STEP 2: INSERT DATA
-- -------------------------------------------------------

INSERT INTO branches VALUES
(1, 'MG Road Branch',          'Bangalore', 'Karnataka'),
(2, 'Anna Nagar Branch',       'Chennai',   'Tamil Nadu'),
(3, 'Banjara Hills Branch',    'Hyderabad', 'Telangana'),
(4, 'Connaught Place Branch',  'Delhi',     'Delhi'),
(5, 'Marine Lines Branch',     'Mumbai',    'Maharashtra');

INSERT INTO customers VALUES
(101, 'Arjun Reddy',    'arjun@gmail.com',   '9000000001', 'Hyderabad',  '1985-03-10', 'Verified'),
(102, 'Meera Pillai',   'meera@gmail.com',   '9000000002', 'Chennai',    '1990-07-22', 'Verified'),
(103, 'Sanjay Gupta',   'sanjay@gmail.com',  '9000000003', 'Delhi',      '1978-11-05', 'Verified'),
(104, 'Deepika Nair',   'deepika@gmail.com', '9000000004', 'Kochi',      '1995-02-14', 'Pending'),
(105, 'Rahul Sharma',   'rahul@gmail.com',   '9000000005', 'Jaipur',     '1988-09-18', 'Verified'),
(106, 'Ananya Das',     'ananya@gmail.com',  '9000000006', 'Kolkata',    '1992-04-30', 'Verified'),
(107, 'Vikram Patel',   'vikram@gmail.com',  '9000000007', 'Ahmedabad',  '1982-12-01', 'Verified'),
(108, 'Priya Krishnan', 'priya@gmail.com',   '9000000008', 'Bangalore',  '1998-06-15', 'Verified'),
(109, 'Mohit Agarwal',  'mohit@gmail.com',   '9000000009', 'Lucknow',    '1975-01-25', 'Rejected'),
(110, 'Kavya Menon',    'kavya@gmail.com',   '9000000010', 'Trivandrum', '2000-08-08', 'Verified');

INSERT INTO accounts VALUES
(201, 101, 3, 'Savings',  125000.00, '2018-04-01', 'Active'),
(202, 102, 2, 'Current',  540000.00, '2016-06-15', 'Active'),
(203, 103, 4, 'Savings',   85000.00, '2020-01-10', 'Active'),
(204, 104, 1, 'Savings',   12000.00, '2023-03-05', 'Dormant'),
(205, 105, 4, 'FD',        300000.00,'2019-07-20', 'Active'),
(206, 106, 5, 'Savings',   67000.00, '2021-09-12', 'Active'),
(207, 107, 1, 'Current',  230000.00, '2017-02-28', 'Active'),
(208, 108, 1, 'Savings',   48000.00, '2022-11-01', 'Active'),
(209, 101, 3, 'RD',         25000.00,'2023-01-01', 'Active'),
(210, 103, 4, 'FD',        500000.00,'2020-03-15', 'Closed');

INSERT INTO transactions VALUES
(3001, 201, '2024-01-05', 'Credit',  50000.00, 'NetBanking', 'Salary credit'),
(3002, 201, '2024-01-08', 'Debit',   12000.00, 'UPI',        'Rent payment'),
(3003, 202, '2024-01-10', 'Credit', 200000.00, 'Branch',     'Business deposit'),
(3004, 203, '2024-01-12', 'Debit',   15000.00, 'ATM',        'Cash withdrawal'),
(3005, 206, '2024-01-15', 'Credit',  35000.00, 'NetBanking', 'Freelance payment'),
(3006, 207, '2024-01-18', 'Debit',   80000.00, 'Cheque',     'Supplier payment'),
(3007, 208, '2024-01-20', 'Credit',  45000.00, 'UPI',        'Salary credit'),
(3008, 201, '2024-02-05', 'Credit',  50000.00, 'NetBanking', 'Salary credit'),
(3009, 201, '2024-02-10', 'Debit',    5000.00, 'ATM',        'Cash withdrawal'),
(3010, 202, '2024-02-14', 'Credit', 100000.00, 'Branch',     'Business deposit'),
(3011, 203, '2024-02-18', 'Debit',   10000.00, 'UPI',        'Online purchase'),
(3012, 206, '2024-02-22', 'Debit',   20000.00, 'ATM',        'Cash withdrawal'),
(3013, 208, '2024-02-25', 'Credit',  45000.00, 'NetBanking', 'Salary credit'),
(3014, 207, '2024-03-03', 'Credit', 150000.00, 'Branch',     'Client payment'),
(3015, 201, '2024-03-05', 'Credit',  50000.00, 'NetBanking', 'Salary credit');

INSERT INTO loans VALUES
(501, 101, 3, 'Home',      3500000.00,  8.50, 240, '2020-05-01', 'Active'),
(502, 102, 2, 'Car',        650000.00,  9.00,  60, '2022-06-15', 'Active'),
(503, 103, 4, 'Personal',   200000.00, 12.00,  36, '2021-09-20', 'Closed'),
(504, 105, 4, 'Education',  800000.00,  7.50,  84, '2019-07-01', 'Active'),
(505, 106, 5, 'Car',        450000.00,  9.50,  60, '2023-01-10', 'Active'),
(506, 107, 1, 'Home',      4500000.00,  8.75, 240, '2018-03-15', 'Active'),
(507, 108, 1, 'Personal',   100000.00, 13.00,  24, '2023-06-01', 'Active'),
(508, 109, 4, 'Personal',   150000.00, 14.00,  36, '2022-02-20', 'Defaulted');

INSERT INTO loan_repayments VALUES
(9001, 501, '2024-01-01', '2024-01-02', 30500.00, 'Paid'),
(9002, 501, '2024-02-01', '2024-02-03', 30500.00, 'Paid'),
(9003, 501, '2024-03-01', '2024-03-01', 30500.00, 'Paid'),
(9004, 502, '2024-01-15', '2024-01-14', 13500.00, 'Paid'),
(9005, 502, '2024-02-15', '2024-02-16', 13500.00, 'Paid'),
(9006, 504, '2024-01-01', '2024-01-05', 11200.00, 'Paid'),
(9007, 504, '2024-02-01', NULL,         11200.00, 'Overdue'),
(9008, 505, '2024-01-10', '2024-01-10',  9400.00, 'Paid'),
(9009, 507, '2024-01-01', '2024-01-15',  4700.00, 'Paid'),
(9010, 508, '2024-01-20', NULL,          5100.00, 'Overdue');

-- -------------------------------------------------------
-- WRITE YOUR QUERIES BELOW
-- -------------------------------------------------------

-- TASK 1: [Your query here]
SELECT 
    account_id,
    account_type,
    balance
FROM accounts
WHERE status = 'Active'
ORDER BY balance DESC;
-- TASK 2: [Your query here]
SELECT 
    kyc_status,
    COUNT(*) AS total_customers
FROM customers
GROUP BY kyc_status;
-- task 3 
SELECT 
    txn_id,
    account_id,
    txn_date,
    txn_type,
    amount,
    channel
FROM transactions
WHERE amount > 50000
ORDER BY amount DESC;
-- task 4 
SELECT
    loan_id,
    loan_type,
    principal,
    interest_rate,
    tenure_months
FROM loans
WHERE status = 'Active';
-- task 5
SELECT
    account_type,
    COUNT(account_id) AS total_accounts,
    SUM(balance) AS total_balance
FROM accounts
GROUP BY account_type;
-- task 6
SELECT
    c.full_name,
    c.city,
    a.account_type,
    a.balance,
    b.branch_name
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN branches b
    ON a.branch_id = b.branch_id
WHERE a.status = 'Active';
-- task 7
SELECT
    c.full_name,
    a.account_id,
    SUM(CASE WHEN t.txn_type = 'Credit' THEN t.amount ELSE 0 END) AS total_credits,
    SUM(CASE WHEN t.txn_type = 'Debit' THEN t.amount ELSE 0 END) AS total_debits,
    SUM(CASE 
            WHEN t.txn_type = 'Credit' THEN t.amount
            WHEN t.txn_type = 'Debit' THEN -t.amount
        END) AS net_cash_flow
FROM accounts a
JOIN customers c
    ON a.customer_id = c.customer_id
LEFT JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY c.full_name, a.account_id
ORDER BY a.account_id;
-- task 8
SELECT
    b.branch_name,
    COUNT(l.loan_id) AS total_loans,
    SUM(l.principal) AS total_disbursed,
    AVG(l.interest_rate) AS avg_interest_rate
FROM loans l
JOIN branches b
    ON l.branch_id = b.branch_id
GROUP BY b.branch_name
ORDER BY total_disbursed DESC;
-- task 9
SELECT
    c.full_name,
    c.phone,
    l.loan_type,
    lr.due_date,
    lr.emi_amount,
    lr.paid_status
FROM loan_repayments lr
JOIN loans l
    ON lr.loan_id = l.loan_id
JOIN customers c
    ON l.customer_id = c.customer_id
WHERE lr.paid_status IN ('Pending', 'Overdue')
ORDER BY lr.due_date;
-- task 10
SELECT channel, COUNT(txn_id) AS total_transactions, AVG(amount) AS avg_amount
FROM transactions
GROUP BY channel;
-- task 11
SELECT b.branch_name,
SUM(l.principal) AS total_loan_disbursed,
RANK() OVER (ORDER BY SUM(l.principal) DESC) AS branch_rank
FROM loans l
JOIN branches b
ON l.branch_id = b.branch_id
GROUP BY b.branch_name;
-- task 12
WITH avg_balance AS
(
SELECT AVG(balance) AS avg_bal
FROM accounts
WHERE status = 'Active'
)

SELECT c.full_name,
a.account_id,
a.balance,
avg_bal,
(a.balance - avg_bal) AS above_average
FROM accounts a
JOIN customers c
ON a.customer_id = c.customer_id
CROSS JOIN avg_balance
WHERE a.status = 'Active'
AND a.balance > avg_bal;
-- task 13
SELECT month,
total_credit,
total_debit,
SUM(total_credit - total_debit) OVER (ORDER BY month) AS running_net_balance
FROM
(
SELECT DATE_FORMAT(txn_date,'%Y-%m') AS month,
SUM(CASE WHEN txn_type = 'Credit' THEN amount ELSE 0 END) AS total_credit,
SUM(CASE WHEN txn_type = 'Debit' THEN amount ELSE 0 END) AS total_debit
FROM transactions
GROUP BY DATE_FORMAT(txn_date,'%Y-%m')
) t
ORDER BY month;
-- task 14

-- task 15

-- (continue for all tasks given in the assignment sheet)
