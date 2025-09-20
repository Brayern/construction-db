-- Create the database
CREATE DATABASE Supersmart;

-- Select the database to use
USE Supersmart;

-- ==============================
-- TABLES CREATION
-- ==============================

-- Clients Table
CREATE TABLE Clients (
    client_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    contact_info VARCHAR(255),
    email VARCHAR(100) UNIQUE,
    organization VARCHAR(100)
);

-- Projects Table
CREATE TABLE Projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    client_id INT,
    name VARCHAR(150) NOT NULL,
    location VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status ENUM('planned', 'in-progress', 'completed', 'on-hold') DEFAULT 'planned',
    budget DECIMAL(15,2),
    FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);

-- Contractors Table
CREATE TABLE Contractors (
    contractor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    contact_info VARCHAR(255)
);

-- Junction table for Projects ↔ Contractors
CREATE TABLE Project_Contractors (
    project_id INT,
    contractor_id INT,
    PRIMARY KEY (project_id, contractor_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id),
    FOREIGN KEY (contractor_id) REFERENCES Contractors(contractor_id)
);

-- Employees Table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(100),
    contact_info VARCHAR(255),
    salary DECIMAL(12,2)
);

-- Junction table for Projects ↔ Employees
CREATE TABLE Project_Employees (
    project_id INT,
    employee_id INT,
    PRIMARY KEY (project_id, employee_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

-- Tasks Table
CREATE TABLE Tasks (
    task_id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT,
    description TEXT,
    start_date DATE,
    end_date DATE,
    assigned_to INT,
    status ENUM('pending', 'ongoing', 'done') DEFAULT 'pending',
    FOREIGN KEY (project_id) REFERENCES Projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES Employees(employee_id)
);

-- Suppliers Table
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    contact_info VARCHAR(255)
);

-- Materials Table
CREATE TABLE Materials (
    material_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    unit_cost DECIMAL(12,2),
    supplier_id INT,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

-- Material Usage Table (Project ↔ Materials)
CREATE TABLE Material_Usage (
    usage_id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT,
    material_id INT,
    quantity DECIMAL(12,2),
    cost DECIMAL(15,2),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id),
    FOREIGN KEY (material_id) REFERENCES Materials(material_id)
);

-- Invoices Table
CREATE TABLE Invoices (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT,
    amount DECIMAL(15,2),
    date_issued DATE,
    status ENUM('paid', 'pending', 'overdue') DEFAULT 'pending',
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);
