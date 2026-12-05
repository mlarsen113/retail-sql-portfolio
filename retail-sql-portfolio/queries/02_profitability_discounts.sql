SELECT 
    CASE 
        WHEN Discount = 0 THEN '0% (No Discount)'
        WHEN Discount <= 0.20 THEN '1% - 20%'
        WHEN Discount <= 0.40 THEN '21% - 40%'
        ELSE 'Over 40%'
    END AS discount_tier,
    COUNT(*) AS line_items,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 1) AS margin_pct
FROM transactions
GROUP BY discount_tier
ORDER BY discount_tier;