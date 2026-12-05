WITH customer_orders AS (
    SELECT 
        "Customer ID",
        "Order ID",
        "Order Date",
        SUM(Sales) AS order_total,
        julianday("Order Date") - LAG(julianday("Order Date")) OVER (
            PARTITION BY "Customer ID" ORDER BY "Order Date"
        ) AS days_since_last_order
    FROM transactions
    GROUP BY "Customer ID", "Order ID", "Order Date"
),
customer_summary AS (
    SELECT 
        "Customer ID",
        COUNT("Order ID") AS order_count,
        SUM(order_total) AS lifetime_spend,
        AVG(days_since_last_order) AS avg_days_between_orders
    FROM customer_orders
    GROUP BY "Customer ID"
)
SELECT 
    COUNT(*) AS total_customers,
    ROUND(AVG(lifetime_spend), 2) AS avg_clv,
    ROUND(MAX(lifetime_spend), 2) AS top_customer_clv,
    ROUND(AVG(avg_days_between_orders), 0) AS avg_reorder_days
FROM customer_summary;