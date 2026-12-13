-- Creates a table for customer information
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL,
    phone TEXT NOT NULL
);

-- Stores vehicle information and connects each vehicle to its owner
CREATE TABLE vehicles (
    vehicle_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    make TEXT NOT NULL,
    model TEXT NOT NULL,
    model_year INTEGER NOT NULL,
    license_plate TEXT NOT NULL UNIQUE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Keeps track of each vehicle's wash history and payment amount
CREATE TABLE wash_transactions (
    transaction_id INTEGER PRIMARY KEY,
    vehicle_id INTEGER NOT NULL,
    wash_date TEXT NOT NULL,
    amount_paid REAL NOT NULL CHECK (amount_paid >= 0),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);
-- Creates a view that combines vehicle information with customer names
CREATE VIEW vehicle_catalog AS
SELECT
    v.vehicle_id,
    v.make,
    v.model,
    v.model_year,
    v.license_plate,
    c.first_name || ' ' || c.last_name AS owner_name
FROM vehicles AS v
JOIN customers AS c
    ON v.customer_id = c.customer_id;

-- Prevents a vehicle from being registered with an existing license plate
CREATE TRIGGER check_duplicate_plate
BEFORE INSERT ON vehicles
FOR EACH ROW
WHEN EXISTS (
    SELECT 1
    FROM vehicles
    WHERE UPPER(TRIM(license_plate)) =
          UPPER(TRIM(NEW.license_plate))
)
BEGIN
    SELECT RAISE(ABORT, 'This license plate is already registered.');
END;