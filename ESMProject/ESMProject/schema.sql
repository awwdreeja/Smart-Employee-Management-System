CREATE DATABASE IF NOT EXISTS EMSDB;
USE EMSDB;

CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    role VARCHAR(20) NOT NULL DEFAULT 'employee'
);

-- Insert Sample Users (Password hashing should be used in production)
INSERT INTO employees (username, password, name, email, department, salary, role) 
VALUES ('admin', 'admin123', 'System Admin', 'admin@ems.com', 'IT', 95000.00, 'admin');

INSERT INTO employees (username, password, name, email, department, salary, role) 
VALUES ('john_doe', 'password', 'John Doe', 'john@ems.com', 'HR', 50000.00, 'employee');