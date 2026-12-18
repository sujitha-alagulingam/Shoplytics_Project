-- Shoplytics SQL Analysis (SQLite syntax)
-- Import shoplytics_clean_data.csv as a table named shoplytics.

-- 1. Overall KPIs
SELECT COUNT(DISTINCT Order_ID) AS total_orders,
       COUNT(DISTINCT Customer_ID) AS customers,
       SUM(Recognized_Revenue_INR) AS revenue_inr,
       SUM(Profit_INR) AS profit_inr
FROM shoplytics;

-- 2. Monthly revenue
SELECT strftime('%Y-%m', Order_Date) AS month,
       SUM(Recognized_Revenue_INR) AS revenue_inr
FROM shoplytics GROUP BY month ORDER BY month;

-- 3. Category performance
SELECT Category, SUM(Quantity) AS units,
       SUM(Recognized_Revenue_INR) AS revenue_inr,
       SUM(Profit_INR) AS profit_inr
FROM shoplytics GROUP BY Category ORDER BY revenue_inr DESC;

-- 4. Top products
SELECT Product, SUM(Recognized_Revenue_INR) AS revenue_inr
FROM shoplytics GROUP BY Product ORDER BY revenue_inr DESC LIMIT 10;

-- 5. Regional performance
SELECT Region, COUNT(DISTINCT Order_ID) AS orders,
       SUM(Recognized_Revenue_INR) AS revenue_inr
FROM shoplytics GROUP BY Region ORDER BY revenue_inr DESC;

-- 6. Order status
SELECT Order_Status, COUNT(*) AS orders
FROM shoplytics GROUP BY Order_Status;

-- 7. Repeat customers
WITH customer_orders AS (
 SELECT Customer_ID, COUNT(DISTINCT Order_ID) AS order_count
 FROM shoplytics GROUP BY Customer_ID
)
SELECT COUNT(*) AS customers,
 SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers
FROM customer_orders;
