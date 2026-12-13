-- Compares the number of vehicles, total washes, and revenue by vehicle make
SELECT
    v.make AS "Vehicle Make",
    COUNT(DISTINCT v.vehicle_id) AS "Registered Vehicles",
    COUNT(w.transaction_id) AS "Total Washes",
    ROUND(COALESCE(SUM(w.amount_paid), 0), 2) AS "Total Revenue ($)"
FROM vehicles AS v
LEFT JOIN wash_transactions AS w
    ON v.vehicle_id = w.vehicle_id
GROUP BY v.make
ORDER BY SUM(w.amount_paid) DESC;