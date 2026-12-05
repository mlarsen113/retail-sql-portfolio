SELECT 
    Category,
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 1) AS margin_pct
FROM transactions
GROUP BY Category, "Sub-Category"
ORDER BY total_profit DESC;