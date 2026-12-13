-- Shows the main performance numbers for the car wash
SELECT
    (SELECT COUNT(*) FROM customers) AS "Total Customers",
    (SELECT COUNT(*) FROM vehicles) AS "Registered Vehicles",
    (SELECT COUNT(*) FROM wash_transactions) AS "Total Washes",
    (SELECT PRINTF('$%.2f', SUM(amount_paid))
     FROM wash_transactions) AS "Total Revenue";