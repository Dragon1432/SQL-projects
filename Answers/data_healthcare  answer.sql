-- ===========================================================
--  INDUSTRY 1: HEALTHCARE
--  Hospital Management System - Sample Data
--  NOTE TO STUDENT: Write your SQL queries below each task
-- ===========================================================

-- -------------------------------------------------------
-- STEP 1: CREATE TABLES
-- -------------------------------------------------------

CREATE TABLE departments (
    dept_id     INT PRIMARY KEY,
    dept_name   VARCHAR(50),
    location    VARCHAR(50)
);

CREATE TABLE doctors (
    doctor_id       INT PRIMARY KEY,
    full_name       VARCHAR(100),
    specialization  VARCHAR(50),
    dept_id         INT,
    experience_yrs  INT,
    fee             DECIMAL(8,2),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE patients (
    patient_id   INT PRIMARY KEY,
    full_name    VARCHAR(100),
    dob          DATE,
    gender       VARCHAR(10),
    city         VARCHAR(50),
    blood_group  VARCHAR(5),
    phone        VARCHAR(15)
);

CREATE TABLE appointments (
    appt_id     INT PRIMARY KEY,
    patient_id  INT,
    doctor_id   INT,
    appt_date   DATE,
    status      VARCHAR(20),
    -- status values: 'Completed', 'Cancelled', 'Pending'
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES doctors(doctor_id)
);

CREATE TABLE diagnoses (
    diag_id      INT PRIMARY KEY,
    appt_id      INT,
    disease      VARCHAR(100),
    severity     VARCHAR(20),
    -- severity values: 'Mild', 'Moderate', 'Severe'
    diagnosis_dt DATE,
    FOREIGN KEY (appt_id) REFERENCES appointments(appt_id)
);

CREATE TABLE billing (
    bill_id     INT PRIMARY KEY,
    patient_id  INT,
    appt_id     INT,
    amount      DECIMAL(10,2),
    paid        VARCHAR(10),
    -- paid values: 'Yes', 'No'
    bill_date   DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (appt_id)    REFERENCES appointments(appt_id)
);

-- -------------------------------------------------------
-- STEP 2: INSERT DATA
-- -------------------------------------------------------

INSERT INTO departments VALUES
(1, 'Cardiology',       'Block A'),
(2, 'Neurology',        'Block B'),
(3, 'Orthopedics',      'Block C'),
(4, 'Pediatrics',       'Block D'),
(5, 'General Medicine', 'Block E');

INSERT INTO doctors VALUES
(101, 'Dr. Ravi Kumar',   'Cardiologist', 1, 15, 1500.00),
(102, 'Dr. Priya Sharma', 'Neurologist',  2, 10, 1200.00),
(103, 'Dr. Anil Reddy',   'Orthopedic',   3,  8,  900.00),
(104, 'Dr. Sunita Nair',  'Pediatrician', 4, 12,  800.00),
(105, 'Dr. Kiran Das',    'General',      5,  5,  600.00),
(106, 'Dr. Meena Iyer',   'Cardiologist', 1, 20, 1800.00),
(107, 'Dr. Suresh Rao',   'Neurologist',  2, 14, 1400.00);

INSERT INTO patients VALUES
(1001, 'Ramesh Babu',  '1978-05-14', 'Male',   'Hyderabad', 'O+',  '9876543210'),
(1002, 'Lakshmi Devi', '1992-11-22', 'Female', 'Chennai',   'A+',  '9876543211'),
(1003, 'Suresh Kumar', '1965-03-08', 'Male',   'Bangalore', 'B+',  '9876543212'),
(1004, 'Anitha Rani',  '2000-07-30', 'Female', 'Mumbai',    'AB+', '9876543213'),
(1005, 'Vijay Mohan',  '1985-01-19', 'Male',   'Delhi',     'O-',  '9876543214'),
(1006, 'Kavitha Singh','1990-09-05', 'Female', 'Pune',      'A-',  '9876543215'),
(1007, 'Mahesh Patel', '1975-12-12', 'Male',   'Ahmedabad', 'B-',  '9876543216'),
(1008, 'Deepa Menon',  '1998-04-25', 'Female', 'Kochi',     'O+',  '9876543217'),
(1009, 'Rajan Pillai', '1955-08-16', 'Male',   'Jaipur',    'A+',  '9876543218'),
(1010, 'Shalini Verma','2005-02-28', 'Female', 'Lucknow',   'AB-', '9876543219');

INSERT INTO appointments VALUES
(5001, 1001, 101, '2024-01-10', 'Completed'),
(5002, 1002, 102, '2024-01-12', 'Completed'),
(5003, 1003, 103, '2024-01-15', 'Cancelled'),
(5004, 1004, 104, '2024-01-18', 'Completed'),
(5005, 1005, 101, '2024-02-01', 'Completed'),
(5006, 1006, 105, '2024-02-05', 'Pending'),
(5007, 1007, 106, '2024-02-10', 'Completed'),
(5008, 1008, 102, '2024-02-14', 'Completed'),
(5009, 1009, 101, '2024-03-01', 'Completed'),
(5010, 1010, 104, '2024-03-05', 'Completed'),
(5011, 1001, 106, '2024-03-10', 'Completed'),
(5012, 1002, 107, '2024-03-15', 'Cancelled'),
(5013, 1003, 105, '2024-03-20', 'Completed');

INSERT INTO diagnoses VALUES
(9001, 5001, 'Hypertension',          'Moderate', '2024-01-10'),
(9002, 5002, 'Migraine',              'Mild',     '2024-01-12'),
(9003, 5004, 'Fever',                 'Mild',     '2024-01-18'),
(9004, 5005, 'Heart Arrhythmia',      'Severe',   '2024-02-01'),
(9005, 5007, 'Coronary Artery Disease','Severe',  '2024-02-10'),
(9006, 5008, 'Epilepsy',              'Moderate', '2024-02-14'),
(9007, 5009, 'Angina',                'Moderate', '2024-03-01'),
(9008, 5010, 'Chickenpox',            'Mild',     '2024-03-05'),
(9009, 5011, 'Heart Failure',         'Severe',   '2024-03-10'),
(9010, 5013, 'Diabetes',              'Moderate', '2024-03-20');

INSERT INTO billing VALUES
(8001, 1001, 5001, 1500.00, 'Yes', '2024-01-10'),
(8002, 1002, 5002, 1200.00, 'Yes', '2024-01-12'),
(8003, 1004, 5004,  800.00, 'Yes', '2024-01-18'),
(8004, 1005, 5005, 1500.00, 'No',  '2024-02-01'),
(8005, 1007, 5007, 1800.00, 'Yes', '2024-02-10'),
(8006, 1008, 5008, 1200.00, 'Yes', '2024-02-14'),
(8007, 1009, 5009, 1500.00, 'Yes', '2024-03-01'),
(8008, 1010, 5010,  800.00, 'No',  '2024-03-05'),
(8009, 1001, 5011, 1800.00, 'Yes', '2024-03-10'),
(8010, 1003, 5013,  600.00, 'Yes', '2024-03-20');

-- -------------------------------------------------------
-- WRITE YOUR QUERIES BELOW
-- -------------------------------------------------------

-- TASK 1: [Your query here]
select full_name,city,blood_group
from patients 
order by full_name;


-- TASK 2: [Your query here]
select appt_id,patient_id,doctor_id,appt_date,status
from appointments where status = 'completed';
-- TASK 3 :
select full_name,experience_yrs
from doctors where experience_yrs > 10
order by full_name desc;
-- TASK4 :
SELECT gender , count(*) as total_patients
from patients
group by gender ;

-- task 5:
SELECT bill_id,patient_id,amount,bill_date,paid
from billing where paid = 'No';

-- task 6 
select p.full_name ,d.full_name ,a.appt_date,a.status 
From patients p
join appointments a on p.patient_id = a.patient_id
join doctors d on d.doctor_id = a.doctor_id;

-- task 7
SELECT 
    d.dept_name,
    SUM(b.amount) AS total_revenue
FROM billing b
JOIN appointments a 
    ON b.appt_id = a.appt_id
JOIN doctors doc 
    ON a.doctor_id = doc.doctor_id
JOIN departments d 
    ON doc.dept_id = d.dept_id
WHERE b.paid = 'Yes'
GROUP BY d.dept_name
ORDER BY total_revenue DESC;

-- task 8
select p.full_name,di.disease, di.severity, di.diagnosis_dt
from diagnoses di 
join appointments a on a.appt_id = di.appt_id
join patients p on p.patient_id = a.patient_id
where severity = 'severe';

-- task9
 SELECT 
    d.doctor_id,
    d.full_name,
    COUNT(a.appt_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a
    ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.full_name
ORDER BY total_appointments DESC; 


-- task 10 
SELECT 
    DATE_FORMAT(bill_date, '%Y-%m') AS month,
    SUM(amount) AS total_billed,
    SUM(CASE WHEN paid = 'Yes' THEN amount ELSE 0 END) AS total_collected,
    SUM(CASE WHEN paid = 'No' THEN amount ELSE 0 END) AS total_pending
FROM billing
WHERE YEAR(bill_date) = 2024
GROUP BY DATE_FORMAT(bill_date, '%Y-%m')
ORDER BY month;
-- task 11
SELECT 
    doc.doctor_id,
    doc.full_name,
    SUM(b.amount) AS total_revenue,
    RANK() OVER (ORDER BY SUM(b.amount) DESC) AS doctor_rank
FROM doctors doc
JOIN appointments a
    ON doc.doctor_id = a.doctor_id
JOIN billing b
    ON a.appt_id = b.appt_id
WHERE b.paid = 'Yes'
GROUP BY doc.doctor_id, doc.full_name
ORDER BY doctor_rank;
-- task 12
WITH severe_cases AS (
    SELECT 
        a.patient_id,
        d.diag_id
    FROM diagnoses d
    JOIN appointments a 
        ON d.appt_id = a.appt_id
    WHERE d.severity = 'Severe'
)
SELECT 
    p.full_name,
    p.city,
    p.blood_group,
    COUNT(sc.diag_id) AS severe_diagnosis_count
FROM severe_cases sc
JOIN patients p
    ON sc.patient_id = p.patient_id
GROUP BY p.full_name, p.city, p.blood_group
ORDER BY severe_diagnosis_count DESC;
-- task 13
SELECT 
    bill_date,
    amount,
    SUM(amount) OVER (
        ORDER BY bill_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM billing
WHERE paid = 'Yes'
ORDER BY bill_date;

-- task 14 
WITH avg_fee AS (
    SELECT AVG(fee) AS average_fee
    FROM doctors
)

SELECT 
    d.full_name,
    d.specialization,
    d.fee,
    dep.dept_name
FROM doctors d
CROSS JOIN avg_fee af
JOIN departments dep
    ON d.dept_id = dep.dept_id
WHERE d.fee > af.average_fee
ORDER BY d.fee DESC;
-- task 15
SELECT 
    p.full_name,
    COUNT(a.appt_id) AS total_visits,
    DENSE_RANK() OVER (ORDER BY COUNT(a.appt_id) DESC) AS visit_rank
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY p.full_name
ORDER BY visit_rank;

-- (continue for all tasks given in the assignment sheet)
