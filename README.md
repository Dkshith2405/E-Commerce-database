# E-Commerce-database
SQL project analyzing customer and location data from Olist dataset.

# SQL Data Analysis – Customers & Geolocation (Task 4)

## Objective
To perform structured data analysis using SQL queries on customer and geolocation data extracted from the Olist e-commerce dataset.

## Database & Tables

### Database:
- `olist_db`: Created to store and query Olist customer and location data.

### Tables:
1. **geolocation**
   - `geolocation_zip_code_prefix` (INT)
   - `geolocation_lat` (FLOAT)
   - `geolocation_lng` (FLOAT)
   - `geolocation_city` (VARCHAR)
   - `geolocation_state` (VARCHAR)

2. **customers**
   - `customer_id` (VARCHAR)
   - `customer_unique_id` (VARCHAR)
   - `customer_zip_code_prefix` (INT)
   - `customer_city` (VARCHAR)
   - `customer_state` (VARCHAR)

## SQL Analysis & Key Findings

### Count of Customers per State
```sql
SELECT customer_state, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;
```

### Unique Cities per State (from Geolocation)
```sql
SELECT geolocation_state, COUNT(DISTINCT geolocation_city) AS unique_cities
FROM geolocation
GROUP BY geolocation_state
ORDER BY unique_cities DESC;
```

### Top 10 States by Customer Count
```sql
SELECT customer_state, COUNT(*) AS customer_count
FROM customers
GROUP BY customer_state
ORDER BY customer_count DESC
LIMIT 10;
```

### Customer-Geolocation Join
```sql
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
```

### Average Latitude/Longitude by State
```sql
SELECT 
    c.customer_state,
    AVG(g.geolocation_lat) AS avg_lat,
    AVG(g.geolocation_lng) AS avg_lng
FROM customers AS c
JOIN geolocation AS g
ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix
GROUP BY c.customer_state;
```

## Files in This Repository
- `olist_customers_dataset.csv` – Customer dataset
- `task4.pdf` – Screenshots of the output
- `e commerce sql.sql` – Code of the work
- `README.md` – Summary of the work
```

## Author
Deekshith Patkar (Data Analyst Intern)
