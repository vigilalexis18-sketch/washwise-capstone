-- Shows the selected vehicle, owner information, and wash totals
SELECT
    v.vehicle_id AS id,
    v.make || ' ' || v.model AS "Vehicle",
    v.model_year AS "Year",
    v.license_plate AS "License Plate",
    c.first_name || ' ' || c.last_name AS "Owner",
    c.email AS "Email",
    c.phone AS "Phone",
    (SELECT COUNT(*)
     FROM wash_transactions AS w
     WHERE w.vehicle_id = v.vehicle_id) AS "Total Washes",
    (SELECT PRINTF('$%.2f', COALESCE(SUM(w.amount_paid), 0))
     FROM wash_transactions AS w
     WHERE w.vehicle_id = v.vehicle_id) AS "Total Spent"
FROM vehicles AS v
JOIN customers AS c
    ON v.customer_id = c.customer_id
WHERE v.vehicle_id = :id;