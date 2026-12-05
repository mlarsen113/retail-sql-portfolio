# Retail Operations & Margin Optimization Analysis (SQLite)

## Executive Summary
An end-to-end SQL data cleaning and business intelligence project analyzing multi-year retail transaction records (`retail_analytics.db`). Drawing on 20 years of brick-and-mortar retail operations experience, this analysis translates raw POS and order-fulfillment data into actionable recommendations for protecting profit margins, optimizing discount thresholds, streamlining shipping workflows, and retaining high-value customers.

**Tools Used:** SQLite, DB Browser for SQLite, SQL (Window Functions, CTEs, Date/String Manipulation, Conditional Aggregation)
![Net Profit by Discount Tier](discount_profit_impact.png)
---

## Business Problems Addressed
1. **Margin Erosion:** Identifying which product sub-categories and discount tiers generate top-line revenue while quietly losing money.
2. **Merchandising Priorities:** Ranking top-performing items within each category and tracking cumulative yearly growth.
3. **Fulfillment Bottlenecks:** Measuring actual delivery lead times across shipping tiers to ensure fulfillment promises match operational reality.
4. **Customer Retention:** Segmenting buyers by Customer Lifetime Value (CLV) and repeat purchase intervals to target high-retention cohorts.

---

## Data Preparation & Cleaning
Before running business queries, raw transaction records required structural standardization:
* **Date Standardization:** Converted inconsistent raw timestamp strings (`Order Date` and `Ship Date`) into clean ISO-8601 (`YYYY-MM-DD`) date formats in SQLite so time-series trends and shipping lead-time calculations execute accurately.
* **Schema & Data Integrity Audit:** Handled mixed-case, space-delimited column names from raw CSV imports, checked for duplicate order lines, and validated negative profit records to distinguish true margin losses from data entry errors.

---

## Key Analyses & Operational Takeaways

### 1. Profitability & Discount Tier Impact
* **SQL Techniques:** `CASE` statements for discount bucketing, aggregate margin calculations (`SUM(Profit) / SUM(Sales)`).
* **Findings:** Full-price orders (`0%` discount) generate **$1,087,908** in sales at a healthy **29.5%** profit margin ($320,988 profit), and light discounts (`1%–20%`) remain profitable at an **11.9%** margin ($100,785 profit). However, once discounts exceed **20%**, profitability collapses: the `21%–40%` tier loses **-$35,817** (**-15.3%** margin) and discounts `Over 40%` lose **-$99,559** (**-77.4%** margin) across 933 line items.
* **Recommendation:** Enforce a hard **20% cap** on standard promotional discounts and require manager approval or multi-item bundling for deeper markdowns.

### 2. Category & Sub-Category Performance
* **SQL Techniques:** Common Table Expressions (CTEs), `GROUP BY` aggregations, and profit-margin ranking across categories.
* **Findings:** **Technology** leads overall profitability, led by **Copiers** (**$55,618** profit; **37.2%** margin), **Phones** (**$44,516** profit; **13.5%** margin), and **Accessories** (**$41,937** profit; **25.1%** margin). High-margin Office Supplies like **Paper** (**43.4%** margin) and **Labels** (**44.4%** margin) also generate steady profit, whereas **Furniture** sub-categories such as **Bookcases** (**-$3,473** profit; **-3.0%** margin) and **Tables** operate at a net loss.
* **Recommendation:** Prioritize inventory allocation and prime merchandising placement for high-margin Technology and Office Supply staples ahead of peak volume, while auditing freight and discounting costs on loss-leading Furniture SKUs.

### 3. Ship-Mode Delivery Performance
* **SQL Techniques:** `julianday()` date-difference calculations and `COUNT(DISTINCT "Order ID")` across shipping tiers.
* **Findings:** Across **5,009** total orders, **Standard Class** handles the bulk of volume (**2,994** orders) at an average of **5.0 days** to delivery, followed by **Second Class** (**964** orders; **3.2 days**), **First Class** (**787** orders; **2.2 days**), and **Same Day** (**264** orders; **0.0 days**).
* **Recommendation:** Standard Class is the primary operational lever—shaving even half a day off warehouse pick-and-pack cutoffs for Standard Class orders improves the customer experience across nearly 60% of all shipments without incurring expedited carrier fees.

### 4. Customer Lifetime Value (CLV) & Repeat Intervals
* **SQL Techniques:** Multi-step CTEs, customer-level aggregations, and `LAG()` window functions to measure days between consecutive orders.
* **Findings:** Across **793** unique customers, average Customer Lifetime Value is **$2,896.85**, with top accounts reaching **$25,043.05**. Repeat buyers place a new order every **226 days** (~7.5 months) on average.
* **Recommendation:** Launch an automated re-engagement email or catalog touchpoint around **Day 190–200** post-purchase—just ahead of the 226-day average reorder window—to prompt repeat orders before customers lapse.

---

## Repository Structure
```text
retail-sql-portfolio/
├── README.md                          # Project overview, methodology, and business findings
├── retail_analytics.db                # Cleaned SQLite database
└── queries/
    ├── 01_data_cleaning_dates.sql     # Schema audit and ISO date standardization
    ├── 02_profitability_discounts.sql # Margin leakage and discount tier analysis
    ├── 03_category_rankings.sql       # Category/sub-category profitability and margins
    ├── 04_shipping_lead_times.sql     # Fulfillment speed by ship mode
    └── 05_customer_ltv_retention.sql  # CLV segmentation and repeat order intervals
