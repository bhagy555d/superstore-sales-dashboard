-- Superstore Sales & Profit Analysis
-- Database: PostgreSQL | Table: orders (9,994 rows, 2014-2017)

-- Query 1: Sales and profit by region
SELECT region,
       ROUND(SUM(sales),2)  AS total_sales,
       ROUND(SUM(profit),2) AS total_profit,
       ROUND(SUM(profit) * 100.0 / SUM(sales), 2) AS margin_pct
FROM orders
GROUP BY region
ORDER BY total_profit DESC;

-- Query 2: Loss-making sub-categories
SELECT sub_category,
       ROUND(SUM(sales),2)  AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM orders
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;

-- Query 3: Discount impact on profit
SELECT discount_bucket,
       COUNT(*) AS order_lines,
       ROUND(SUM(sales),2)  AS total_sales,
       ROUND(SUM(profit),2) AS total_profit,
       ROUND(AVG(profit),2) AS avg_profit_per_line
FROM orders
GROUP BY discount_bucket
ORDER BY MIN(discount);

-- Query 4: Monthly sales trend
SELECT DATE_TRUNC('month', order_date)::date AS month,
       ROUND(SUM(sales),2)  AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM orders
GROUP BY 1
ORDER BY 1;

-- Query 5: Top 3 products per category using RANK()
WITH product_profit AS (
    SELECT category, product_name,
           ROUND(SUM(profit),2) AS total_profit
    FROM orders
    GROUP BY category, product_name
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY category ORDER BY total_profit DESC) AS rnk
    FROM product_profit
)
SELECT category, product_name, total_profit, rnk
FROM ranked
WHERE rnk <= 3
ORDER BY category, rnk;

-- Setup: add discount bucket column
ALTER TABLE orders ADD COLUMN IF NOT EXISTS discount_bucket VARCHAR(10);

UPDATE orders
SET discount_bucket = CASE WHEN discount = 0 THEN '0%'
                           WHEN discount <= 0.2 THEN '1-20%'
                           WHEN discount <= 0.4 THEN '21-40%'
                           ELSE '40%+' END;

-- Query 6: Discounting and losses by region
SELECT region,
       ROUND(AVG(discount) * 100, 1) AS avg_discount_pct,
       ROUND(SUM(CASE WHEN profit < 0 THEN profit ELSE 0 END), 2) AS total_losses
FROM orders
GROUP BY region
ORDER BY avg_discount_pct DESC;		

SELECT discount_bucket,
       COUNT(*) AS order_lines,
       ROUND(SUM(sales),2)  AS total_sales,
       ROUND(SUM(profit),2) AS total_profit,
       ROUND(AVG(profit),2) AS avg_profit_per_line
FROM orders
GROUP BY discount_bucket
ORDER BY MIN(discount);

						   
