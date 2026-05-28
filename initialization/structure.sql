-- Create Companies table
CREATE TABLE IF NOT EXISTS companies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Employees table
CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    company_id INT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(100),
    FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE SET NULL
);

-- Create Phones table
CREATE TABLE IF NOT EXISTS phones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    number VARCHAR(20) NOT NULL,
    type VARCHAR(20) DEFAULT 'Mobile', -- Mobile, Work, Home
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE
);

-- Insert 5 example Companies
INSERT INTO companies (name, city) VALUES
('SoftTech Solutions', 'Torreon'),
('Global Mining Corp', 'Monterrey'),
('Innovatech Apps', 'Guadalajara'),
('Laguna Logistics', 'Torreon'),
('Apex Industries', 'Mexico City');

-- Insert 15 Employees distributed among companies
INSERT INTO employees (company_id, first_name, last_name, position) VALUES
(1, 'Jorge', 'Renteria', 'Full-Stack Developer'),
(1, 'Diego', 'Martinez', 'Systems Administrator'),
(1, 'Maria', 'Aguirre', 'UI/UX Designer'),
(2, 'Carlos', 'Lopez', 'Logistics Manager'),
(2, 'Ana', 'Gomez', 'Operations Supervisor'),
(2, 'Luis', 'Rodriguez', 'Support Engineer'),
(3, 'Sofia', 'Hernandez', 'Product Owner'),
(3, 'Pedro', 'Sanchez', 'Frontend Developer'),
(3, 'Laura', 'Perez', 'QA Engineer'),
(4, 'Miguel', 'Flores', 'Warehouse Coordinator'),
(4, 'Elena', 'Torres', 'Inventory Analyst'),
(4, 'David', 'Ramirez', 'Dispatcher'),
(5, 'Hector', 'Contreras', 'General Director'),
(5, 'Patricia', 'Ruiz', 'Human Resources Manager'),
(5, 'Fernando', 'Morales', 'Accountant');

-- Insert 30 test Phones associated with employees
INSERT INTO phones (employee_id, number, type) VALUES
(1, '8711002233', 'Mobile'), (1, '8717001122', 'Work'),
(2, '8712003344', 'Mobile'), (2, '8717001123', 'Work'),
(3, '8713004455', 'Mobile'),
(4, '8114005566', 'Mobile'), (4, '8118002233', 'Work'),
(5, '8115006677', 'Mobile'),
(6, '8116007788', 'Mobile'), (6, '8118002234', 'Work'),
(7, '3317008899', 'Mobile'),
(8, '3318009900', 'Mobile'), (8, '3319004455', 'Work'),
(9, '3319001122', 'Mobile'),
(10, '8715002211', 'Mobile'), (10, '8717005566', 'Work'),
(11, '8716003322', 'Mobile'), (11, '8717005567', 'Work'),
(12, '8717004433', 'Mobile'),
(13, '5511008877', 'Mobile'), (13, '5512009988', 'Work'), (13, '5513007766', 'Home'),
(14, '5514006655', 'Mobile'), (14, '5512009989', 'Work'),
(15, '5515004433', 'Mobile'),
(1, '8719998877', 'Home'),
(3, '8715554433', 'Work'),
(7, '3312223344', 'Work'),
(10, '8711112223', 'Home'),
(14, '5518887766', 'Home');