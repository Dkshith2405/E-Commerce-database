-- 1. Create database
CREATE DATABASE IF NOT EXISTS olist_db;
USE olist_db;

-- 2. Create table: geolocation
CREATE TABLE IF NOT EXISTS geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat FLOAT,
    geolocation_lng FLOAT,
    geolocation_city VARCHAR(255),
    geolocation_state VARCHAR(2)
);

-- 3. Create table: customers
CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(255),
    customer_state VARCHAR(2)
);

-- 4. Query: Count of customers per state
SELECT customer_state, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;

-- 5. Query: Number of unique cities per state (from geolocation)
SELECT geolocation_state, COUNT(DISTINCT geolocation_city) AS unique_cities
FROM geolocation
GROUP BY geolocation_state
ORDER BY unique_cities DESC;

-- 6. Query: Top 10 states with highest customer count
SELECT customer_state, COUNT(*) AS customer_count
FROM customers
GROUP BY customer_state
ORDER BY customer_count DESC
LIMIT 10;

-- 7. Query: Join - Match customers with geographic coordinates
SELECT 
    c.customer_id,
    c.customer_state,
    c.customer_zip_code_prefix,
    g.geolocation_lat,
    g.geolocation_lng
FROM customers AS c
JOIN geolocation AS g
ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix
LIMIT 100;

-- 8. Query: Average latitude/longitude per customer state (for mapping)
SELECT 
    c.customer_state,
    AVG(g.geolocation_lat) AS avg_lat,
    AVG(g.geolocation_lng) AS avg_lng
FROM customers AS c
JOIN geolocation AS g
ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix
GROUP BY c.customer_state;

-- 9. Query: Unique ZIP codes per state
SELECT customer_state, COUNT(DISTINCT customer_zip_code_prefix) AS unique_zip_codes
FROM customers
GROUP BY customer_state;
