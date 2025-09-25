-- schema.sql
-- Database schema and sample data for Bank Management System

CREATE TABLE admin (
    admin_id VARCHAR(50) PRIMARY KEY,
    password VARCHAR(50) NOT NULL
);

CREATE TABLE users (
    account_no BIGINT PRIMARY KEY,
    name VARCHAR(100),
    account_type ENUM('savings','current'),
    pin INT,
    balance DECIMAL(10,2)
);

CREATE TABLE transactions (
    txn_id INT AUTO_INCREMENT PRIMARY KEY,
    account_no BIGINT,
    action ENUM('credit','debit'),

-- Sample data
INSERT INTO admin VALUES ('megha', 'megha798');

INSERT INTO users VALUES
(978654321, 'ashwini', 'savings', 3087, 801.00),
(978654322, 'sai Meghana', 'current', 7777, 500.00),
(978654323, 'Sai Sri', 'savings', 9999, 300.00),
(978654324, 'Sweety', 'savings', 9999, 0.00);
