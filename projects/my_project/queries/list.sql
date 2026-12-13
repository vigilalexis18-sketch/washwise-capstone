-- Displays registered vehicles and their owners using the vehicle catalog view
SELECT
    vehicle_id AS id,
    make || ' ' || model AS "Vehicle",
    model_year AS "Year",
    license_plate AS "License Plate",
    owner_name AS "Owner"
FROM vehicle_catalog
ORDER BY make, model;