-- =========================================
-- COUPON IMPACT ON PRICING
-- Dataset: amazon_data
-- Author: Aleksandar Georgiev
-- Description:
--   Compares average prices and discount levels
--   between products that have coupons and those that don't.
-- =========================================

SELECT
    CASE WHEN has_coupon THEN 'With Coupon' ELSE 'No Coupon' END AS coupon_status,
    COUNT(*) AS product_count,
    ROUND(AVG(listed_price)::numeric, 2) AS avg_listed_price,
    ROUND(AVG(discounted_price)::numeric, 2) AS avg_discounted_price,
    ROUND(AVG(discount_percentage)::numeric, 2) AS avg_discount_percentage
FROM amazon_data
GROUP BY coupon_status
ORDER BY avg_discount_percentage DESC;