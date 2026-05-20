-- 016 ДЗ_простые_выборки

-- 1
SELECT *
FROM customers;

-- 2
SELECT
  contact_name,
  city
FROM customers;

-- 3
SELECT
  order_id,
  AGE(required_date, order_date) AS date1
FROM orders;

-- 4
SELECT DISTINCT
  city
FROM customers;

-- 5
SELECT DISTINCT
  city,
  country
FROM customers;

-- 6
SELECT
  COUNT(contact_name) AS count1
FROM customers;

-- 7
SELECT
  COUNT(DISTINCT city) AS count2
FROM customers;


-- 024 ДЗ_простые_выборки-2

-- 1
SELECT
  *
FROM customers
WHERE country = 'France'
   OR country = 'Austria'
   OR country = 'Spain';

-- 2
SELECT
  *
FROM orders
ORDER BY required_date DESC,
         shipped_date ASC;

-- 3
SELECT
  MIN(units_in_stock) AS min_quantity
FROM products
WHERE units_on_order > 30;

-- 4
SELECT
  MAX(units_in_stock) AS min_quantity
FROM products
WHERE units_on_order > 30;

-- 5
SELECT
  AVG(required_date - order_date)
FROM orders
WHERE ship_country = 'USA';

-- 6
SELECT
  SUM(unit_price * units_on_order) AS all_units_price
FROM products
WHERE discontinued = '1';


-- 32 ДЗ_группировка_сопаставление_сортировка

-- 1
SELECT
  *
FROM orders
WHERE ship_country LIKE 'U%';

-- 2
SELECT
  order_id,
  customer_id,
  freight,
  ship_country
FROM orders
WHERE ship_country LIKE 'N%'
ORDER BY freight DESC
LIMIT 10;

-- 3
SELECT
  first_name,
  last_name,
  home_phone,
  region
FROM employees
WHERE region IS NULL;

-- 4
SELECT
  COUNT(contact_name) AS count1
FROM customers
WHERE region IS NULL;

-- 5
SELECT
  country,
  COUNT(company_name) AS count_companyes
FROM suppliers
GROUP BY country
ORDER BY COUNT(company_name) DESC;

-- 6
SELECT
  ship_country,
  SUM(freight) AS sum_freight
FROM orders
WHERE ship_region IS NOT NULL
GROUP BY ship_country
HAVING SUM(freight) > 2750
ORDER BY SUM(freight) DESC;

-- 7
SELECT country FROM customers
UNION
SELECT country FROM suppliers
ORDER BY country 

-- 8
SELECT country FROM customers
INTERSECT
SELECT country FROM suppliers
INTERSECT 
SELECT country FROM employees

-- 9
SELECT country FROM customers
INTERSECT
SELECT country FROM suppliers
EXCEPT 
SELECT country FROM employees






