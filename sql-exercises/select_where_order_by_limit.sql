-- SQL Exercises: SELECT, WHERE, ORDER BY, LIMIT
-- Step 1: In your terminal, run: docker start pg
-- Step 2: Connect DBeaver or psql to your seeded course database.
-- Step 3: Execute questions 1 through 8 individually.
-- Question 9 is a conceptual answer, not an executable query.

-- 1. All admins
SELECT email, full_name
FROM users
WHERE role = 'admin';

-- 2. Affordable electronics
SELECT name, price
FROM products
WHERE category = 'Electronics'
  AND price < 50
ORDER BY price ASC;

-- 3. The newest accounts
SELECT email, created_at
FROM users
ORDER BY created_at DESC NULLS LAST, id ASC
LIMIT 10;

-- 4. Keyboards only
SELECT name, category, price
FROM products
WHERE name LIKE '%Keyboard%'
ORDER BY name ASC;

-- 5. Names starting with A
SELECT full_name, email
FROM users
WHERE full_name LIKE 'A%';

-- 6. Cheapest furniture
SELECT name, price
FROM products
WHERE category = 'Furniture'
ORDER BY price ASC, id ASC
LIMIT 5;

-- 7. A mid-range price band
SELECT name, category, price
FROM products
WHERE price BETWEEN 100 AND 200
ORDER BY price DESC, id ASC
LIMIT 10;

-- 8. The second page of expensive products
SELECT name, price
FROM products
ORDER BY price DESC NULLS LAST, id ASC
LIMIT 5 OFFSET 5;

-- 9. Conceptual: keys, not code
-- A foreign key in orders would most likely reference users.id.
-- This is a good primary key because it is unique, non-null, and stable,
-- allowing each order to refer to a specific user.
