-- ============================================================================
-- 01_data_cleaning_dates.sql
-- Purpose: Audit raw transaction table integrity and standardize date columns
--          ("Order Date" and "Ship Date") into ISO-8601 format (YYYY-MM-DD)
--          for accurate time-series and shipping lead-time calculations.
-- ============================================================================

-- 1. Schema & Row Count Audit
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT "Order ID") AS unique_orders,
    COUNT(DISTINCT "Customer ID") AS unique_customers
FROM transactions;

-- 2. Check for Duplicate Line Items (by Row ID)
SELECT 
    "Row ID", 
    COUNT(*) AS duplicate_count
FROM transactions
GROUP BY "Row ID"
HAVING COUNT(*) > 1;

-- 3. Standardize Raw Timestamp / Slash-Delimited Strings to ISO-8601 (YYYY-MM-DD)
-- Note: Safely handles strings containing timestamps (e.g., '2016-11-08 00:00:00')
--       or M/D/YYYY formats into clean 10-character YYYY-MM-DD dates.
UPDATE transactions
SET "Order Date" = CASE
    WHEN "Order Date" LIKE '____-__-__%' THEN SUBSTR("Order Date", 1, 10)
    WHEN "Order Date" LIKE '%/%/%' THEN 
        SUBSTR("Order Date", -4) || '-' ||
        PRINTF('%02d', CAST(SUBSTR("Order Date", 1, INSTR("Order Date", '/') - 1) AS INTEGER)) || '-' ||
        PRINTF('%02d', CAST(SUBSTR(
            SUBSTR("Order Date", INSTR("Order Date", '/') + 1),
            1,
            INSTR(SUBSTR("Order Date", INSTR("Order Date", '/') + 1), '/') - 1
        ) AS INTEGER))
    ELSE "Order Date"
END,
"Ship Date" = CASE
    WHEN "Ship Date" LIKE '____-__-__%' THEN SUBSTR("Ship Date", 1, 10)
    WHEN "Ship Date" LIKE '%/%/%' THEN 
        SUBSTR("Ship Date", -4) || '-' ||
        PRINTF('%02d', CAST(SUBSTR("Ship Date", 1, INSTR("Ship Date", '/') - 1) AS INTEGER)) || '-' ||
        PRINTF('%02d', CAST(SUBSTR(
            SUBSTR("Ship Date", INSTR("Ship Date", '/') + 1),
            1,
            INSTR(SUBSTR("Ship Date", INSTR("Ship Date", '/') + 1), '/') - 1
        ) AS INTEGER))
    ELSE "Ship Date"
END;

-- 4. Verify Standardized Date Range & Format
SELECT 
    MIN("Order Date") AS earliest_order_date,
    MAX("Order Date") AS latest_order_date,
    MIN("Ship Date") AS earliest_ship_date,
    MAX("Ship Date") AS latest_ship_date
FROM transactions;
