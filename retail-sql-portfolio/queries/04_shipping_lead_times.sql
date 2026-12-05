SELECT 
    "Ship Mode",
    COUNT(DISTINCT "Order ID") AS total_orders,
    ROUND(AVG(julianday("Ship Date") - julianday("Order Date")), 1) AS avg_delivery_days
FROM transactions
GROUP BY "Ship Mode"
ORDER BY avg_delivery_days ASC;