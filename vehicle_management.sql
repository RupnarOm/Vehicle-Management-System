-- Vehicle Management System | MySQL
CREATE DATABASE IF NOT EXISTS vehicle_management_db;
USE vehicle_management_db;

CREATE TABLE IF NOT EXISTS vehicles (
    vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    brand VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    vehicle_type VARCHAR(50),
    fuel_type VARCHAR(50),
    manufacturing_year INT,
    price DECIMAL(12,2),
    registration_number VARCHAR(20) UNIQUE
);

-- Seed only an empty table. Keep any existing inventory intact.
SET @inventory_empty = (SELECT COUNT(*) = 0 FROM vehicles);
INSERT INTO vehicles
    (brand, model, vehicle_type, fuel_type, manufacturing_year, price, registration_number)
SELECT seed_rows.*
FROM (
    SELECT 'Hyundai' AS brand, 'Creta' AS model, 'SUV' AS vehicle_type,
           'Petrol' AS fuel_type, 2025 AS manufacturing_year,
           1500000.00 AS price, 'MH01AB1234' AS registration_number
    UNION ALL SELECT 'Tata', 'Nexon', 'SUV', 'Diesel', 2024, 1200000.00, 'MH02CD5678'
    UNION ALL SELECT 'Maruti', 'Swift', 'Hatchback', 'Petrol', 2023, 800000.00, 'MH03EF9012'
    UNION ALL SELECT 'Honda', 'City', 'Sedan', 'Petrol', 2025, 1400000.00, 'MH04GH3456'
    UNION ALL SELECT 'Mahindra', 'Thar', 'SUV', 'Diesel', 2024, 1800000.00, 'MH05IJ7890'
) AS seed_rows
WHERE @inventory_empty = 1;

SELECT * FROM vehicles ORDER BY vehicle_id;
