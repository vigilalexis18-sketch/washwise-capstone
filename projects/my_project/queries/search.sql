-- Searches for vehicles using vehicle information or the owner's name
SELECT
    v.vehicle_id AS id,
    v.make || ' ' || v.model AS "Vehicle",
    v.model_year AS "Year",
    v.license_plate AS "License Plate",
    c.first_name || ' ' || c.last_name AS "Owner"
FROM vehicles AS v
JOIN customers AS c
    ON v.customer_id = c.customer_id
WHERE v.make || ' ' || v.model LIKE '%' || :term || '%'
    OR v.license_plate LIKE '%' || :term || '%'
    OR c.first_name || ' ' || c.last_name LIKE '%' || :term || '%'
ORDER BY v.make, v.model;