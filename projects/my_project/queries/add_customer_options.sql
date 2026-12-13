-- Lists customer names for the vehicle owner dropdown
SELECT
    customer_id,
    first_name || ' ' || last_name AS customer_name
FROM customers
ORDER BY last_name, first_name;