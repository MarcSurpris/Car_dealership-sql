DROP DATABASE IF EXISTS Car_dealership;

CREATE DATABASE IF NOT EXISTS Car_dealership;
USE Car_dealership;

DROP TABLE IF EXISTS Dealerships;
DROP TABLE IF EXISTS Vehicles;
DROP TABLE IF EXISTS Inventory;
DROP TABLE IF EXISTS Sales_contracts;
DROP TABLE IF EXISTS Lease_contracts;


CREATE TABLE Dealerships (
	name VARCHAR(50) NOT NULL,
    address VARCHAR(50),
    phone VARCHAR(12)
);

CREATE TABLE Vehicles (
	VIN VARCHAR(17) PRIMARY KEY,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    year INT NOT NULL,
    SOLD boolean DEFAULT FALSE,
    color VARCHAR(50),
    vehicleType VARCHAR(50),
    odometer INT DEFAULT 0,
    price DOUBLE NOT NULL
);

CREATE TABLE Inventory (
	inventory_id INT AUTO_INCREMENT PRIMARY KEY,
	dealership_id INT NOT NULL,
    VIN VARCHAR(17) NOT NULL
);

CREATE TABLE Sales_contracts (
	contract_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) NOT NULL,
    sale_date DATE NOT NULL,
    price decimal(10, 2) NOT NULL
);

CREATE TABLE Lease_contracts (
	contract_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) NOT NULL,
    lease_start DATE NOT NULL,
    lease_end DATE NOT NULL,
    monthly_payment decimal(10, 2) NOT NULL
);

INSERT INTO dealerships (name, address, phone) VALUES
('Downtown Auto Mall',    '123 Main St, Chicago, IL',    '312-555-0100'),
('Northside Motors',      '456 Oak Ave, Evanston, IL',   '847-555-0123');


INSERT INTO vehicles (VIN, make, model, year, color, vehicleType, odometer, price, SOLD) 
VALUES
('1HGCM82633A004352', 'Honda',   'Accord',    2023, 'Silver',  'Sedan',    8500,  28999.99, FALSE),
('5FNRL6H79JB052731', 'Honda',   'Odyssey',   2023, 'Blue',    'Minivan', 12000,  41999.00, TRUE);

INSERT INTO inventory (dealership_id, VIN) 
VALUES
(1, '1HGCM82633A004352'),  
(1, '5inotRL6H79JB052731');



INSERT INTO sales_contracts (contract_id, VIN, sale_date, price) 
VALUES
('389324902849020','5FNRL6H79JB052731', '2024-03-15', 40999.00, 'Maria Garcia',    'maria.g@example.com'),
('3939393393','WMWXP7C55H2A48392', '2024-06-22', 31999.00, 'James Wilson',    'jw@example.com');


INSERT INTO lease_contracts (contract_id, VIN, lease_start, lease_end, monthly_payment) 
VALUES
('329492949292','1HGCM82633A004352', '2025-01-01', '2028-12-31', 489.99),
('8902849820840','4T1BF1FK0HU701234', '2025-03-15', '2028-03-14', 419.00);