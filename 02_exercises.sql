-- =====================================================================
-- EXERCISES (SQL Server 2017 or newer). Run 01_setup.sql first.
-- Write your query under each question, then compare with the check line.
-- =====================================================================
USE SqlTraining;
GO

-- ========== LEVEL 1: SELECT, WHERE, ORDER BY ==========

-- 1. List active products with unit_price above 5000. Show name and unit_price, most expensive first.
--    Check: 8 rows. First row: Café en grains 1kg x10 | 14500.00



-- 2. List the customers that have no phone number. Show id and name, ordered by id.
--    Check: 67 rows. First row: 4 | Superette La Source 4



-- 3. Show the 10 most recent orders (id, order_date, status). For the same date, highest id first.
--    Check: 10 rows. First row: 20000 | 2025-12-31 | pending



-- 4. Find all products whose name contains "huile", in upper or lower case. Show id and name, ordered by id.
--    Check: 5 rows. First row: 6 | Huile de tournesol 5L x4



-- 5. List the names of the wilayas where we have at least one customer, without duplicates, in alphabetical order.
--    Check: 13 rows. First row: Alger



-- 6. List the cancelled orders of March 2025 (id, customer_id, order_date), ordered by id.
--    Check: 62 rows. First row: 10872 | 208 | 2025-03-01



-- ========== LEVEL 2: GROUP BY, HAVING ==========

-- 7. Count the orders for each status, biggest count first.
--    Check: 4 rows. First row: delivered | 17265



-- 8. For each category that has products, show its name, the number of products, and the min, max and average unit_price (2 decimals). Order by category name.
--    Check: 10 rows. First row: Biscuits | 5 | 940.00 | 1350.00 | 1122.00



-- 9. Which wilayas have more than 40 customers? Show name and count, biggest first.
--    Check: 4 rows. First row: Alger | 85



-- 10. Count the orders per month in 2025. Show the first day of the month and the count.
--    Check: 12 rows. First row: 2025-01-01 | 823



-- 11. Show the 10 products with the best margin %, where margin = (unit_price - cost_price) / unit_price * 100, rounded to 1 decimal. Break ties by id.
--    Check: 10 rows. First row: 36 | Soda orange 2L x6 | 32.0



-- 12. For each customer type, show three columns: total customers, customers with a phone, customers without a phone. Use one query. Order by type.
--    Check: 4 rows. First row: cafe | 65 | 51 | 14



-- ========== LEVEL 3: JOINS ==========
-- From here, the value of an order line is:
--   quantity * unit_price * (1 - discount_pct / 100.0)
-- and "revenue" means the value of DELIVERED orders only.
-- Careful: discount_pct / 100 (without .0) is integer division and gives 0.

-- 13. List the orders of 2025-05-10 with order id, customer name, sales rep name and status, ordered by order id.
--    Check: 22 rows. First row: 12739 | Superette Le Marché 205 | Sara Ziani | delivered



-- 14. List the customers that never placed an order (id, name), ordered by id.
--    Check: 50 rows. First row: 451 | Grossiste La Source 451



-- 15. List the products that were never sold (id, name), ordered by id. Use NOT EXISTS.
--    Check: 3 rows. First row: 11 | Sucre roux 1kg x10



-- 16. Show every employee with the name of their manager. The director has no manager but must appear. Order by employee id.
--    Check: 33 rows. First row: 1 | Nadia Belkacem | NULL



-- 17. Show the revenue per wilaya (2 decimals), biggest first.
--    Check: 13 rows. First row: Alger | 154995055.62



-- 18. Show the top 10 customers by revenue in 2025: id, name, number of orders, revenue.
--    Check: 10 rows. First row: 1 | Superette Le Marché 1 | 224 | 11393769.00



-- 19. For every sales rep, show the number of orders in December 2025. Reps with 0 orders must appear. Lowest count first, then by id.
--    Check: 28 rows. First row: 31 | Amine Haddad | 0



-- 20. List the active products whose total stock in all warehouses is below 200 (id, name, total), lowest first, then by id.
--    Check: 8 rows. First row: 14 | Gaufrettes noisette x36 | 1



-- ========== LEVEL 4: SUBQUERIES AND CTEs ==========

-- 21. List the products that cost more than the average unit_price of their own category (id, name, unit_price), ordered by id.
--    Check: 22 rows. First row: 1 | Spaghetti 500g x20 | 1500.00



-- 22. Find the customers who ordered before, but whose last order is older than 2025-07-01. Show id, name and last order date, oldest first, then by id.
--    Check: 33 rows. First row: 261 | Superette El Nour 261 | 2024-09-01



-- 23. Show the 10 customers who owe us the most: value of delivered orders minus payments received (id, name, balance). Round each order total to 2 decimals first.
--    Check: 10 rows. First row: 10 | Grossiste El Baraka 10 | 2982057.72



-- 24. Which customers in Sétif have bought both product 8 (olive oil) and product 40 (coffee beans)? Any order status, not necessarily in the same order. Show id and name, ordered by id.
--    Check: 45 rows. First row: 6 | Café El Kheir 6



-- 25. How many orders (any status) have a total value more than 5 times the average order value?
--    Check: 1 row. First row: 442



-- 26. Some customers were entered twice with the same name and wilaya. Show the name and the ids together in one column like "57, 496", ordered by name.
--    Check: 6 rows. First row: Café El Nour 103 | 103, 497



-- 27. Which customers ordered in 2024 but not in 2025? Show id and name, ordered by id.
--    Check: 13 rows. First row: 9 | Restaurant El Hana 9



-- 28. Make a pivot table: one row per year, one column per order status (pending, delivered, cancelled, returned) with the counts.
--    Check: 2 rows. First row: 2024 | 0 | 8194 | 729 | 381



-- ========== LEVEL 5: WINDOW FUNCTIONS ==========

-- 29. Show the 3 best products by delivered quantity in each category: category, product, quantity, rank. Order by category name, then rank.
--    Check: 30 rows. First row: Biscuits | Cookies x18 | 8432 | 1



-- 30. For each month of 2025, show the revenue and the running total since January (2 decimals).
--    Check: 12 rows. First row: 2025-01-01 | 43369850.50 | 43369850.50



-- 31. For each month from January 2024 to December 2025, show the number of orders, the number in the previous month, and the growth in % (1 decimal).
--    Check: 24 rows. First row: 2024-01-01 | 717 | NULL | NULL



-- 32. For each customer, find the SECOND order they placed (by date, then id). Show customer_id, order id and date for the first 10 customers by customer_id.
--    Check: 10 rows. First row: 1 | 89 | 2024-01-06



-- 33. Show each sales rep's share (%) of the total 2025 revenue of their region, 1 decimal. Columns: region, rep, share. Only reps with revenue. Order by region, then share descending, then rep id.
--    Check: 26 rows. First row: Centre | Bilal Saadi | 29.2



-- 34. For each day with orders in January 2025, show the number of orders and the average over the current row and the 6 rows before it (2 decimals). Use January rows only.
--    Check: 26 rows. First row: 2025-01-01 | 18 | 18.00



-- 35. Show the average number of days between two consecutive orders for each customer with at least 20 orders (1 decimal). Show the 10 fastest: customer_id, orders, avg_days. Break ties by customer_id.
--    Check: 10 rows. First row: 1 | 565 | 1.3



-- ========== LEVEL 6: ADVANCED ==========

-- 36. Show the full path of every category, like "Food > Dry food > Biscuits", with its depth (root = 1). Order by path. Use a recursive CTE.
--    Check: 14 rows. First row: Drinks | 1



-- 37. For the director and each regional manager, count all the people below them, direct and indirect. Show id, name and count, biggest first, then by id.
--    Check: 4 rows. First row: 1 | Nadia Belkacem | 32



-- 38. Which working days of 2025 (every day except Friday) had fewer than 20 orders, including days with 0? Show the day and the count, ordered by day. Generate the calendar yourself with a recursive CTE.
--    Check: 8 rows. First row: 2025-01-01 | 18



-- 39. For each sales rep, find the longest series of consecutive calendar days with at least one visit. Show the 10 longest: employee_id, days. Break ties by employee_id. (This is called "gaps and islands".)
--    Check: 10 rows. First row: 16 | 34



-- 40. What is the smallest number of customers that together make at least 80% of the total revenue?
--    Check: 1 row. First row: 239



-- 41. For every customer in Mila, show their 3 latest orders (customer id, order id, date). Customers without orders do not appear. Order by customer id, then date and order id descending. Use CROSS APPLY.
--    Check: 63 rows. First row: 1 | 19978 | 2025-12-31



-- 42. Cohort analysis: group customers by the quarter of their first order. For each cohort show its size and how many of them ordered again in the NEXT quarter. Order by cohort. (The last cohort shows 0 because the data ends in December 2025.)
--    Check: 8 rows. First row: 2024-01-01 | 316 | 314



-- ========== LEVEL 7: HANDS-ON (changes and performance) ==========
-- Run 01_setup.sql again whenever you want to reset the data.

-- 43. Run SELECT * FROM orders WHERE customer_id = 100; with the actual execution plan (Ctrl+M in SSMS) and SET STATISTICS IO ON. Then create an index that turns the scan into a seek, and compare the logical reads. (SQL Server does not index foreign keys automatically.)



-- 44. Upsert: add 50 units of product 7 to the Oran warehouse. The row may not exist yet, so insert it or increase the quantity. Make it safe when two users run it at the same time.



-- 45. In one transaction, move 10 units of product 7 from Oran to Alger. Then try moving 100000 units: what stops you? Does the second UPDATE still run? Test with SET XACT_ABORT OFF and ON.



-- 46. Create a view order_totals (order_id, customer_id, order_date, status, total) so you do not have to repeat the line calculation. Then use it to rewrite exercise 18.


