-- 1. Total Revenue & Total Orders
SELECT 
    COUNT(order_id) AS total_orders,
    SUM(order_value) AS total_revenue
FROM ecommerce_orders;

-- 2. City-wise Revenue (Highest to Lowest)
SELECT 
    city,
    COUNT(order_id) AS total_orders,
    SUM(order_value) AS city_revenue
FROM ecommerce_orders
GROUP BY city
ORDER BY city_revenue DESC;

-- 3. Category-wise Sales Performance
SELECT 
    category,
    COUNT(order_id) AS items_sold,
    SUM(order_value) AS category_revenue,
    ROUND(AVG(order_value), 2) AS avg_order_value
FROM ecommerce_orders
GROUP BY category;

-- 4. Top Spending Customers using RANK() Window Function
SELECT 
    customer_name,
    city,
    SUM(order_value) AS total_spent,
    RANK() OVER (ORDER BY SUM(order_value) DESC) AS spending_rank
FROM ecommerce_orders
GROUP BY customer_name, city;

-- 5. Repeat Customers (More than 1 order)
SELECT 
    customer_name,
    COUNT(order_id) AS order_count,
    SUM(order_value) AS total_spent
FROM ecommerce_orders
GROUP BY customer_name
HAVING COUNT(order_id) > 1;

-- 6. Payment Mode Preference
SELECT 
    payment_mode,
    COUNT(order_id) AS usage_count,
    SUM(order_value) AS total_amount
FROM ecommerce_orders
GROUP BY payment_mode
ORDER BY usage_count DESC;
