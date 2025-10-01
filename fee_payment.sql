-- Table Creation
CREATE TABLE fee_payment (
    pay_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    amount DECIMAL(10, 2),
    payment_date DATE
);

-- First Transaction: Insert multiple rows
START TRANSACTION;

INSERT INTO fee_payment (pay_id, student_name, amount, payment_date)
VALUES 
    (201, 'Riya Sharma', 15000.00, '2025-10-01'),
    (202, 'Kunal Mehta', 18000.50, '2025-10-01'),
    (203, 'Sneha Kapoor', 22000.75, '2025-10-01');

COMMIT;

-- Check inserted data
SELECT * FROM fee_payment;

-- Second Transaction: Attempt duplicate insert
START TRANSACTION;

INSERT INTO fee_payment (pay_id, student_name, amount, payment_date)
VALUES 
    (201, 'Duplicate Entry', 9999.99, '2025-10-02');

-- Rollback the above insert
ROLLBACK;

-- Check final data (unchanged from first commit)
SELECT * FROM fee_payment;
