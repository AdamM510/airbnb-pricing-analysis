-- Airbnb Pricing & Market Segmentation Analysis

-- Q1: Average price by neighbourhood

SELECT 
    neighbourhood,
    ROUND(AVG(price), 2) AS average_price
FROM listings
GROUP BY neighbourhood
ORDER BY average_price DESC;

-- Q2: Price segmentation by neighbourhood

SELECT 
    neighbourhood,
    COUNT(*) AS total_listings,

    ROUND(SUM(CASE 
        WHEN price < 50 THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS cheap_percentage,

    ROUND(SUM(CASE 
        WHEN price BETWEEN 50 AND 100 THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS mid_percentage,

    ROUND(SUM(CASE 
        WHEN price > 100 THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS expensive_percentage

FROM listings
GROUP BY neighbourhood
ORDER BY expensive_percentage DESC;