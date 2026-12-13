-- Displays the wash history for the selected vehicle
SELECT
    transaction_id AS "Transaction Number",
    wash_date AS "Wash Date",
    PRINTF('$%.2f', amount_paid) AS "Amount Paid"
FROM wash_transactions
WHERE vehicle_id = :id
ORDER BY wash_date DESC;