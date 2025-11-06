-- =========================================
-- DISCOUNT DISTRIBUTION BY RANGE
-- Dataset: amazon_data
-- Author: Aleksandar Georgiev
-- Description:
--   Shows how products are distributed across different
--   discount percentage ranges. Helps understand
--   overall pricing and discounting patterns.
-- =========================================

SELECT
    CASE
        WHEN discount_percentage IS NULL THEN 'Unknown'
        WHEN discount_percentage < 10 THEN '0-10%'
        WHEN discount_percentage < 20 THEN '10-20%'
        WHEN discount_percentage < 30 THEN '20-30%'
        WHEN discount_percentage < 40 THEN '30-40%'
        ELSE '40%+'
    END AS discount_range,
    COUNT(*) AS product_count,
    ROUND(AVG(listed_price)::numeric, 2) AS avg_listed_price,
    ROUND(AVG(discounted_price)::numeric, 2) AS avg_discounted_price,
    ROUND(AVG(discount_percentage)::numeric, 2) AS avg_discount_percentage
FROM amazon_data
GROUP BY discount_range
ORDER BY discount_range;