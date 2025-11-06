-- =========================================
-- SALES AND DISCOUNTS BY CATEGORY
-- Dataset: amazon_data
-- Author: Aleksandar Georgiev
-- Description:
--   Summary of key business metrics per category:
--   Total number of products
--   Average listed and discounted prices
--   Average discount percentage
--   Total sales last month
-- =========================================


SELECT
    product_category,
    COUNT(*) AS total_products,
    ROUND(AVG(listed_price)::numeric, 2) AS avg_listed_price,
    ROUND(AVG(discounted_price)::numeric, 2) AS avg_discounted_price,
    ROUND(AVG(discount_percentage)::numeric, 2) AS avg_discount_percentage,
    SUM(purchased_last_month) AS total_sales_last_month
FROM amazon_data
WHERE discounted_price > 0
GROUP BY product_category
ORDER BY avg_listed_price DESC;