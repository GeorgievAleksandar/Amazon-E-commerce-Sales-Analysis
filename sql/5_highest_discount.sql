-- =========================================
-- TOP PRODUCTS BY HIGHEST DISCOUNT
-- Dataset: amazon_data
-- Author: Aleksandar Georgiev
-- Description:
--   Lists the top 10 unique products with the largest discount percentage.
--   Includes their category, prices and sales last month.
-- =========================================

SELECT 
    DISTINCT title,
    product_category,
    listed_price,
    discounted_price,
    ROUND(discount_percentage::numeric, 2) AS discount_percentage,
    purchased_last_month
FROM amazon_data
WHERE discount_percentage IS NOT NULL
ORDER BY discount_percentage DESC 
LIMIT 10;