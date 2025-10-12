
-- 1. Products whose name starts with 'S'
SELECT * FROM products
WHERE name ILIKE 'S%';

-- 2. Products whose description contains 'with'
SELECT * FROM products
WHERE description ILIKE '%with%';

-- 3. Products whose name ends with 'er'
SELECT * FROM products
WHERE name ILIKE '%er';

-- 4. Products whose category contains 'on' case-insensitive 
SELECT * FROM products
WHERE category ILIKE '%on%';

-- 5. Products whose name contains exactly 5 characters
SELECT * FROM products
WHERE LENGTH(name) = 5;

-- 6. Display product names and their lengths
SELECT name, LENGTH(name) AS name_length
FROM products;

-- 7. Display product names in uppercase
SELECT UPPER(name) AS uppercase_name
FROM products;

-- 8. Extract first 10 characters of each product description
SELECT name, LEFT(description, 10) AS short_description
FROM products;

-- 9. Replace 'Premium' with 'Luxury' in all product names
SELECT REPLACE(name, 'Premium', 'Luxury') AS updated_name
FROM products;

-- 10. Concatenate product name and category with a hyphen
SELECT CONCAT(name, ' - ', category) AS name_with_category
FROM products;

-- 11. Round all product prices to the nearest integer
SELECT name, ROUND(price) AS rounded_price
FROM products;

-- 12. Calculate sale price after a 15% discount
SELECT name, price, (price * 0.85) AS discounted_price
FROM products;

-- 13. Display the day of the week each product was released
SELECT name, TO_CHAR(release_date, 'Day') AS release_day
FROM products;

-- 14. Products released in the current month (any year)
SELECT * FROM products
WHERE EXTRACT(MONTH FROM release_date) = EXTRACT(MONTH FROM CURRENT_DATE);

-- 15. Calculate how many days each product has been in inventory
SELECT name, CURRENT_DATE - release_date AS days_in_inventory
FROM products;

-- 16. Find the average price of all products
SELECT AVG(price) AS average_price
FROM products;

-- 17. Find total stock quantity of all products
SELECT SUM(stock_quantity) AS total_stock
FROM products;

-- 18. Find highest and lowest product ratings
SELECT MAX(rating) AS highest_rating, MIN(rating) AS lowest_rating
FROM products;

-- 19. Count total number of products available for sale
SELECT COUNT(*) AS available_products
FROM products
WHERE is_available = TRUE;

-- 20. Average price, minimum, maximum, and total count 
SELECT 
  AVG(price) AS avg_price,
  MIN(price) AS min_price,
  MAX(price) AS max_price,
  COUNT(*) AS total_products
FROM products;
