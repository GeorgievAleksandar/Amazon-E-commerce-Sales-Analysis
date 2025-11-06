-- =========================================
-- PRICE AND DISCOUNT BY CATEGORY
-- Dataset: amazon_data
-- Author: Aleksandar Georgiev
-- Description:
--   Shows average listed price, discounted price, and discount percentage
--   for each product category to compare pricing and discount levels.
-- =========================================

SELECT
    product_category,
    COUNT(*) AS product_count,
    ROUND(AVG(listed_price)::numeric, 2) AS avg_listed_price,
    ROUND(AVG(discounted_price)::numeric, 2) AS avg_discounted_price,
    ROUND(AVG(discount_percentage)::numeric, 2) AS avg_discount_percentage
FROM amazon_data
WHERE discounted_price > 0
GROUP BY product_category
ORDER BY avg_discount_percentage DESC;