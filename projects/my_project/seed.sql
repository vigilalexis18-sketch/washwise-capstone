-- Adds ten fictional customers with their contact information
INSERT INTO customers
    (customer_id, first_name, last_name, email, phone)
VALUES
    (1, 'Daniel', 'Martinez', 'daniel@example.com', '209-555-0101'),
    (2, 'Sofia', 'Reyes', 'sofia@example.com', '209-555-0102'),
    (3, 'Michael', 'Chen', 'michael@example.com', '209-555-0103'),
    (4, 'Emily', 'Johnson', 'emily@example.com', '209-555-0104'),
    (5, 'David', 'Garcia', 'david@example.com', '209-555-0105'),
    (6, 'Olivia', 'Brown', 'olivia@example.com', '209-555-0106'),
    (7, 'James', 'Wilson', 'james@example.com', '209-555-0107'),
    (8, 'Isabella', 'Lopez', 'isabella@example.com', '209-555-0108'),
    (9, 'Ethan', 'Anderson', 'ethan@example.com', '209-555-0109'),
    (10, 'Mia', 'Taylor', 'mia@example.com', '209-555-0110');


-- Registers fifteen vehicles and assigns each one to a customer
INSERT INTO vehicles
    (vehicle_id, customer_id, make, model, model_year, license_plate)
VALUES
    (1, 1, 'BMW', 'M440i', 2024, 'DEMO001'),
    (2, 1, 'Toyota', 'Camry', 2021, 'DEMO002'),
    (3, 2, 'Honda', 'Civic', 2023, 'DEMO003'),
    (4, 3, 'Tesla', 'Model 3', 2024, 'DEMO004'),
    (5, 3, 'BMW', 'X5', 2022, 'DEMO005'),
    (6, 4, 'Toyota', 'RAV4', 2023, 'DEMO006'),
    (7, 5, 'Ford', 'F-150', 2022, 'DEMO007'),
    (8, 5, 'Chevrolet', 'Tahoe', 2024, 'DEMO008'),
    (9, 6, 'Honda', 'Accord', 2025, 'DEMO009'),
    (10, 7, 'Ford', 'Mustang', 2023, 'DEMO010'),
    (11, 7, 'Toyota', 'Tacoma', 2024, 'DEMO011'),
    (12, 8, 'Tesla', 'Model Y', 2025, 'DEMO012'),
    (13, 9, 'BMW', 'M340i', 2024, 'DEMO013'),
    (14, 10, 'Honda', 'CR-V', 2022, 'DEMO014'),
    (15, 10, 'Chevrolet', 'Silverado', 2023, 'DEMO015');


-- Adds wash transactions with different dates and payment amounts
INSERT INTO wash_transactions
    (transaction_id, vehicle_id, wash_date, amount_paid)
VALUES
    (1, 1, '2026-11-01', 26.00),
    (2, 2, '2026-11-01', 12.00),
    (3, 3, '2026-11-02', 18.00),
    (4, 4, '2026-11-03', 26.00),
    (5, 5, '2026-11-03', 22.00),
    (6, 6, '2026-11-04', 18.00),
    (7, 7, '2026-11-05', 22.00),
    (8, 8, '2026-11-06', 26.00),
    (9, 9, '2026-11-07', 12.00),
    (10, 10, '2026-11-08', 26.00),
    (11, 11, '2026-11-09', 18.00),
    (12, 12, '2026-11-10', 22.00),
    (13, 13, '2026-11-11', 26.00),
    (14, 14, '2026-11-12', 12.00),
    (15, 15, '2026-11-13', 18.00),
    (16, 1, '2026-11-15', 26.00),
    (17, 3, '2026-11-16', 22.00),
    (18, 4, '2026-11-17', 26.00),
    (19, 5, '2026-11-18', 26.00),
    (20, 7, '2026-11-19', 18.00),
    (21, 8, '2026-11-20', 26.00),
    (22, 10, '2026-11-21', 22.00),
    (23, 12, '2026-11-22', 26.00),
    (24, 13, '2026-11-23', 26.00),
    (25, 1, '2026-11-25', 26.00),
    (26, 4, '2026-11-26', 22.00),
    (27, 6, '2026-11-27', 18.00),
    (28, 9, '2026-11-28', 18.00),
    (29, 13, '2026-11-29', 26.00),
    (30, 15, '2026-11-30', 22.00);