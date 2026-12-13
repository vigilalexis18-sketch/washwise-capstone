-- Registers a new vehicle under an existing customer
INSERT INTO vehicles (
    customer_id,
    make,
    model,
    model_year,
    license_plate
)
VALUES (
    :customer_id,
    :make,
    :model,
    :model_year,
    :license_plate
);