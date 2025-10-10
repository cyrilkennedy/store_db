-- store_db_queries.sql
-- SQL queries for store_db products table

-- 1. View all products
SELECT * FROM products;

-- 2. View product name, price, and category
SELECT name, price, category FROM products;

-- 3. Products with price greater than 50
SELECT * FROM products
WHERE price > 50;

-- 4. Products in the Electronics category
SELECT * FROM products
WHERE category = 'Electronics';

-- 5. Products with rating greater than or equal to 4.5
SELECT * FROM products
WHERE rating >= 4.5;

-- 6. Clothing products priced below 30
SELECT * FROM products
WHERE category = 'Clothing' AND price < 30;

-- 7. Home category or products with stock above 100
SELECT * FROM products
WHERE category = 'Home' OR stock_quantity > 100;

-- 8. Available products that are not in the Toys category
SELECT * FROM products
WHERE is_available = TRUE AND category <> 'Toys';

-- 9. Products priced between 20 and 100
SELECT * FROM products
WHERE price BETWEEN 20 AND 100;

-- 10. Sort products by price (lowest first)
SELECT * FROM products
ORDER BY price ASC;

-- 11. Sort products alphabetically by name
SELECT * FROM products
ORDER BY name ASC;

-- 12. Sort by rating (highest first), then by price (lowest first)
SELECT * FROM products
ORDER BY rating DESC, price ASC;

-- 13. Top 5 most expensive products
SELECT * FROM products
ORDER BY price DESC
LIMIT 5;

-- 14. Top 10 products with highest stock quantity
SELECT * FROM products
ORDER BY stock_quantity DESC
LIMIT 10;

-- 15. Products priced exactly at 25
SELECT * FROM products
WHERE price = 25;

-- 16. Products that have "Premium" in their name (case-insensitive)
SELECT * FROM products
WHERE name ILIKE '%Premium%';

-- 17. Products released after January 1, 2024
SELECT * FROM products
WHERE release_date > '2024-01-01';

-- 18. Products with no rating data
SELECT * FROM products
WHERE rating IS NULL;

-- 19. Distinct categories that are available
SELECT DISTINCT category
FROM products
WHERE is_available = TRUE;

-- 20. Books or Stationery under 25 in price
SELECT * FROM products
WHERE (category = 'Books' OR category = 'Stationery')
  AND price < 25;
